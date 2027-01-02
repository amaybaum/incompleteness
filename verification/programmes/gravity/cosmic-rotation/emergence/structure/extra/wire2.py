import numpy as np
from wire import step,wire
rng=np.random.default_rng(3)
def s1(A,B): return (np.roll(A,1,-1)&np.roll(A,-1,-1))^B, A   # wire rule: AND xor previous
# mirror symmetry + bidirectional crossing in the quiet medium p=0
Z=96;p0=np.zeros(Z,int);z=np.arange(Z)
m=lambda t:wire(t,Z,p0)
print('medium equals its mirror image (even class):',all(((m(t)==np.roll(m(t)[::-1],1))|((z+t)%2==1)).all() for t in range(8)))
def flips(cells): # cells: list of (z,dir) signals at tick 0, one-way: flip z at t=0 and z-dir at t=-1
    A,B=m(0).copy(),m(-1).copy()
    for z0,d in cells:A[z0%Z]^=1;B[(z0-d)%Z]^=1
    return A,B
bad=0;tot=0
for za in range(0,96,4):
  for zb in range(0,96,4):
    A,B=flips([(za,1),(zb,-1)]) if za!=zb else (None,None)
    if A is None:continue
    tot+=1;ok=True
    for t in range(1,2*Z):
        A,B=s1(A,B);e=m(t).copy();e[(za+t)%Z]^=1;e[(zb-t)%Z]^=1
        if not (A==e).all():
            # allow cells of crossing
            ok=False
    if (A!=e).any():bad+=1
print('right and left signals, all relative placements: final state = both passed in',tot-bad,'of',tot)
# single flips in the medium with random stream: what happens to the other bits
Z=400;hist={}
for trial in range(400):
    p=rng.integers(0,2,Z);A,B=wire(1,Z,p).copy(),wire(0,Z,p).copy();c=int(rng.integers(150,250));A[c]^=1
    kind=(c-1)%4;T=120
    for t in range(1,T):A,B=s1(A,B)
    n=int(((A!=wire(T,Z,p))).sum());hist.setdefault('data' if kind<2 else 'pump',[]).append(n)
print('one flip on a data line / pump line: changed wire cells after 120 ticks, median and max',{k:(float(np.median(v)),max(v),len(v)) for k,v in hist.items()})
# environment errors, 3-D, q=2
for rho in(0,1e-4,1e-3,3e-3,1e-2):
    N,Z=24,192;res=[];melt=[]
    for tr in range(3):
        p=rng.integers(0,2,Z);A=np.zeros((N,N,Z),int);B=A.copy();A[12,12]=wire(1,Z,p);B[12,12]=wire(0,Z,p)
        EA=(rng.random(A.shape)<rho).astype(int);EB=(rng.random(A.shape)<rho).astype(int)
        EA[12,12]=EB[12,12]=0;A^=EA;B^=EB
        T=160
        for t in range(1,T):A,B=step(A,B,2),A
        w=wire(T,Z,p);n=(z:=np.arange(Z)-T)%4;d=n<2
        res.append((A[12,12]!=w)[d].mean());C=A.copy();C[12,12]=0;melt.append((C!=0).mean())
    print('error density',rho,'wrong data cells after 160 ticks',np.round(res,3),'changed cells outside',np.round(melt,4),flush=True)
