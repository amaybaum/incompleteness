"""n copies, near strings with an even number of Z, one run.  Is the table k(s;b)=prod c(s_i,b_i) ordinary?
Gilbert's algorithm; the verdict NO is then checked exactly: value of an integer weight against its exact ordinary maximum."""
import itertools, math, sys
from fractions import Fraction as F
def setup(c,n):
    S=[s for s in itertools.product((0,1),repeat=n) if sum(s)%2==0]; B=list(itertools.product((0,1),repeat=n))
    k=[[math.prod(c[a][b] for a,b in zip(s,t)) for t in B] for s in S]
    return S,B,k
def best(W):
    m=len(W); nb=len(W[0]); col=list(zip(*W)); r=None
    for u in itertools.product((1,-1),repeat=m-1):
        u=(1,)+u; v=[sum(x*y for x,y in zip(u,cc)) for cc in col]; t=sum(map(abs,v))
        if r is None or t>r[0]: r=(t,u,[1 if x>=0 else -1 for x in v])
    return r
def test(c,n,steps):
    S,B,k=setup(c,n); kf=[[float(x) for x in r] for r in k]; cells=[(i,j) for i in range(len(S)) for j in range(len(B))]
    q=[[0.]*len(B) for _ in S]
    for it in range(steps):
        W=[[kf[i][j]-q[i][j] for j in range(len(B))] for i in range(len(S))]
        d2=sum(x*x for r in W for x in r)
        t,u,w=best(W); val=sum(W[i][j]*kf[i][j] for i,j in cells)
        if d2<1e-7: return 'passes (numerical)',d2
        if val>t+1e-3*math.sqrt(d2) or it==steps-1:
            for big in (1,2,3,5,9,20,200):
                sc=big/max(abs(x) for r in W for x in r); Wi=[[round(x*sc) for x in r] for r in W]
                T=best(Wi)[0]; V=sum(Wi[i][j]*k[i][j] for i,j in cells)
                if V>T: return 'FAILS, exactly: %s = %.5f > %d'%(V,float(V),T),d2,Wi
            if it==steps-1: return 'undecided',d2
        D=[[u[i]*w[j]-q[i][j] for j in range(len(B))] for i in range(len(S))]
        g=sum(D[i][j]*W[i][j] for i,j in cells)/sum(D[i][j]**2 for i,j in cells); g=max(0,min(1,g))
        for i,j in cells: q[i][j]+=g*D[i][j]
if __name__=='__main__':
    a,b=F(2,5),F(3,5)
    T={'A (1,2/5;2/5,-1)':[[F(1),a],[a,F(-1)]],'B (4/5,3/5;4/5,-3/5)':[[F(4,5),b],[F(4,5),-b]],'right angle (4/5,3/5;3/5,-4/5)':[[F(4,5),b],[b,F(-4,5)]]}
    for nm,c in T.items():
        for n,st in ((2,4000),(3,4000),(4,300)): print(nm,'n =',n,*test(c,n,st),flush=True)
