import numpy as np,io,contextlib
with contextlib.redirect_stdout(io.StringIO()): from a import rank,amat
rng=np.random.default_rng(8)
for asym in(0,1):
    tot=eq=sub=0
    for d,L in((1,9),(2,4),(2,5)):
        for p in(2,3,5):
            M=amat(d,L).copy();N=len(M)
            if asym:M[0,1]+=1
            F=np.block([[np.zeros((N,N),int),np.eye(N,dtype=int)],[-np.eye(N,dtype=int),M]])%p;P=np.eye(2*N,dtype=int)
            for t in range(1,13):
                P=P @ F%p;z=rng.integers(0,4,N);C=np.tile(z==0,2);R=np.tile(z==1,2)
                a,b=rank(P[R][:,C],p) if R.any() and C.any() else 0,rank(P[C][:,R],p) if R.any() and C.any() else 0
                tot+=1;eq+=a==b;sub+=a>0
    print('Z1 asym',asym,'equal',eq,'of',tot,'nonzero',sub)
