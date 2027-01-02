# the change may also depend on the common hidden cause lam (which knows nothing of A's question). Then everything is linear in the joint law of (lam-class, K): one linear program.
import sys,numpy as np,itertools
from scipy.optimize import linprog
D=int(sys.argv[1]); mode=sys.argv[2]
P=np.array([(a,b,c,D-a-b-c) for a in range(D+1) for b in range(D+1-a) for c in range(D+1-a-b)])/D
if mode=="thin": P=P[(P>0).sum(1)<=2]
u=P[:,0]-P[:,3]; v=P[:,1]-P[:,2]; e=P[:,0]+P[:,3]; o=P[:,1]+P[:,2]; n=len(P)
I0,I1=[a.ravel() for a in np.meshgrid(range(n),range(n),indexing='ij')]
al=[np.stack([u[I],-v[I]]) for I in (I0,I1)]; be=[np.stack([e[I],-o[I]]) for I in (I0,I1)]
cols=[];obj=[];tag=[]
for K in itertools.product((-1,1),repeat=4):
    K=np.array(K,float).reshape(2,2); M=K-1; c=[np.ones(n*n)]
    for s in (0,1):
        for t in (0,1): c.append(np.einsum('ij,ik,jk->k',M,al[s],al[t]))
    N=[np.einsum('ij,ik,jk->k',K,be[s],be[t]) for s,t in ((0,0),(0,1),(1,0),(1,1))]
    c+= [q-N[0] for q in N[1:]]; cols.append(np.array(c)); obj.append(2*u[I0]+2*v[I1]); tag+= [K.ravel().astype(int).tolist()]*(n*n)
A=np.hstack(cols); c=np.concatenate(obj); b=[1]+[0]*7
r=linprog(-c,A_eq=A,b_eq=b,method='highs'); x=r.x
print("D",D,"best S",round(-r.fun,6)); 
for j in np.nonzero(x>1e-9)[0]: q=j%(n*n); print("  weight",round(x[j],5),"q0",P[I0[q]].round(3).tolist(),"q1",P[I1[q]].round(3).tolist(),"K",tag[j])
