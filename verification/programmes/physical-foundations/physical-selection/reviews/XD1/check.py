# Opponent's checks. numpy only; exact fractions where marked.
import itertools, math
from fractions import Fraction as F
import numpy as np
bad=[]
def ok(n,c,i=''):
    print(('ok   ' if c else 'FAIL ')+n,i)
    if not c: bad.append(n)
rng=np.random.default_rng(7)

# 1 steps that differ from tick to tick: exchange neighbouring values. delta*d -> 0, delta*d^2 stays
def chain(K):
    # values K,K-1,..,1 and K zeros; total M; goal: the values sit where the zeros were
    M=K*(K+1)//2; place=list(range(K,0,-1))+[0]*K; start=place[:]; worst=0
    # move by swaps of value v with value v-1 only: bubble the target arrangement
    goal=[0]*K+list(range(K,0,-1)); n=0
    lab=sorted(range(2*K),key=lambda i:-start[i]); want=sorted(range(2*K),key=lambda i:-goal[i])
    rank={c:i for i,c in enumerate(want)}; order=lab[:]
    done=False
    while not done:
        done=True
        for i in range(2*K-1):
            if rank[order[i]]>rank[order[i+1]]:
                a,b=order[i],order[i+1]; worst=max(worst,abs(place[a]-place[b])); place[a],place[b]=place[b],place[a]
                order[i],order[i+1]=b,a; done=False; n+=1
    return F(worst,M),2*K,all(place[i]==0 or start[i]==0 for i in range(2*K)) and place==goal
r=[chain(K) for K in (2,5,14,40)]
print('     delta, classes, delta*d, delta*d^2:',[(str(a),b,round(float(a*b),3),round(float(a*b*b),2)) for a,b,_ in r])
ok('1 varying steps: told apart with certainty although delta*d < 2',all(c for *_,c in r) and all(a*b<2 for a,b,_ in r) and r[0][0]==F(1,3))
ok('1 the weaker bound delta*d^2 >= 2 holds',all(a*b*b>=2 for a,b,_ in r))

# 2 world W: definite digits, additive contacts, turns, readings, AND with a bath that is not given back
n=3; N=4**n
X=np.array([[(s>>i)&1 for i in range(n)] for s in range(N)]); P=np.array([[(s>>(n+i))&1 for i in range(n)] for s in range(N)])
idx=lambda x,p:(x<<np.arange(n)).sum(1)+((p<<np.arange(n)).sum(1)<<n)
def perm(f): 
    x,p=X.copy(),P.copy(); f(x,p); return idx(x,p)
def copyc(c,t):
    def f(x,p): x[:,t]^=x[:,c]; p[:,c]^=p[:,t]
    return perm(f)
def turn(c):
    def f(x,p): x[:,c],p[:,c]=p[:,c].copy(),x[:,c].copy()
    return perm(f)
def andc(a,b,t):
    def f(x,p):
        y=p[:,t].copy(); x[:,t]^=x[:,a]&x[:,b]; p[:,a]^=x[:,b]&y; p[:,b]^=x[:,a]&y
    return perm(f)
def push(w,g): v=np.zeros(N); np.add.at(v,g,w); return v
def bath(w,cs=range(n)):
    for c in cs: w=(w+push(w,perm(lambda x,p:p.__setitem__((slice(None),c),p[:,c]^1))))/2
    return w
def best(w):
    return max(max(w[(X[:,c]==a)&(P[:,c]==b)].sum() for a in (0,1) for b in (0,1)) for c in range(n))
def read(w,c,axis):   # first or second digit is read for good, the other one is disturbed by the note
    if axis: w=push(w,turn(c))
    k=rng.integers(0,2); v=np.where(X[:,c]==k,w,0)
    if v.sum()<1e-12: v=np.where(X[:,c]!=k,w,0)
    w=bath(v/v.sum(),[c])
    return push(w,turn(c)) if axis else w
def run(withbath,trials,steps=14):
    top=0
    for _ in range(trials):
        kn=rng.integers(0,2,n); w=np.ones(N)
        for c in range(n): w=w*((P if kn[c] else X)[:,c]==0)
        w/=w.sum()
        for _ in range(steps):
            k=rng.integers(0,5); a,b,t=rng.permutation(n)
            if k==0: w=push(w,copyc(a,b))
            elif k==1: w=push(w,turn(a))
            elif k in (2,3): w=push(w,andc(a,b,t)); w=bath(w) if withbath else w
            else: w=read(w,a,rng.integers(0,2))
            top=max(top,best(w))
    return top
a,b=run(True,1500),run(False,300)
ok('2 AND with a bath that leaves: nobody passes 1/2, readings with records included',a<=.5+1e-12,a)
ok('2 control: the same circuits with a returned reaction do pass',b>.55,round(b,3))
w=np.ones(N)*((P[:,0]==0)&(P[:,1]==0)&(X[:,2]==0)); w/=w.sum(); w=bath(push(w,andc(0,1,2)))
ok('2 the AND itself is right',w[X[:,2]!=(X[:,0]&X[:,1])].sum()==0)

