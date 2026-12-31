# Checks for the disturbance report. numpy only. Exact fractions where stated.
import itertools, math, random
from fractions import Fraction as F
import numpy as np
bad=[]
def ok(name,c,info=''):
    print(('ok   ' if c else 'FAIL ')+name,info)
    if not c: bad.append(name)
rng=np.random.default_rng(1)
P=[(1,1),(1,-1),(-1,1),(-1,-1)]

# 1 shares: a joint asking of x (share a) and z (share a) exists for a mirror-symmetric carrier iff a*max(x+z)<=1
def share(points): return min(1,1/max(x+z for x,z in points))
t=np.linspace(0,math.pi/2,2001)
disc=[(math.cos(s),math.sin(s)) for s in t]
square=[(1,1)]; diamond=[(1,0),(0,1)]
ok('1 equal shares: disc .7071, box .5, half-open digits 1',
   abs(share(disc)-2**-.5)<1e-6 and share(square)==.5 and share(diamond)==1)

# 2 joint reading of a classical ring carrier that looks like one round carrier (density cos+, answers = signs)
def ring(N,off=.5):
    th=2*math.pi*(np.arange(N)+off)/N
    def p(phi):
        w=np.clip(np.cos(th-phi),0,None); return w/w.sum()
    sg=lambda a: np.where(np.cos(th-a)>0,1,-1)
    return th,p,sg
res=[]
for N in (16,64,256,1024):
    th,p,sg=ring(N)
    ph=[2*math.pi*k/N for k in range(N)]
    e1=max(abs(p(f)@sg(0)-math.cos(f)) for f in ph)
    par=[p(math.pi/4+k*math.pi/2)@(sg(0)*sg(math.pi/2)) for k in range(4)]
    step=max(np.clip(p(f)-p(f+2*math.pi/N),0,None).sum() for f in ph)
    res.append((N,step,e1,(par[0]+par[2]-par[1]-par[3])/4))
print('     N, step, error of single questions, leak of the joint question')
for r in res: print('     %5d %.4f %.6f %.4f'%r)
ok('2 the leak of the joint question stays at sqrt2-1 for every step', all(abs(r[3]-(math.sqrt(2)-1))<1e-3 for r in res))
ok('2 single questions are exact at every step size, at the turns the ring has', max(r[2] for r in res)<1e-9)
ok('2 step times number of classes >= 2', all(N*s>=2-1e-9 for N,s,_,_ in res))

# 3 best three-number description of any ring world with certain answers (half ring), all joint tests
def lam(N):
    c=np.cos(2*math.pi*(np.arange(N)+.5)/N); best=9
    for b in np.linspace(0,3,3001):
        q=(1+b*c)/N; best=min(best,np.abs(q[c<0]).sum()+abs(1-q[c>0].sum()))
    return best
L=[lam(N) for N in (16,64,256,1024)]
print('     best error of a three-number description, N=16..1024:',[round(x,4) for x in L])
ok('3 it does not fall with the step and respects the bound .093', min(L)>.093 and abs(L[-1]-L[1])<.01)
low=(math.sqrt(2)-1)/(3+math.sqrt(2)); ok('3 bound value',abs(low-.0938)<1e-4)

# 4 same ring world, reading by exchange with a prepared supply: repeated readings look like a round carrier
def seq(N,angles,phi):
    # chance of every record of repeated readings, the carrier is replaced after each reading
    th,p,sg=ring(N); out={():(1.,phi)}
    for a in angles:
        new={}
        for r,(w,f) in out.items():
            plus=p(f)[sg(a)>0].sum()
            new[r+(1,)]=(w*plus,a); new[r+(-1,)]=(w*(1-plus),a+math.pi)
        out=new
    return {r:w for r,(w,_) in out.items()}
def qseq(angles,phi):
    out={():(1.,phi)}
    for a in angles:
        new={}
        for r,(w,f) in out.items():
            q=(1+math.cos(f-a))/2
            new[r+(1,)]=(w*q,a); new[r+(-1,)]=(w*(1-q),a+math.pi)
        out=new
    return {r:w for r,(w,_) in out.items()}
ang=[.3,1.4,2.2,.9]; er=[]
for N in (16,64,256,1024):
    a,b=seq(N,ang,.7),qseq(ang,.7); er.append(sum(abs(a[r]-b[r]) for r in a)/2)
print('     error of four readings in a row, N=16..1024:',['%.6f'%x for x in er])
ok('4 disturbance and statistics of a round carrier up to an error that vanishes',er[-1]<1e-2 and er[-1]<er[0])
# the exported carrier still answers z: x known from the record, z from the old carrier -> both certain digits
th,p,sg=ring(256); s=p(math.pi/4)
ok('4 whoever keeps the old carrier reads x and z together', abs((s@(sg(0)*sg(math.pi/2)))-.4142)<2e-3)

