# as kicks.py, but only changes whose four means add up to 0 (the only case in which A's question may alter how often a half's digits are equal)
import sys,numpy as np
from scipy.optimize import linprog
from fractions import Fraction as F
D=int(sys.argv[1]); W=int(sys.argv[2])
P=np.array([(a,b,c,D-a-b-c) for a in range(D+1) for b in range(D+1-a) for c in range(D+1-a-b)])/D
P=P[(P[:,0]*P[:,3]==0)|(P[:,1]*P[:,2]==0)]
u=P[:,0]-P[:,3]; v=P[:,1]-P[:,2]; e=P[:,0]+P[:,3]; o=P[:,1]+P[:,2]; n=len(P)
I0,I1=[a.ravel() for a in np.meshgrid(range(n),range(n),indexing='ij')]; keep=(u[I0]>=-1e-9)&(v[I1]>=-1e-9)|True
obj=2*u[I0]+2*v[I1]; al=[np.stack([u[I],-v[I]]) for I in (I0,I1)]; be=[np.stack([e[I],-o[I]]) for I in (I0,I1)]
def solve(K):
    M=K-1; A=[np.ones(len(I0))]; b=[1]
    for s in (0,1):
        for t in (0,1): A.append(np.einsum('ij,ik,jk->k',M,al[s],al[t])); b.append(0)
    N=[np.einsum('ij,ik,jk->k',K,be[s],be[t]) for s,t in ((0,0),(0,1),(1,0),(1,1))]
    for q in N[1:]: A.append(q-N[0]); b.append(0)
    r=linprog(-obj,A_eq=np.array(A),b_eq=b,method='highs'); return (-r.fun,r.x) if r.status==0 else (None,None)
res=[]
for i,(a,c) in enumerate((a,c) for a in (0,.1,.2,.35,.5,.75) for c in (0,.1,.2,.35,.5,.7,1,1.5) if a<=c and a*c<1):
    if i%3!=W: continue
    s=4/(a+c+2)
    if s>2+1e-9: continue
    K=np.array([[1-a*s,1-s],[1-s,1-c*s]]); val,x=solve(K)
    if val is None: continue
    sup=[(round(x[j],4),P[I0[j]].round(3).tolist(),P[I1[j]].round(3).tolist()) for j in np.nonzero(x>1e-9)[0]]; res.append((round(val,5),a,c,K.round(4).tolist(),sup))
res.sort(key=lambda r:-r[0])
for r in res[:3]: print(D,r)
