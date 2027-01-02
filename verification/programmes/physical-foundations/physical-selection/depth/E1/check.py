"""Checks for the universality record. About 30 s, needs numpy."""
import numpy as np, itertools, time
from fractions import Fraction as F
from math import gamma, pi, asin, sqrt, comb
t0=time.time(); rng=np.random.default_rng(7); bad=0
def ok(name,c,val=''):
    global bad; bad+=not c; print(('ok   ' if c else 'FAIL ')+name,val)
K=list(itertools.product((0,1),repeat=4))
pr={k:F(int((k[0]^k[1])==(k[2]&k[3])),2) for k in K}; co={k:F(int(k[0]==k[1]),2) for k in K}
def wire(P):
    Q=dict.fromkeys(K,0)
    for x,y,a1,b1,a2,b2 in itertools.product((0,1),repeat=6): Q[a1^a2,b1^b2,x,y]+=P[a1,b1,x,y]*P[a2,b2,x&a1,y&b1]
    return Q
def S(P):
    E=lambda x,y: sum((-1)**(a^b)*P[a,b,x,y] for a in(0,1) for b in(0,1))
    return E(0,0)+E(0,1)+E(1,0)-E(1,1)
mix=lambda e:{k:e*pr[k]+(1-e)*co[k] for k in K}
# (a) signs of many copies
f=lambda E:2/pi*asin(E)
ok('a1 Tsirelson point goes exactly to the classical bound',abs(4*f(1/sqrt(2))-2)<1e-14)
ok('a2 beyond 2sqrt2 stays above 2, box point is fixed',4*f(.72)>2 and 4*f(1)==4)
E=.999
for _ in range(60):E=f(E)
ok('a3 repeated signs end at S=0 from E=.999',E<1e-8)
cnt=0
for _ in range(4000):
    m=rng.normal(size=(4,3)); m/=np.linalg.norm(m,axis=1)[:,None]; T=np.linalg.qr(rng.normal(size=(3,3)))[0]
    C=m[:2] @ T@m[2:].T
    cnt+=max(abs(sum((-1)**(i==j)*f(max(-1,min(1,C.flat[i]))) for i in range(4))) for j in range(4))>2+1e-12
ok('a4 vector (quantum) tables always land inside S<=2',cnt==0)
# (b) wiring
P={F(1,100),F(1,7),F(1,2),F(9,10)}
ok('b1 wiring maps e to (3e-e^2)/2 (degree-2 identity, checked at 4 points, exact)',all(wire(mix(e))==mix((3*e-e*e)/2) for e in P))
for d,exp in ((F(1,10),True),(F(2,5),False)):
    e=.05
    for _ in range(500): e=float(1-d)*(3*e-e*e)/2
    st=max(0,3-2/float(1-d)); ok(f'b2 noise of shared-coin type {d}: end value e*',abs(e-st)<1e-9,f'S={2+2*e:.3f}')
def white(d,e):
    P={k:float(v) for k,v in mix(e).items()}; s=[]
    for _ in range(200):
        P=wire(P); P={k:(1-d)*v+d/4 for k,v in P.items()}
        for x,y in itertools.product((0,1),repeat=2):
            n=sum(P[a,b,x,y] for a in(0,1) for b in(0,1))
            for a in(0,1):
                for b in(0,1):P[a,b,x,y]/=n
        s.append(S(P))
    return max(s),s[-1]
w=white(.001,.3); ok('b3 white noise .001 per step: rises beyond 2sqrt2, then ends classical',w[0]>3.6 and abs(w[1])<1e-6,f'max {w[0]:.3f}')
# (d) box world through coarse instruments
def boxS(g,h):
    p,q=g/abs(g).sum(0),h/abs(h).sum(0); M=np.outer(p[:,0],q[:,0]+q[:,1])+np.outer(p[:,1],q[:,0]-q[:,1]); return abs(M).sum()
v=np.mean([boxS(rng.normal(size=(3000,2)),rng.normal(size=(3000,2))) for _ in range(6)])
ok('d1 box world, Gaussian weights, 3000 questions: S near pi/sqrt2',abs(v-pi/sqrt(2))<.02,f'{v:.4f} vs {pi/sqrt(2):.4f}')
def law(k):
    one={(1,0):.25,(-1,0):.25,(0,1):.25,(0,-1):.25}; L={(0,0):1.}
    for _ in range(k):
        N={}
        for (a,b),p in L.items():
            for (c,d),r in one.items(): N[a+c,b+d]=N.get((a+c,b+d),0)+p*r
        L=N
    return np.array(list(L)),np.array(list(L.values()))
def Sk(k):
    x,p=law(k); m=(abs(x[:,0])*p).sum()
    return (p[:,None]*p*abs(np.outer(x[:,0],x[:,0]+x[:,1])+np.outer(x[:,1],x[:,0]-x[:,1]))).sum()/m**2
s=[Sk(k) for k in (1,2,3,4,8,16,30)]
ok('d2 grouping sharp questions k=1,2,3,4,8,16,30: S from 4 to pi/sqrt2',abs(s[0]-4)<1e-12 and abs(s[-1]-pi/sqrt(2))<.03,' '.join(f'{z:.3f}' for z in s))
def stab(a,n):
    U=rng.uniform(-pi/2,pi/2,n);W=rng.exponential(size=n)
    return abs(np.sin(a*U)/np.cos(U)**(1/a)*(np.cos((1-a)*U)/W)**((1-a)/a))