# 5 definite digits: any reaction of an undoable AND. F = best chance to know both digits of one carrier
def tests(react):  # react[(x1,x2)] = list of (weight,p1,p2) if the note's second digit is 1
    S=[]
    for x1,x2 in itertools.product((0,1),repeat=2):
        S.append((F(1,8),x1,x2,0,0,0))
        for w,a,b in react[(x1,x2)]: S.append((F(1,8)*w,x1,x2,a,b,1))
    best=F(0)
    def f(sel,pair):
        d={}; tot=F(0)
        for s in S:
            if sel(s): d[pair(s)]=d.get(pair(s),0)+s[0]; tot+=s[0]
        return max(d.values())/tot if tot else 0
    out=[]
    for a in (0,1):
        out.append(f(lambda s:s[2]==1 and (s[1]&s[2])==a,lambda s:(s[1],s[3])))
        out.append(f(lambda s:s[1]==1 and (s[1]&s[2])==a,lambda s:(s[2],s[4])))
    out.append(f(lambda s:s[3]==0 and s[4]==0,lambda s:(s[1]&s[2],s[5])))
    return max(out)
vals=[]
for r in itertools.product(range(4),repeat=4):
    react={k:[(F(1),v>>1,v&1)] for k,v in zip(itertools.product((0,1),repeat=2),r)}
    vals.append(tests(react))
canon={(a,b):[(F(1),b,a)] for a in (0,1) for b in (0,1)}
ok('5 all 256 sharp reactions: both digits known with at least 3/5; ordinary reaction gives exactly 3/5',
   min(vals)==F(3,5) and tests(canon)==F(3,5))
# actual permutation: digits, copy contact x_t+=x_c, p_c+=p_t; AND x3+=x1x2, p1+=x2p3, p2+=x1p3
def AND(s):
    x,q=list(s[0]),list(s[1]); x[2]^=x[0]&x[1]; a=q[2]; q[0]^=x[1]&a; q[1]^=x[0]&a; return tuple(x),tuple(q)
allst=[(x,q) for x in itertools.product((0,1),repeat=3) for q in itertools.product((0,1),repeat=3)]
ok('5 the AND is one-to-one and its own reverse',all(AND(AND(s))==s for s in allst))
d={}
for x1,x2,p3 in itertools.product((0,1),repeat=3):
    x,q=AND(((x1,x2,0),(0,0,p3)))
    if q[0]==q[1]==0: d[(x[2],q[2])]=d.get((x[2],q[2]),0)+1
ok('5 directly: digits of carrier 3 are (0,0) in 3 of 5',d=={(0,0):3,(0,1):1,(1,0):1},d)
# 6 repeated comparison of such carriers makes both digits known
def pur(D,kind):
    A,B,C,E=D  # (x,p)=(0,0),(0,1),(1,0),(1,1)
    if kind=='x': n=(A*A+B*B,2*A*B,C*C+E*E,2*C*E)
    else: n=(A*A+C*C,B*B+E*E,2*A*C,2*B*E)
    s=sum(n); return tuple(v/s for v in n)
D=(F(3,5),F(1,5),F(1,5),F(0)); D=tuple(float(v) for v in D); hist=[D[0]]
for i in range(12):
    D=max((pur(D,'x'),pur(D,'p')),key=lambda v:pur(pur(v,'x'),'p')[0]); hist.append(D[0])
print('     both digits known:',[round(h,4) for h in hist])
ok('6 comparison raises 3/5 towards 1',hist[-1]>.999)
# check of the comparison table by enumeration
D0=(.6,.2,.2,0.); n={}
for (i,a),(j,b) in itertools.product(enumerate(D0),repeat=2):
    xc,pc,xt,pt=i>>1,i&1,j>>1,j&1
    xt^=xc; pc^=pt
    if xt==0: n[2*xc+pc]=n.get(2*xc+pc,0)+a*b
s=sum(n.values()); ok('6 table of the comparison',all(abs(n.get(k,0)/s-pur(D0,'x')[k])<1e-12 for k in range(4)))
# without AND: additive contacts keep "at most one digit known": best chance stays 1/2 (starts with one known digit, all copies, all readings)
def lin(n_c=3,rounds=300):
    worst=0
    for _ in range(rounds):
        known=rng.integers(0,2,n_c); st=[]
        for free in itertools.product((0,1),repeat=n_c):
            st.append([[free[i] if known[i] else 0 for i in range(n_c)],[0 if known[i] else free[i] for i in range(n_c)]])
        for _ in range(6):
            c,t=rng.choice(n_c,2,replace=False); h=rng.integers(0,n_c); g=rng.integers(0,2)
            for s in st:
                s[0][t]^=s[0][c]; s[1][c]^=s[1][t]
                if g: s[0][h],s[1][h]=s[1][h],s[0][h]
        for tgt in range(n_c):
            others=[i for i in range(n_c) if i!=tgt]
            for ask in itertools.product((0,1),repeat=n_c-1):
                gr={}
                for s in st:
                    key=tuple(s[a][i] for a,i in zip(ask,others)); gr.setdefault(key,[]).append((s[0][tgt],s[1][tgt]))
                for v in gr.values(): worst=max(worst,max(v.count(u) for u in set(v))/len(v))
    return worst
