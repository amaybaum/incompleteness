# as cg.py 'free', but the second note must keep its whole joint table with BOTH answers of A (not only their product)
import sys,numpy as np
import time
from itertools import product
from scipy.optimize import linprog
rng=np.random.default_rng(int(sys.argv[2])); tmax=float(sys.argv[1])
U=np.array(list(product((1,-1),repeat=3)),float); a,x,p=U.T; one=np.ones(8)
dig=((x<0)*2+(p<0)).astype(int); idx=4*dig[:,None]+dig[None,:]; OH=np.eye(16)[idx]; o=np.outer; f=[a*x+a*p,a*x-a*p]; ST=[(0,0),(0,1),(1,0),(1,1)]
A=[];D=[]
for C in (o(a*p,a*p),o(p,p),o(a*p,p),o(p,a*p)):
    for k in range(4): A1=np.zeros((4,8,8)); A1[k]=C; A.append(A1); D.append(-A1)
for k in (1,2,3): A1=np.zeros((4,8,8)); A1[k]=o(x*p,x*p); A1[0]=-o(x*p,x*p); A.append(A1); D.append(0*A1)
nr=len(A)
for v in (x,p):
    for k in (1,2,3): A1=np.zeros((4,8,8)); A1[k]=o(v,v); A1[0]=-o(v,v); A.append(0*A1); D.append(A1)
A=np.array(A);D=np.array(D); N=len(A)
def rows(Q0,Q1,g):
    Q=(Q0,Q1); W=np.array([np.einsum('bi,bj->bij',Q[s],Q[t]) for s,t in ST]); G=g[:,idx]
    return Q0@f[0]+Q1@f[1],np.einsum('sbij,csij,bij->cb',W,A,G)+np.einsum('sbij,csij->cb',W,D)
def price(y,B,it):
    Ya=np.einsum('c,csij->sij',y,A); Yd=np.einsum('c,csij->sij',y,D); pen=6.
    th=[np.log(rng.dirichlet(np.ones(8)*.2,B)+1e-9) for _ in range(2)]
    for k in range(it):
        Q=[(lambda e:e/e.sum(-1,keepdims=True))(np.exp(t-t.max(-1,keepdims=True))) for t in th]
        W=[np.einsum('bi,bj->bij',Q[s],Q[t]) for s,t in ST]
        co=-sum(np.einsum('bij,ij,ijk->bk',W[s],Ya[s],OH) for s in range(4)); g=np.where(co>=0,1.,-1.); G=g[:,idx]
        d=[np.tile(f[0],(B,1)),np.tile(f[1],(B,1))]
        for c,(s,t) in enumerate(ST):
            M=-(Ya[c]*G+Yd[c]); d[s]=d[s]+np.einsum('bij,bj->bi',M,Q[t]); d[t]=d[t]+np.einsum('bij,bi->bj',M,Q[s])
        for v in (x,p): e=(Q[0]-Q[1])@v; d[0]-=2*pen*e[:,None]*v; d[1]+=2*pen*e[:,None]*v
        for s in (0,1): th[s]=th[s]+.4*(d[s]-(d[s]*Q[s]).sum(1,keepdims=True))
    val=Q[0]@f[0]+Q[1]@f[1]+np.abs(co).sum(1)-sum(np.einsum('bij,ij->b',W[s],Yd[s]) for s in range(4))
    return Q,g,val
Aeq=np.zeros((4,32)); Aeq[0,:8]=1;Aeq[1,8:16]=1;Aeq[2,:8]=x;Aeq[2,8:16]=-x;Aeq[3,:8]=p;Aeq[3,8:16]=-p
def fix(q0,q1):
    q=np.r_[q0,q1]; q[q<1e-3]=0
    z=linprog(np.r_[np.zeros(16),np.ones(16)],A_ub=np.block([[np.eye(16),-np.eye(16)],[-np.eye(16),-np.eye(16)]]),b_ub=np.r_[q,-q],A_eq=Aeq,b_eq=[1,1,0,0],bounds=(0,None),method='highs'); return z.x[:8],z.x[8:16]
cols=[];Ss=[]
def add(Q0,Q1,g): S,r=rows(Q0,Q1,g); cols.extend(r.T); Ss.extend(S)
q=rng.dirichlet(np.ones(8)*.3,40); add(q,q,np.ones((40,16))); t0=time.process_time(); y=np.zeros(N); n=0
def lp():
    M=np.array(cols).T; RW=list(range(nr))
    z=linprog(-np.array(Ss),A_eq=np.vstack([M[RW],np.ones(M.shape[1])]),b_eq=np.r_[np.zeros(nr),1],bounds=(0,None),method='highs'); return z,abs(M@z.x).max()
while time.process_time()-t0<tmax:
    z,res=lp(); y=np.zeros(N); y[:nr]=-z.eqlin.marginals[:-1]
    Q,g,v=price(np.clip(y,-3,3)+rng.normal(size=N)*.1*(n%2)*(np.arange(N)<nr),60,120); k=np.argsort(-v)[:12]
    F=[fix(Q[0][i],Q[1][i]) for i in k]; q0=np.array([i[0] for i in F]); q1=np.array([i[1] for i in F]); add(q0,q1,g[k]); add(q0,q1,np.ones_like(g[k])); n+=1
    if n%6==1: print(n,"S",-z.fun,"new",v.max(),"res",res,flush=True)
z,res=lp(); print("FULL keep, biased answers: S",-z.fun,"residual",res)
