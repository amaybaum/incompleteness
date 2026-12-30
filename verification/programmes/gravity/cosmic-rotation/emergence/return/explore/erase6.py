# q=3r: exact return amplitude Q_k = E[ chi_k(x_3 - x_{-1}) ], chi_k(x)=e(kx/r); erased exactly at the step in between.
# exact integers: counts of W mod q. d=1,2,3
from fractions import Fraction as Fr
import itertools, math, cmath, sys
R=lambda m:(m+1)//3
def Wcount(q,d):
    """number of configurations (a, slice-1 sites at distance 2) with W=sum_n R(a+T_n) = w mod q; returns list, total"""
    tot=[0]*q
    n=2*d
    for a in range(q):
        def poly(T):
            v=[0]*q
            for p in range(q): v[R(a+T+p)%q]+=1
            return v
        def mul(A,B):
            C=[0]*q
            for i,x in enumerate(A):
                if x:
                    for j,y in enumerate(B): C[(i+j)%q]+=x*y
            return C
        g=[poly(T) for T in range((2*d-2)*(q-1)+1)]
        if d==1: c=mul(g[0],g[0])
        elif d==2:
            K=[[None]*(q) for _ in range(q)]
            for i in range(q):
                for j in range(q):
                    s=[0]*q
                    for f in range(q):
                        s=[u+v for u,v in zip(s,mul(g[i+f],g[j+f]))]
                    K[i][j]=s
            c=[0]*q
            for i in range(q):
                for j in range(q): c=[u+v for u,v in zip(c,mul(K[i][j],K[i][j]))]
        for w in range(q): tot[w]+=c[w]
    return tot
def amp(q,cnt):
    r=q//3; N=sum(cnt); out=[]
    for k in range(1,r):
        h=[cmath.exp(2j*math.pi*k*R(s)/r) for s in range(q)]
        out.append(sum(cnt[w]*sum(h[(w-s)%q]*h[s].conjugate() for s in range(q))/q for w in range(q))/N)
    return out
if __name__=="__main__":
    for d in(1,2):
        for q in(6,9,12,15,18):
            c=Wcount(q,d); print(d,q,c if q<10 else '',[ '%.6f%+.6fi'%(z.real,z.imag) for z in amp(q,c)])
