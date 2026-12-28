import numpy as np
rng=np.random.default_rng(1)
def run(C,q,w,L,r=1):
    f=(q*q)**w; n=L*f; m=int(1.15*n)+40
    p=rng.integers(0,q,(m,L)); y=rng.integers(0,q,(m,L))
    y2=((np.roll(y,1,1)+np.roll(y,-1,1)+r)//C-p)%q
    def feat(p,y):
        A=np.zeros((m,n),np.float32); code=np.zeros((m,L),int)
        for s in range(w): code=code*q*q+np.roll(p,-s,1)*q+np.roll(y,-s,1)
        A[np.arange(m)[:,None],np.arange(L)*f+code]=1
        return A
    A=feat(p,y); B=feat(y,y2)
    rk=lambda X:np.linalg.matrix_rank(X.astype(float))
    print(f"C={C} q={q} w={w} L={L}: constant-total rank {rk(A[1:]-A[0])}, conserved rank {rk(B-A)}",flush=True)
run(2,4,1,5); run(3,5,1,5); run(3,6,1,5); run(2,3,2,7); run(1,5,2,7)if 0 else None
run(2,4,2,7)