r=[]
for a in (2,1.7,1.5,4/3,1.2,1.05):
    q,p=stab(a,2000000),stab(a,2000000); ex=2/pi*gamma(1-1/a); mx,mn=np.maximum(q,p),np.minimum(q,p)
    r.append((a,((((q+p)**a+abs(q-p)**a)**(1/a)-2**(1/a)*mx).mean()+2**(1/a)*(2*ex-mn.mean()))/ex))
ok('d3 heavy tails: S(alpha) >= 4^(1/alpha); above 2sqrt2 at 4/3',all(z>=4**(1/a)-2e-3 for a,z in r) and r[3][1]>2.86,' '.join(f'{a:.2f}:{z:.3f}' for a,z in r))
z=rng.normal(size=(1000000,3))+1j*rng.normal(size=(1000000,3)); v=(pi/2)**1.5*abs(z.prod(1).real).mean()
ok('d4 three sides, box world: Mermin value (pi/2)^2 > 2',abs(v-(pi/2)**2)<.02,f'{v:.3f}')
def gue(d):
    a=rng.normal(size=(d,d)); a=(a+a.T)/2; return a/abs(np.linalg.eigvalsh(a)).max()
def nrm(ms,A,B):
    V=rng.normal(size=A[0].shape);V/=np.linalg.norm(V)
    for _ in range(300):
        U=sum(s*(a@V@b) for s,a,b in zip(ms,A,B)); l=np.linalg.norm(U);V=U/l
    return l
d=60;A=[gue(d),gue(d)];B=[gue(d),gue(d)]
u=[nrm((2*np.cos(t),2*np.sin(t)),A,B) for t in np.linspace(0,pi/4,5)]
ok('d5 quantum carriers with 60 levels, two random observables a side: no S above 2',max(u)<2+1e-6 and u[-1]<1.75,' '.join(f'{x:.3f}' for x in u))
h=[]
for N in (100,10000,300000):
    g=rng.normal(size=(N,2)); s=[(g @ np.array([np.cos(t),np.sin(t)])).max() for t in np.linspace(0,2*pi,180)]; h.append((max(s)/min(s),np.mean(np.linalg.norm(g,axis=1)>.9*min(s))))
ok('d6 classical simplex through two mean numbers: rounder, rim states rarer',h[0][0]>h[2][0] and h[0][1]>h[2][1],' '.join(f'{x:.2f}/{y:.4f}' for x,y in h))
# composition budget: smallest outer/inner over invariant ellipsoids
def lam(outer2,mult):  # outer2=(x^2,y^2,T^2) largest product; inner from facets with |u|=mult
    b=1e9
    for t in np.exp(np.linspace(-2,2,40001)): b=min(b,((outer2[0]+outer2[1])*t+outer2[2])*(2*mult/t+mult**2))
    return sqrt(b)
ok('d7 pairs: round cells 3, two-bit boxes (1+sqrt2)^2-1',abs(lam((1,1,1),1)-3)<1e-6 and abs(lam((2,2,4),1)-(2+2*sqrt(2)))<1e-6)
V=[np.r_[a,b,np.outer(a,b).ravel()] for a in itertools.product((1,-1),repeat=2) for b in itertools.product((1,-1),repeat=2)]
box=[np.r_[0,0,0,0,s] for s in itertools.product((1,-1),repeat=4) if np.prod(s)<0]
D=np.array([1,1,1,1]+[1/sqrt(2)]*4)
out=max((D*np.array(z)**2).sum() for z in V+box)
inn=min(1/sqrt(sum((np.array([sa*(i==0),sa*(i==1),sb*(j==0),sb*(j==1)]+[sa*sb*(i==k and j==l) for k in(0,1) for l in(0,1)])**2/D)) ) for i in(0,1) for j in(0,1) for sa in(1,-1) for sb in(1,-1))
ok('d8 all 24 corners and 16 faces of the two-box body: ratio 2+2sqrt2 is reached',abs(sqrt(out)/inn-(2+2*sqrt(2)))<1e-9,f'{sqrt(out)/inn:.4f}')
for n in (2,4,8):
    r=[]
    for _ in range(300):
        X=rng.normal(size=(n,n))+1j*rng.normal(size=(n,n)); X=X+X.conj().T; X-=np.trace(X)/n*np.eye(n); X/=np.linalg.norm(X); r.append(1/(n*abs(np.linalg.eigvalsh(X)[0])))
    X=np.diag([1-n]+[1]*(n-1))/sqrt(n*(n-1.)); i=1/(n*(n-1)/sqrt(n*(n-1.)))
    ok(f'd9 quantum states with {n} levels: ratio {n-1}',min(r)>=i-1e-12 and abs(sqrt(1-1/n)/i-(n-1))<1e-9)
M=np.eye(5); 
for _ in range(200): M=rng.normal(size=(5,5))@M; M/=np.linalg.norm(M,2)
ok('d10 200 random lossy contacts, five numbers: one number is left',np.linalg.svd(M)[1][1]<1e-6)
print('time %.0f s'%(time.time()-t0)); print('all as expected' if not bad else f'{bad} FAILED')