# 3 the reaction comes back with chance r (exact): both digits of carrier 3, given p1=p2=0
def both(r): return (r*F(3,8)+(1-r)*F(1,4)*F(3,8))/(r*F(5,8)+(1-r)*F(1,4))
ok('3 r=1 gives 3/5; 1/2 is reached at r=1/3 only',both(F(1))==F(3,5) and both(F(1,3))==F(1,2) and both(F(1,4))<F(1,2))
start=np.ones(N)*((P[:,0]==0)&(P[:,1]==0)&(X[:,2]==0)); start/=start.sum(); u=push(start,andc(0,1,2))
def sim(r):
    v=r*u+(1-r)*bath(u,[0,1]); g=(P[:,0]==0)&(P[:,1]==0)
    return v[g&(X[:,2]==0)&(P[:,2]==0)].sum()/v[g].sum()
ok('3 same by enumeration',all(abs(sim(float(q))-float(both(q)))<1e-12 for q in (F(0),F(1,4),F(1,3),F(1,2),F(1))))

# 4 digits 0..q-1, ordinary reaction, no copying needed
def qd(q):
    d={}
    for a,b,p in itertools.product(range(q),repeat=3):
        if (b*p)%q==0 and (a*p)%q==0: d[((a*b)%q,p)]=d.get(((a*b)%q,p),0)+1
    return F(max(d.values()),sum(d.values()))
ok('4 q = 2,3,5,7: (2q-1)/(q^2+q-1) > 1/q',all(qd(q)==F(2*q-1,q*q+q-1)>F(1,q) for q in (2,3,5,7)),[str(qd(q)) for q in (2,3,5,7)])

# 5 ring world: answers with exchange of the carrier; error against a round carrier for many readings
def ring(N):
    th=2*math.pi*(np.arange(N)+.5)/N
    def p(f): w=np.clip(np.cos(th-f),0,None); return w/w.sum()
    return th,p
one=[]
for N_ in (16,64,256,1024):
    th,p=ring(N_); fs=rng.random(400)*2*math.pi; as_=rng.random(400)*2*math.pi
    one.append(max(abs(p(f)[np.cos(th-a)>0].sum()-(1+math.cos(f-a))/2) for f,a in zip(fs,as_)))
print('     largest error of one reading at arbitrary angles, N=16,64,256,1024:',['%.5f'%x for x in one],' times N:',[round(x*N_,2) for x,N_ in zip(one,(16,64,256,1024))])
ok('5 one reading is wrong by at most about 1.6/N, so n readings by at most n times that',all(x*N_<1.7 for x,N_ in zip(one,(16,64,256,1024))))
th,p=ring(256); sx,sz=np.sign(np.cos(th)),np.sign(np.cos(th-math.pi/2))
def leak(r):
    A=[]
    for k in range(4):
        q=p(math.pi/4+k*math.pi/2); A.append(r*(q@(sx*sz))+(1-r)*(q@sx)*sz.mean())
    return (A[0]+A[2]-A[1]-A[3])/4
ok('5 old carrier returns with chance r, else a fresh unknown one: leak = .414 r',all(abs(leak(r)-.41421*r)<1e-3 for r in (0,.01,.1,1)))
ok('5 two ring carriers: every table of definite answers has score <= 2',max(a*b+a*d+c*b-c*d for a,b,c,d in itertools.product((1,-1),repeat=4))==2)

# 6 a sector that is never read but acts: it copies x of one half. Quantum pair -> score 2
Z=np.diag([1.,-1]); Xm=np.array([[0,1.],[1,0]]); v=np.array([1,0,0,1])/2**.5; R=np.outer(v,v)
D=(R+np.kron(Z,np.eye(2))@R @ np.kron(Z,np.eye(2)))/2
def score(R):
    T=np.array([[np.trace(R @ np.kron(a,b)) for b in (Z,Xm)] for a in (Z,Xm)]); return 2*math.sqrt((T**2).sum())
ok('6 unread sector that copies: best score falls from 2.828 to 2',abs(score(R)-8**.5)<1e-9 and abs(score(D)-2)<1e-9)

# 7 bilinear table z z'/2 of the "copying contact": toy set passes, box fails
def table(K): return all(z*u/2<=(1+x*y)/2+1e-12 for x,z in K for y,u in K)
g=np.linspace(-1,1,21)
toy=[(x,z) for x in g for z in g if abs(x)+abs(z)<=1+1e-9]
ok('7 toy carriers |x|+|z|<=1 pass the contact premises, the box does not',table(toy) and not table([(1,1),(-1,1)]))
print('     units: D5 bound .0938 is for means; as a chance',round((2**.5-1)/(3+2**.5)/2,4))
print('all as expected' if not bad else 'NOT as expected: %s'%bad)
