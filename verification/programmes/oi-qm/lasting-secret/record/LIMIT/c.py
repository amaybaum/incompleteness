# repaired third test of a.py: A's answer is given before B is asked, so for each x there is one joint table of (a,b0,b1)
import random, itertools, numpy as np
from fractions import Fraction as F
random.seed(2)
st=list(itertools.product((1,-1),repeat=3)); bad=tg=o=0
for t in range(60000):
    P=[]
    for x in (0,1):
        v=[random.choice([0,0,0,1,1,2,5]) for _ in st]
        if not sum(v): v[0]=1
        P.append([F(u,sum(v)) for u in v])
    ex=lambda x,f:sum(p*f(*z) for p,z in zip(P[x],st))
    S=ex(0,lambda a,b,c:a*b+a*c)+ex(1,lambda a,b,c:a*b-a*c)
    q=[ex(x,lambda a,b,c:int(b<0)) for x in (0,1)]; e=abs(ex(0,lambda a,b,c:c)-ex(1,lambda a,b,c:c))/2
    gap=2+2*q[0]+2*q[1]+2*e-S; bad+=gap<0; o+=S>2; tg+=gap==0 and S>2
print("S<=2+2(q0+q1)+2e: violations",bad,"S>2:",o,"exactly at the limit",tg)
r=.5**.5; A=np.eye(4);A[2:,2:]=[[r,r],[r,-r]]; B=np.eye(4)
for i,j,w in((1,1,r),(1,3,r),(3,1,r),(3,3,-r)): B[i,j]=w
def chances(u,n):
    v=np.eye(4)[1]; p=[]
    for k in range(n): p.append(v[1]**2); v=u @ v
    return np.array(p)
def parts(N,m=None):
    m=m or N
    if N==0: yield []; return
    for a in range(min(N,m),0,-1):
        for q in parts(N-a,a): yield [a]+q
def feas(M,y):
    m=M.shape[1]
    if np.abs(M @ np.linalg.lstsq(M,y,rcond=None)[0]-y).max()>1e-9: return False
    for s in range(1,2**m):
        J=[i for i in range(m) if s>>i&1]; X=M[:,J]; w,_,rk,_=np.linalg.lstsq(X,y,rcond=None)
        if rk==len(J) and w.min()>-1e-9 and np.abs(X @ w-y).max()<1e-9: return True
    return False
def fits(p,N,K):
    for cyc in parts(N):
        alt=[list({min(w[i:]+w[:i] for i in range(c)) for w in itertools.product((0,1),repeat=c)}) for c in cyc]
        for pat in itertools.product(*alt):
            cols=sorted({tuple(q[(o+k)%len(q)] for k in range(K)) for q in pat for o in range(len(q))})
            M=np.vstack([np.array(cols).T,np.ones(len(cols))])
            if feas(M,np.r_[p[:K],1]): return True
    return False
p=chances(B @ A,60)
for N in range(2,8):
    K=1
    while fits(p,N,K+1): K+=1
    print("N =",N,": best world is right for k = 0 ..",K-1,"; paper: wrong at some k <=",N+3)
c=np.array([(1+np.cos(2*np.pi*k/4))/2 for k in range(60)])
print("control (quarter steps 1,1/2,0,1/2,...), N=4 right for all 60:",fits(c,4,60)," N=3:",fits(c,3,60))
# clock world: states (time, level)
for T in (5,20,60):
    lv=sorted(set(np.round(p[:T],12))|{0.,1.}); print("clock world T =",T,"states",T*(len(lv)-1))
