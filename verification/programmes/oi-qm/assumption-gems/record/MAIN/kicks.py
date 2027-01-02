# many dependent pairs (unlimited exchangeable family = mixture over hidden lam of independent alike pairs), changes that depend only on the compared digits.
# law of a pair given lam and A's question s: q_s = chances of (x right,p right),(right,wrong),(wrong,right),(wrong,wrong). K(w,v): mean change, w,v = are the two digits of a half unequal.
# For fixed K everything is linear in the law of lam: a linear program on a grid.
import sys,itertools,numpy as np
from scipy.optimize import linprog
D=int(sys.argv[1]); part=int(sys.argv[2]); parts=int(sys.argv[3]); vals=[float(v) for v in sys.argv[4].split(',')]
P=[(a/D,b/D,c/D,(D-a-b-c)/D) for a in range(D+1) for b in range(D+1-a) for c in range(D+1-a-b)]
P=np.array(P); u=P[:,0]-P[:,3]; v=P[:,1]-P[:,2]     # digit p relative to a: w=0 part: A-D ; w=1 part: C-B = -v
e=P[:,0]+P[:,3]; o=P[:,1]+P[:,2]
n=len(P); I0,I1=[a.ravel() for a in np.meshgrid(range(n),range(n),indexing='ij')]
obj=2*u[I0]+2*v[I1]
al=[np.stack([u[I],-v[I]]) for I in (I0,I1)]; be=[np.stack([e[I],-o[I]]) for I in (I0,I1)]
best=(-9,)
for idx,K in enumerate(itertools.product(vals,repeat=4)):
    if idx%parts!=part: continue
    K=np.array(K).reshape(2,2); M=K-1
    A=[np.ones(n*n)]; b=[1]
    for s in (0,1):
        for t in (0,1): A.append(np.einsum('ij,ik,jk->k',M,al[s],al[t])); b.append(0)
    N=[np.einsum('ij,ik,jk->k',K,be[s],be[t]) for s,t in ((0,0),(0,1),(1,0),(1,1))]
    for q in N[1:]: A.append(q-N[0]); b.append(0)
    r=linprog(-obj,A_eq=np.array(A),b_eq=b,method='highs')
    if r.status==0 and -r.fun>best[0]+1e-9:
        sup=[(round(r.x[i],4),tuple(P[I0[i]]),tuple(P[I1[i]])) for i in np.nonzero(r.x>1e-9)[0]]; best=(-r.fun,K.tolist(),sup)
print(D,part,best)
