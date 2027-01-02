# exact witnesses (numbers a+b*sqrt3, integers) for every non-quantum sign pattern; writes Patterns.lean data
import numpy as np, itertools as it
from planar2 import *
qk=quantum_keys()
def ex(M,sc):  # split float matrix*sc into integer a + b sqrt3
    M=np.asarray(M)*sc; a=np.zeros(M.shape,int); b=np.zeros(M.shape,int)
    for i,v in np.ndenumerate(M):
        for bb in range(-8,9):
            r=v-bb*s3
            if abs(r-round(r))<1e-9: a[i],b[i]=round(r),bb; break
        else: raise Exception(v)
    return a,b
def mul(p,q): return (p[0] @ q[0]+3*(p[1] @ q[1]), p[0] @ q[1]+p[1] @ q[0])
def neg(a,b): return (a<0 and (b<=0 or 3*b*b<a*a)) or (a>=0 and b<0 and 3*b*b>a*a)
S4=ex(starts,4); E4=ex(eff*4,4)
Rx={r:[ex(loc(k,l,r),4) for k in range(6) for l in range(6)] for r in(1,-1)}
Rf={r:[loc(k,l,r) for k in range(6) for l in range(6)] for r in(1,-1)}
pats=[];surv=[];big=-1
for fp,fm in it.product([1,-1],repeat=2):
  for iP,P in enumerate(sp):
    if P[1][0]+P[1][1]<0: continue        # name of j
    for iQ,Q in enumerate(sp):
      T=contact(fp,fm,P,Q); Ti=np.linalg.inv(T); isq=tuple(np.rint(T*2).astype(int).ravel()) in qk
      for rho in(1,-1):
        for eta in(1,-1):
          S=swap(eta); ops=[T,Ti,S @ T @ S,S @ Ti @ S]; best=(0,None)
          for ia,A in enumerate(ops):
            s=A @ starts
            for ib,B in enumerate(ops):
              eB=eff @ B
              for r in range(36):
                M=eB @ (Rf[rho][r] @ s); m=M.min()
                if m<best[0]-1e-9: best=(m,(ia,r,ib,*map(int,np.unravel_index(M.argmin(),M.shape))))
          if best[1] is None: surv.append((fp,fm,iP,iQ,rho,eta,isq)); continue
          ia,r,ib,e,st=best[1]
          v=mul(ex(ops[ia],2),(S4[0][:,[st]],S4[1][:,[st]])); v=mul(Rx[rho][r],v); v=mul(ex(ops[ib],2),v); v=mul((E4[0][[e]],E4[1][[e]]),v)
          assert neg(int(v[0][0,0]),int(v[1][0,0])); big=max(big,best[0])
          pats.append((fp,fm,P[0][0],P[0][1],P[1][0],P[1][1],Q[0][0],Q[0][1],Q[1][0],Q[1][1],rho,eta,ia,r//6,r%6,ib,e//6,e%6,st//6,st%6))
print("patterns (j named once)",len(pats)+len(surv),"with an exact negative chance",len(pats),"survive",len(surv),"all survivors quantum with rho=eta=1:",all(x[6] and x[4]==1 and x[5]==1 for x in surv))
print("weakest of the best violations: chance",big)
import json; json.dump(pats,open("witness.json","w"))
