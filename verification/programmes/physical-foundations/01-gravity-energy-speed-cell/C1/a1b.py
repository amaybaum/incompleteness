import numpy as np
# bound for law 1: E(Q_R) <= sum phi e = sum (C*phi) K <= Kmax * sum|C* phi|, phi=1 on |x|<=R,|y|<=2R
def win(u,R,s): # C1 piecewise quadratic, 1 on |u|<=R, 0 beyond R+s
    a=np.clip((np.abs(u)-R)/s,0,1); return np.where(a<.5,1-2*a*a,2*(1-a)**2)
for R in(10,20,40,80):
    best=None
    for q in(1,2,4,8):
        s=q*R;n=R+s+4; x=np.arange(-n,n+1);y=np.arange(-2*n-4,2*n+5)
        p=win(x,R,s)[:,None]*win(y/2,R,s)[None,:]
        P=np.pad(p,3); r=P[4:-2,3:-3]+P[2:-4,3:-3]-P[3:-3,5:-1]-P[3:-3,1:-5]
        v=np.abs(r).sum(); best=v if best is None else min(best,v)
    print("R",R,"E(box) <=",round(best,2),"* Kmax")