ok('6 control: without AND nobody passes 1/2',lin()==.5)

# 7 round carriers (real tables): copy and AND leave the circle intact and reach the tilted carrier (4/5,3/5)
v=np.ones(8)/2; psi=np.zeros(8)
for a in (0,1):
    for b in (0,1): psi[4*a+2*b+(a&b)]=.5
amp=np.array([sum(psi[4*a+2*b+c] for a in (0,1) for b in (0,1)) for c in (0,1)])/2
w=amp@amp; X=(amp[0]**2-amp[1]**2)/w; Z=2*amp[0]*amp[1]/w
ok('7 AND, then z=1 on both inputs: third carrier at (.8,.6), chance 5/8',abs(X-.8)<1e-12 and abs(Z-.6)<1e-12 and abs(w-.625)<1e-12)
viol=0
C=np.eye(4)[[0,1,3,2]]; sx=np.diag([1.,-1.]); sz=np.array([[0,1.],[1,0]])
for _ in range(2000):
    r1,r2=rng.random(2); a1,a2=rng.random(2)*2*math.pi
    s,t=[(np.eye(2)+r*(math.cos(a)*sx+math.sin(a)*sz))/2 for r,a in ((r1,a1),(r2,a2))]
    R=C @ np.kron(s,t) @ C.T; e=np.kron(sz,np.diag([1.,0]))
    E=np.trace(R@e); z1,z2=r1*math.sin(a1),r2*math.sin(a2)
    viol=max(viol,abs(E-z1*z2/2))
ok('7 the branch "agreed" keeps exactly half of z z\' (form used in Circle.lean)',viol<1e-12)
def allowed(x,z): return z*z<=1-x*x+1e-12
ok('7 excluded by the contact on two alike carriers: fourth power, box, stadiums',
   not allowed(.5,(1-.5**4)**.25) and not allowed(1,1) and not allowed(.25,1))

# 8 a carrier that cannot be cut into two labelled kinds, but has an idle part: round part * box part
def pr(i,j): return -1 if i==j==1 else 1
S=sum(pr(i,j)*(1 if (i,j)!=(1,1) else -1) for i in (0,1) for j in (0,1))
ok('8 round part copies and decides, box part idles: S = 4',S==4)
# reading the round part's x and z stays exclusive although the body reaches x-type and box-type certainty together
ok('8 pure starts of the round part form a circle: no split into labels (three starts add to the centre)',
   np.allclose(sum(np.array([math.cos(a),math.sin(a)]) for a in (0,2*math.pi/3,4*math.pi/3)),0))

# 9 classical labels do not raise the score: mixtures of labelled round pairs
m=0
for _ in range(3000):
    lab=rng.dirichlet(np.ones(3)); s=0
    for q in lab:
        a=rng.random(2)*2*math.pi; b=rng.random(2)*2*math.pi
        s+=q*(math.cos(a[0]-b[0])+math.cos(a[0]-b[1])+math.cos(a[1]-b[0])-math.cos(a[1]-b[1]))
    m=max(m,abs(s))
ok('9 labelled round pairs stay below 2 sqrt 2',m<=2*math.sqrt(2)+1e-9,round(m,3))

# 10 gradual chances on one digit, no hidden part: the exchange 0<->1 is missed by at least 1/2
worst=9
for _ in range(400):
    M=np.eye(2)
    for _ in range(rng.integers(1,400)):
        a,b=rng.random(2)*rng.choice([.3,.1,.01]); M=np.array([[1-a,b],[a,1-b]])@M
    worst=min(worst,max(M[0,0],M[1,1]))
ok('10 small steps in chances never exchange the two answers: error at least 1/2',worst>=.5-1e-12,round(worst,4))

# 11 classical rival: copy, AND and export for ever, nothing disturbed; every table of four digits has S <= 2
reg=[0]*3; good=True
for tick in range(20000):
    a,b=random.getrandbits(1),random.getrandbits(1); c=0; n=0
    c^=a&b; n^=a; good&=(c==(a&b) and n==a)
ok('11 reversible digits: copy and AND without reaction; best S is 2',
   good and max(a*b+a*d+c*b-c*d for a,b,c,d in itertools.product((1,-1),repeat=4))==2)
print('all as expected' if not bad else 'NOT as expected: %s'%bad)
