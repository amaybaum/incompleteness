"""Mark = only a copy of A's ANSWER a in B's half (nothing about her question s). Mean change g(X,P,Y,Q), X=x+a, P=p+a.
Compatible (joint chances with A's answers, all questions), silent (mean product of notes the same for all questions). For which r? Alternating projections (Dykstra)."""
import itertools
import numpy as np
Z=[(0,0),(0,1),(1,0),(1,1)]; sg=lambda b:1-2*b
def q(s,r): return {z:(r/2 if z[0]^z[1]^s else (0 if z[0] else 1-r)) for z in Z}
def sys_(r,k,all_=False):
    A=[];b=[]
    for s,t in itertools.product((0,1),repeat=2):
        row=[q(s,r)[u]*q(t,r)[v]*sg(u[k])*sg(v[k]) for u in Z for v in Z]; A.append(row); b.append(sum(row))
    N=[[q(s,r)[u]*q(t,r)[v]*sg(u[0]^u[1])*sg(v[0]^v[1]) for u in Z for v in Z] for s in(0,1) for t in(0,1)]
    for n in N[1:]: A.append(np.subtract(n,N[0]).tolist()); b.append(0)
    return np.array(A),np.array(b),np.array(N)
def solve(r,k,it=6000):
    A,b,N=sys_(r,k); P=np.linalg.pinv(A); x=np.ones(16); c=np.zeros(16)
    for _ in range(it):
        y=x-P @ (A @ x-b); z=np.clip(y+c,-1,1); c=y+c-z; x=z
    return np.abs(A @ x-b).max(),x,N @ x
r0=1-2**-.5
for r in (0.25,.28,r0,.3,.33,.36,.4,.45,.49):
    e=[solve(r,k) for k in(1,0)]
    print('r %.4f S %.4f largest miss: PP second %.1e, XX second %.1e'%(r,4*(1-r),e[0][0],e[1][0]))
for r in(r0,.36,.45):
    e,x,n=solve(r,1); print('r',round(r,4)); print(np.round(x.reshape(4,4),3)); print('near',np.round(n,4))
