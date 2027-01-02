from core import *
# q=2 slab medium: does damage/independent traffic in the slab next door change what happens in this slab?
rng=np.random.default_rng(0);N=64
y=np.arange(N);B=np.broadcast_to(((y%4)>=2).astype(int)[None,:,None],(N,N,N)).copy()
def seed(rows,A,D,n=6):
    for z in(A,D):
        for r in rows: z[29:29+n,r,29:29+n]=rng.integers(0,2,(n,n))
A,D=B.copy(),B.copy(); seed((32,33),A,D); A1,D1=A.copy(),D.copy(); A2,D2=A.copy(),D.copy()
A1[29:35,34:36,29:35]^=rng.integers(0,2,(6,2,6)); A2[29:35,36:38,29:35]^=rng.integers(0,2,(6,2,6))
def run(a,b): return Sim(2,a,b,0).to(28).b
r0,r1,r2=run(A,D),run(A1,D1),run(A2,D2)
print('damage in the touching slab changes cells of this slab:',int((r0[:,32:34]!=r1[:,32:34]).sum()),' damage two slabs away:',int((r0[:,32:34]!=r2[:,32:34]).sum()))
