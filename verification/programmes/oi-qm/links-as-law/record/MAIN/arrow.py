# own check: Q = sum u x v under new = F(now) - before, symmetric state-dependent links, three components; control one-sided links
import numpy as np
def run(q,sym,seed,n=7,T=12):
    r=np.random.default_rng(seed); u,v=r.integers(0,q,(2,n,3))
    Q=lambda u,v: tuple(np.cross(u,v).sum(0)%q); q0=Q(u,v)
    for t in range(T):
        M=np.zeros((n,n),int)
        for i in range(n):
            j=(i+1)%n if v[(i+1)%n].sum()%q else (i+2)%n
            M[i,j]=1; M[i,(i-1)%n]=1
        if sym: M=M+M.T
        u,v=v,(M @ v-u)%q
        if Q(u,v)!=q0: return False
    return True
for q in (2,3,5,7): print(q,sum(run(q,True,s) for s in range(50)),sum(run(q,False,s) for s in range(50)))
