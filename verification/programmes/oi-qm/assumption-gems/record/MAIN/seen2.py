import sys,numpy as np,itertools
from scipy.optimize import linprog
r=(1-2**-.5)/2; D=int(sys.argv[1])
P=np.array([(a,b,c,D-a-b-c) for a in range(D+1) for b in range(D+1-a) for c in range(D+1-a-b)])/D; P=P[(P>0).sum(1)<=2]
ex=[]
for i in range(4):
    for j in range(4):
        if i!=j: q=np.zeros(4); q[i]=1-r; q[j]=r; ex.append(q)
P=np.vstack([P,ex]); u=P[:,0]-P[:,3]; v=P[:,1]-P[:,2]; e=P[:,0]+P[:,3]; o=P[:,1]+P[:,2]; n=len(P)
I0,I1=[a.ravel() for a in np.meshgrid(range(n),range(n),indexing='ij')]
al=[np.stack([u[I],-v[I]]) for I in (I0,I1)]; be=[np.stack([e[I],-o[I]]) for I in (I0,I1)]
cols=[];obj=[]
for K in itertools.product((-1,1),repeat=4):
    K=np.array(K,float).reshape(2,2); M=K-1; c=[np.ones(n*n)]
    g=lambda s,t:np.einsum('ij,ik,jk->k',M,al[s],al[t]); N=lambda s,t:np.einsum('ij,ik,jk->k',K,be[s],be[t])
    c+=[g(0,0),g(1,1),g(0,1),g(1,0), N(0,0)-N(1,1), N(0,0)+N(1,1)-N(0,1)-N(1,0), N(0,1)-N(1,0)]; cols.append(np.array(c)); obj.append(2*u[I0]+2*v[I1])
A=np.hstack(cols); c=np.concatenate(obj)
r_=linprog(-c,A_eq=A,b_eq=[1]+[0]*7,method='highs'); print(D,-r_.fun, 2+2**-.5); print("dual S*,c00,c11,c01,c10,d(00-11),d(silent),d(01-10)"); print((-r_.eqlin.marginals).round(5).tolist())
# smallest possible size of each multiplier at S* (range), with tiny slack
for k in range(1,8):
    rr=[]
    for s in (1,-1):
        ob=np.zeros(8); ob[k]=s; ob[0]=1000
        q=linprog(ob,A_ub=-A.T[::1],b_ub=-c,bounds=[(-20,20)]*8,method='highs'); rr.append(round(q.x[k],4))
    print(k,rr)
