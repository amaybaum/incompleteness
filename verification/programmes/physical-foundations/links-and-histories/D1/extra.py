import numpy as np, itertools as it
from planar2 import *
# 1. which demands do the work? drop acts
qk=quantum_keys()
def run(useTi,useSw):
    sv=[];
    for fp,fm in it.product([1,-1],repeat=2):
      for P in sp:
        if P[1][0]+P[1][1]<0: continue
        for Q in sp:
          T=contact(fp,fm,P,Q); Ti=np.linalg.inv(T); isq=tuple(np.rint(T*2).astype(int).ravel()) in qk
          for rho in(1,-1):
            for eta in((1,-1) if useSw else (1,)):
              S=swap(eta); ops=[T]+[Ti]*useTi; ops+=[S @ A @ S for A in ops]*useSw
              if all((eff @ B @ loc(k,l,rho) @ A @ starts).min()>-1e-9 for A in ops for B in ops for k in range(6) for l in range(6)): sv.append((isq and rho==1 and eta==1,P,Q,fp,fm,rho,eta))
    return sv
for a in(1,0):
    for b in(1,0):
        r=run(a,b); print("reverse allowed" if a else "no reverse     ","roles exchanged" if b else "fixed roles    ","survivors",len(r),"not quantum",sum(not x[0] for x in r))
# 2. uncopied value S for each survivor: v = alpha*(a+b)
for x in run(1,1):
    _,P,Q,fp,fm,_,_=x; v=Q[0][0]*(P[0][0]+P[0][1]); T=contact(fp,fm,P,Q)
    print("F",fp,fm,"v",v,"S = 1+9v/8 =",1+9*v/8,"| twice = nothing:",np.allclose(T @ T,np.eye(10)))
# 3. closed loop of three: letters of three real bodies; contact 1-3 with the joint number named the other way
E=np.eye(2);Z=np.diag([1.,-1]);X=np.array([[0,1.],[1,0]]);Y=X @ Z
L=[];lab=[]
for a in it.product(range(4),repeat=3):
    if a.count(3)%2: continue
    M=np.kron(np.kron((E,Z,X,Y)[a[0]],(E,Z,X,Y)[a[1]]),(E,Z,X,Y)[a[2]]); L.append(M); lab.append(a)
L=np.array(L); nn=np.array([np.trace(m @ m.T) for m in L])
def sup(U): return np.einsum('aij,jk,bkl,il->ab',L,U,L,U,optimize=True)/nn[:,None]
def cn(c,t):
    U=np.zeros((8,8))
    for i in range(8):
        b=[(i>>2)&1,(i>>1)&1,i&1]; b[t]^=b[c]; U[b[0]*4+b[1]*2+b[2],i]=1
    return U
T12,T23,T13,T31=[sup(cn(*p)) for p in((0,1),(1,2),(0,2),(2,0))]
def R(k): t=np.pi/6*k; return np.array([[np.cos(t),-np.sin(t)],[np.sin(t),np.cos(t)]])
Th=np.diag([-1. if (a[0]==3 and a[2]==3) else 1. for a in lab])
kets=[R(k) @ np.array([1,0]) for k in range(6)]
prod=np.array([[v @ m @ v for m in L] for v in (np.kron(np.kron(a,b),c) for a in kets for b in kets for c in kets)])
turn={}
def Rt(k,l,m):
    if (k,l,m) not in turn: turn[(k,l,m)]=sup(np.kron(np.kron(R(k),R(l)),R(m)))
    return turn[(k,l,m)]
effs=prod/nn
for name,A in(("same naming",T13),("pair 1-3 mirrored",Th @ T13 @ Th)):
    AA=Th @ T31 @ Th if name!="same naming" else T31
    lo1=(effs @ AA @ Rt(1,0,1) @ A @ prod.T).min()          # the pair 1-3 alone
    lo=9
    for k in((0,0,0),(1,0,0),(0,1,0),(0,0,1),(1,1,1),(1,0,1),(1,1,0),(0,1,1)):
        lo=min(lo,(effs @ A @ Rt(*k) @ T23 @ T12 @ prod.T).min())
    print(name,": lowest chance pair 1-3 alone %.4f, after contacts 1-2, 2-3, 1-3 %.4f"%(lo1,lo))
