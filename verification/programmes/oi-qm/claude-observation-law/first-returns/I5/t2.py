import random, math, itertools
import numpy as np
random.seed(1); rng=np.random.default_rng(1)
# P6
def step(p,c,q,d,L,alpha=1):
    s=sum(np.roll(c,sg,ax) for ax in range(d) for sg in(1,-1)); return c,(alpha*s-p)%q
viol=0;n=0
for d,L in((1,12),(2,6)):
  for q in(2,3):
    for _ in range(60):
        sh=(L,)*d; dp,dc=rng.integers(0,q,(2,)+sh); out=[]
        for bg in range(3):
            p,c=rng.integers(0,q,(2,)+sh); a=((p+dp)%q,(c+dc)%q); b=(p,c)
            for t in range(25): a=step(*a,q,d,L); b=step(*b,q,d,L)
            out.append(((a[1]-b[1])%q).tobytes())
        n+=1; viol+= len(set(out))!=1
print('P6 released rule: cases',n,'background-dependent responses',viol)
# counter-control: mirror world: difference caused by a mover in two backgrounds (blank / first cell 1)
import io,contextlib
src=open('t1.py').read().split('bad=0;n=0')[0]
with contextlib.redirect_stdout(io.StringIO()): exec(src)
r=[]
for env in({},{(3,):1}):
    s1,f1=run(1,env,5,20,(0,)); s0,f0=run(1,env,5,20,()); r.append((f1,sorted(k for k in set(s1)|set(s0) if s1.get(k,0)!=s0.get(k,0))))
print('P6 counter-control mirror world responses differ:',r[0]!=r[1],r)
# P7
from collections import Counter
def H(c): 
    n=sum(c.values()); return -sum(v/n*math.log2(v/n) for v in c.values())
def cmi(tr): # I(past;next|now) from equiprobable list (past,now,next)
    return H(Counter((a,b) for a,b,_ in tr))+H(Counter((b,c) for _,b,c in tr))-H(Counter(b for _,b,_ in tr))-H(Counter(tr))
N,k=8,3
for t in range(1,8):
    tr=[]
    for s in itertools.product((0,1),repeat=N):
        X=[tuple(s[(i-u)%N] for i in range(k)) for u in range(t+2)]
        tr.append((tuple(X[:t]),X[t],X[t+1]))
    print('P7 ring N=8 k=3 t',t,'M_t=%.3f'%cmi(tr),end='; ')
tr=[(v,h,v) for v in(0,1) for h in(0,1)]   # swap: X0=v,X1=h,X2=v
J=[((v,h),(h,v)) for v in(0,1) for h in(0,1)]
print('\nP7 swap M=%.3f, I(V1;H1)=%.3f, I(V1;source value at 0)=%.3f'%(cmi(tr), 2-H(Counter(b for _,b in J)), 1.0))
# P8, P9
def D(m): m=m[m>0]; return float((m*np.log2(m)).sum())
def I(m,a,b): M=m.reshape(a,b); return D(m)-D(M.sum(0))-D(M.sum(1))
v=0
for _ in range(4000):
    a,b,c=rng.integers(2,5,3); n=a*b*c; mu=rng.dirichlet(np.ones(n)*rng.choice([.05,.3,2])); d0=D(mu)+math.log2(n)
    m=mu[rng.permutation(n)]
    if rng.random()<.5: w=rng.random(); m=w*m+(1-w)*mu[rng.permutation(n)]
    v+= I(m.reshape(a*b,c).sum(1),a,b)>d0+1e-9
print('P8 violations of I<=D:',v,'of 4000')
# non-unital control: uniform start on (V,A): V:=A  (erasing copy)
m=np.zeros(4)
for V in(0,1):
    for A in(0,1): m[A*2+A]+=.25
print('P8 control erasing copy, D0=0, I=%.3f'%I(m,2,2))
v=0; worst=0; n=6
for _ in range(400):
    p=rng.uniform(.01,.49); mu=rng.dirichlet(np.ones(2**n)*rng.choice([.02,.3,50])); d0=D(mu)+n
    m=mu[rng.permutation(2**n)].reshape((2,)*n)
    for ax in range(n): m=(1-p)*m+p*np.flip(m,ax)
    r=(D(m.ravel())+n)/d0/(1-2*p)**2; worst=max(worst,r); v+= r>1+1e-7
print('P9 violations',v,'of 400; largest ratio/(1-2p)^2 = %.4f'%worst)
