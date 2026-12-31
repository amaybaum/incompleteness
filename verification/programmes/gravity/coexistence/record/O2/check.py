"""O2 check: raw rule in numpy, plus small runs of the C++ programs. Decision rules are in the asserts."""
import numpy as np,os,subprocess,itertools,time
T0=time.time();bad=[];H=os.path.dirname(os.path.abspath(__file__))+'/'
def ck(n,ok,*i):
    print('ok  ' if ok else 'BAD ',n,*i,flush=True)
    if not ok: bad.append(n)
def step(p,c): return c,((sum(np.roll(c,s,a) for a in range(3) for s in(1,-1))+1)//3-p)%2
def run(bg,errs,T):  # bg(t) on a torus; errs (tick,x,y,z); wrong set of the latest slice per tick
    p,c=bg(0).copy(),bg(1).copy();o=[]
    for t in range(T):
        if t==0:
            for e in errs:
                if e[0]==0: p[e[1:]]^=1
            o.append(p!=bg(0));continue
        if t>1: p,c=step(p,c)
        for e in errs:
            if e[0]==t: c[e[1:]]^=1
        o.append(c!=bg(t))
    return o
s0=lambda n,z:(z==1 and n%2==0) or (2<=z<=n+1 and (n-z)%6==5) or (z<=0 and n+z>=5 and (n+z)%6==5)
s1=lambda n,z:(z==1 and n%2==1) or (z>=2 and z+2<=n and (n-z)%6==2) or (z<=0 and n+z>=2 and (n+z)%6==2)
# 1. staircases
A=136;M=68;x,y,z=np.indices((A,A,4));S=((x-y)//2+z)%2;bg=lambda t:(S+t//2)%2
p,c=bg(0),bg(1);ok=True
for t in range(2,14): p,c=step(p,c);ok&=np.array_equal(c,bg(t))
ck('staircases solve the rule, period 4',ok)
same=sum(np.roll(S,d,a)==S for a in range(3) for d in(1,-1));ck('every cell has exactly two equal neighbours, never opposite each other (no straight line)',(same==2).all() and not any((np.roll(S,1,a)==S)[same==2].__and__((np.roll(S,-1,a)==S)[same==2]).any() for a in range(3)))
mx=0;g=[]
for q in itertools.product(range(2),range(4)):
    o=run(bg,[(1,M+q[0],M+q[1],1)],60);mx=max(mx,max(int(e.sum()) for e in o));g.append(bool(o[-1][M-8:M+9,M-8:M+9].any()))
ck('staircases: single errors split and leave',mx<=2 and not any(g),'largest number of wrong cells per slice',mx)
o=run(bg,[(0,M+1,M,0),(1,M+1,M+1,0),(1,M+1,M,1)],90);w=lambda i:(M+(i+1)//2,M+i//2)
ok=all(o[n][w(i)+(0,)]==s0(n,i) and o[n][w(i)+(1,)]==s1(n,i) for n in range(90) for i in range(-95,96)) and all(e.sum()==sum(s0(n,i)+s1(n,i) for i in range(-95,96)) for n,e in enumerate(o))
ck('staircases: signal + wrong partner = formula of Stairs.stairs_source, 90 ticks',ok,[int(o[t].sum()) for t in(30,60,89)])
o=run(bg,[(1,)+w(0)+(0,),(3,)+w(1)+(1,)],90);ck('staircases: two single errors, two ticks apart, start a source',int(o[-1].sum())>=20,[int(o[t].sum()) for t in(30,60,89)])
# 2. K2 examples from two single errors, raw rule
x2,y2,z2=np.indices((12,12,260))
for n,X,e2 in (('sheets',((x2%3==0)^(y2%2==1)).astype(int),(3,4,4,131)),('stripes',(x2+y2)%2,(3,3,5,131))):
    b=lambda t,X=X:(X+t//2)%2
    o=run(b,[(1,3,4,130),e2],110);ck(n+': two single errors two ticks apart start a source',int(o[-1].sum())>int(o[55].sum())+8,[int(o[t].sum()) for t in(28,55,82,109)])
# 3. patterns missed by the scan
def pat(a,b,c,d,e,f,s,n):
    X,Y,Z=np.indices(n);X=X-n[0]//2;Y=Y-n[1]//2;Z=Z-n[2]//2;k=Z//f;Z=Z-k*f;X=X-k*d;Y=Y-k*e;k=Y//c;Y=Y-k*c;X=X-k*b;return (s>>((Z*c+Y)*a+X%a))&1
def half(lat,s,cell,T,n=(180,180,12)): # one parity half: cells with (x+y+z+t) odd are updated at tick t; s holds after tick 1
    B=pat(*lat,s,n);i=np.indices(n).sum(0)%2;off=(n[0]//2+n[1]//2+n[2]//2)%2;par=(i+off)%2;D=B.copy();x,y,z=cell;cc=(n[0]//2+x,n[1]//2+y,n[2]//2+z);out=[]
    t1=1 if (x+y+z)%2==0 else 2
    for t in range(1,T):
        if t>1:
            m=par==(t+1)%2
            for Q in(B,D):
                r=((sum(np.roll(Q,u,a) for a in range(3) for u in(1,-1))+1)//3)%2;Q[m]=((r-Q)%2)[m]
        if t==t1: D[cc]^=1
        out.append(B!=D)
    return out
o=half((14,1,1,7,0,1),1587,(3,0,0),61,(84,84,14))
f=np.argwhere(o[-1])-[42,42,7];ck('repeat cell 14, a single error travels in the plane (1,1,0) directions',len(f)<=4 and abs(f).max()>=25,'wrong cells after 60 ticks',f.tolist())
m=max(int(max(q.sum() for q in half((14,1,1,7,0,1),1587,(i,0,0),18,(84,84,14)))) for i in range(14));ck('same pattern: another single error has more than 12 wrong cells for a moment, so the scan of K2 dropped the pattern',12<m<20,m)
o=half((4,2,4,3,2,1),13881,(0,0,0),61,(180,24,24));f=np.argwhere(o[-1])-[90,12,12]
ck('repeat cell 16: a travelling signal of six cells, not a one-column line',len(f)==12 and abs(f[:,0]).min()>=50,len(f),'cells at |x| from',abs(f[:,0]).min(),'to',abs(f[:,0]).max())
# 4. holding pairs
N=[(0,1),(0,-1),(1,1),(1,-1),(2,1),(2,-1)]
def hold(S):
    m=sum(np.roll(S,-d,a) for a,d in N);r=[(m==2)&(np.roll(S,-d,a)==1)|(m==4)&(np.roll(S,-d,a)==0) for a,d in N]
    return sum(float((~r[2*a]&~np.roll(r[2*a+1],-1,a)).mean()) for a in range(3)),set(np.unique(m))<={2,3,4}
x,y,z=np.indices((12,12,12));L={'stripes':(x+y)%2,'sheets':((x%3==0)^(y%2==1)).astype(int),'tiles':((x%3==0)==(y%3==0)).astype(int),'staircases':((x-y)//2+z)%2}
h={k:hold(v) for k,v in L.items()};ck('holding neighbour pairs per cell >= 1 (counting proof, Hold.lean)',all(v[0]>=1-1e-9 and v[1] for v in h.values()),{k:round(v[0],2) for k,v in h.items()})
# 5. programs
sh=lambda c,t=50:subprocess.run(c,shell=True,capture_output=True,text=True,cwd=H,timeout=t).stdout
for f in('rescan2','cegar4','dens2','pairtest'): sh(f'[ -x {f} ] || g++ -O2 -march=native -o {f} {f}.cpp')
r=sh('./rescan2 8 0 1 1');ck('repeat cell 8: 66 patterns with travelling singles',' error 66;' in r)
r=sh('python3 wires.py w4.txt w8.txt v14.txt');ck('all of 6+66+168 patterns contain two parallel wires (hypotheses of Wires.lean)',r.count('pair')==4 and 'no wire' not in r,r.strip().replace('\n',' | '))
for L in(4,6): r=sh(f'PK=60 ./cegar4 1 {L} {L} 0 40 11 7 3 3 20 chk');ck(f'z-uniform, period {L}x{L}, with a straight line: every colouring has a growing pair',r.startswith('UNSAT'),r.strip())
r=sh('./dens2 48 48 1 400 1 400;./dens2 48 48 14 400 1 400').splitlines();g=lambda b:[float(l.split('[')[1].split()[0]) for l in r if l.startswith('stripes  0.002')][b];ck('stripes, density 0.002, 400 ticks: short torus far too optimistic',g(1)>4*g(0),'z-length 64:',g(0),' z-length 896:',g(1))
# 6. the 8x8 background: singles signal, all pairs bounded, a triple grows
G=np.array([[int(ch) for ch in l] for l in open(H+'bg8x8.txt').read().split()])
SEG,NE=256,16;S8=np.tile(G,(3,3))[:,:,None].repeat(SEG*NE,2);b8=lambda t:(S8+t//2)%2
p,c=b8(0),b8(1);ok=True
for t in range(2,8): p,c=step(p,c);ok&=np.array_equal(c,b8(t))
m=sum(np.roll(S8,d,a) for a in range(3) for d in(1,-1));ck('8x8: raw rule, period 4, sums 2..4',ok and m.min()>=2 and m.max()<=4)
rng=np.random.default_rng(3);errs=[];kind=[]
def add(k,L):
    for t,x,y,z in L: errs.append((t+1,8+x,8+y,SEG*k+SEG//2+z)) # +1: slices 0 and 1 are prescribed, so an error acts from tick 1 on
add(0,[(0,0,0,0)]);add(1,[(0,0,0,0),(4,-3,0,-3),(1,1,0,2)])
for k in range(2,NE):
    while True:
        d=rng.integers(-3,4,3);t=int(rng.integers(0,12))
        if (d.sum()+t)%2==0 and (t or d.any()): break
    x,y=(0,0) if k<6 else (4,4) if k<9 else map(int,rng.integers(0,8,2))
    add(k,[(0,x,y,0),(t,x+int(d[0]),y+int(d[1]),int(d[2]))])
o=run(b8,errs,122);cnt=lambda t:(o[t]|o[t-1]).reshape(24,24,NE,SEG).sum((0,1,3))
q=o[101].reshape(24,24,NE,SEG)[:,:,0];ck('8x8: single error on the line = two signals and nothing else',q.sum()==2 and q[8,8,SEG//2+100] and q[8,8,SEG//2-100])
ck('8x8: 14 random pairs stay small, raw rule',cnt(120)[2:].max()<=30,cnt(60)[2:].tolist(),'->',cnt(120)[2:].tolist())
ck('8x8: the triple grows',cnt(120)[1]>=cnt(60)[1]+4,int(cnt(60)[1]),'->',int(cnt(120)[1]))
for f in('certwide','reach'): sh(f'[ -x {f} ] || g++ -O2 -march=native -o {f} {f}.cpp')
r=sh('./certwide bg8x8.txt 8 8 A 6 4 4');ck('8x8: exact certificates, 46,144 near pairs: all bounded for ever','bounded for ever 46144, growing for ever 0, undecided 0' in r)
r=sh('./certwide bg8x8.txt 8 8 X 0 0 0 0 4 -3 0 -3 1 1 0 2');ck('8x8: the triple is an exact eternal source','GROWS FOR EVER' in r,r.split('\n')[0])
r=sh('./reach bg8x8.txt 8 8 8 2 7');ck('8x8: the windows of pairs_near.log and pairs_line.log cover all pairs','\nCOVERED' in r)
L=open(H+'pairs_near.log').read()+open(H+'pairs_line.log').read();ck('8x8: logs of the full run',L.count('growing for ever 0, undecided 0')==3 and '793920; bounded for ever 793920' in L and L.count('389446; bounded for ever 389446')==2)
print('%.0f s'%(time.time()-T0));print('all as expected' if not bad else 'PROBLEMS: %s'%bad)
