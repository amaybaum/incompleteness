# one linked pair + ordinary cells whose state is their two digits (u,v), attainable preparations nu with sum nu*h=0 only (one hidden balance h).
# comparisons right for all of them, notes silent. Largest S of the pair, all tables, all marks (table may see x,a).
import numpy as np, itertools
from scipy.optimize import linprog
from scipy.linalg import null_space
from lp import pair,sg,B
G=list(itertools.product(B,B)); at=list(itertools.product(B,repeat=4))
def eta(S,H):
    r=pair(S); V=null_space(np.atleast_2d(H)).T if H is not None else np.eye(4)   # span of attainable preparations
    n=4*16*4+1; ix=lambda g,k,p,q:(g*16+k)*4+2*p+q
    A=[];b=[]
    for c in range(64):
        z=np.zeros(n); z[4*c:4*c+4]=1; A.append(z); b.append(1)
    U=[]
    for v in V:
        d=np.zeros(n)
        for x in B:
            for a in B:
                for w in (0,1):
                    z=np.zeros(n); t=0
                    for g in range(4):
                        for k,u in enumerate(at):
                            if u[:2]!=(x,a): continue
                            t+=v[g]*r[u]*sg(G[g][w])*sg(u[2+w])
                            for p in B:
                                for q in B:
                                    z[ix(g,k,p,q)]+=v[g]*r[u]*sg((p,q)[w])
                                    if w==0: d[ix(g,k,p,q)]+=sg(x)*v[g]*r[u]*sg(p)*sg(q)
                    A.append(z);b.append(t)
        for s in (1,-1):
            e=s*d; e[-1]=-1; U.append(e)
    c=np.zeros(n);c[-1]=1
    z=linprog(c,A_ub=np.array(U),b_ub=np.zeros(len(U)),A_eq=np.array(A),b_eq=b,bounds=[(0,1)]*(n-1)+[(0,None)],method="highs")
    return z.fun if z.status==0 else 9
def Smax(H):
    lo,hi=2,4
    if eta(4,H)<1e-7: return 4
    for _ in range(9):
        m=(lo+hi)/2
        if eta(m,H)<1e-7: lo=m
        else: hi=m
    return lo
if __name__=="__main__":
    u=np.array([sg(g[0]) for g in G]);v=np.array([sg(g[1]) for g in G])
    print("no balance (all preparations): S <=",Smax(None))
    for n,h in [("parity uv",u*v),("u",u),("v",v),("u+v",u+v),("u-v",u-v),("uv+u",u*v+u),("uv+.5",u*v+.5),("uv+.3u",u*v+.3*u),("uv+.3u+.4v",u*v+.3*u+.4*v),("uv+.3u+.4v+.2",u*v+.3*u+.4*v+.2)]:
        print("balance h =",n,": S up to %.3f"%Smax(h))
    rng=np.random.default_rng(1)
    for _ in range(8):
        h=rng.normal(size=4); print("random",np.round(h,2),"%.3f"%Smax(h))
