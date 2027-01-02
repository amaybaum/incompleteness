# control of the range theorem: best isotropy with cubic-symmetric link weights inside |v|_inf<=D (projected fit), against tan^2(atan(1/D)/4)
import numpy as np, itertools
def orbits(D):
    s=set()
    for v in itertools.product(range(D+1),repeat=3):
        w=tuple(sorted(v,reverse=True))
        if any(w) and np.gcd.reduce(w)==1: s.add(w)
    return sorted(s)
def fam(o): return np.array(sorted({tuple(a*b for a,b in zip(p,g)) for p in itertools.permutations(o) for g in itertools.product((1,-1),repeat=3)}))
M=60
g=[(1,b/M,c/M) for b in range(M+1) for c in range(b+1)]+[(1,b/600,0) for b in range(600)]
n=np.array(g,float); n/=np.linalg.norm(n,axis=1)[:,None]
for D in (1,2,3,5):
    A=np.array([abs(n@fam(o).T).sum(1) for o in orbits(D)]).T; A/=A.mean(0)
    # Lawson iteration for the minimax fit A x = 1
    w=np.ones(len(n))/len(n); best=9
    for i in range(400):
        q=np.sqrt(w)[:,None]; x=np.linalg.lstsq(A*q,q[:,0],rcond=1e-10)[0]; y=A@x; r=abs(y-1)
        best=min(best,(y.max()-y.min())/(y.max()+y.min())); w=w*(r+1e-9); w/=w.sum()
    print(D,'best found %.5f floor %.5f'%(best,np.tan(np.arctan(1/D)/4)**2))
