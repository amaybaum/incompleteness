# strict condition: tables fixed on neat fractions, weights and changes by a linear program (so every condition holds to solver accuracy)
import sys,numpy as np
from itertools import product
from scipy.optimize import linprog
import scipy.sparse as sp
src=open("MAIN/strong.py").read(); sys.argv=["x","strong","1","1","1"]; exec(src[:src.index("def un(")])
O=list(product((1,-1),repeat=3)); den=int(sys.stdin.readline())
def q(d): return np.array([d.get(k,0.) for k in O])
def fams():
    al=[k/den for k in range(den//2+1)]; out=[]
    for u in al:
        A=(q({(1,1,1):u,(-1,1,1):.5-u,(-1,-1,-1):.5}),q({(1,1,-1):.5,(-1,-1,1):.5})); B_=(q({(1,1,1):.5,(-1,-1,-1):.5}),q({(1,1,-1):.5,(1,-1,1):.5-u,(-1,-1,1):u})); out+=[A,B_]
        for v in al: out.append((q({(1,1,1):u,(1,1,-1):.5-u,(-1,-1,-1):.5}),q({(1,1,-1):.5,(-1,-1,1):v,(-1,-1,-1):.5-v})))
    return out
def solve(FM):
    n=len(FM); A=np.zeros((m+1,17*n)); c=np.zeros(17*n)
    for l,(a0,a1) in enumerate(FM):
        Q=(a0,a1); W=np.array([np.outer(Q[s],Q[t]) for s,t in ST]); A[:m,17*l]=np.einsum('cktu,ktu->c',D,W); A[:m,17*l+1:17*l+17]=np.einsum('cktug,ktu->cg',GA,W); A[m,17*l]=1; c[17*l]=-(a0@f[0]+a1@f[1])
    I=[];J=[];V=[];r=0
    for l in range(n):
        for g in range(1,17):
            for s in (1,-1): I+=[r,r];J+=[17*l+g,17*l];V+=[s,-1];r+=1
    z=linprog(c,A_ub=sp.csr_matrix((V,(I,J)),shape=(r,17*n)),b_ub=np.zeros(r),A_eq=A,b_eq=np.r_[np.zeros(m),1],bounds=[(0,None) if k%17==0 else (None,None) for k in range(17*n)],method='highs'); return z
if __name__=="__main__":
    FM=fams(); z=solve(FM); print(den,"tables",len(FM),z.status,"S",-z.fun if z.fun else None)
    if z.status==0:
        X=z.x.reshape(-1,17)
        for l in np.argsort(-X[:,0]):
            if X[l,0]>1e-7: print("w",round(X[l,0],6),"q0",{k:round(float(v),4) for k,v in zip(O,FM[l][0]) if v>0},"q1",{k:round(float(v),4) for k,v in zip(O,FM[l][1]) if v>0},"G",np.round(X[l,1:]/X[l,0],4).tolist())
