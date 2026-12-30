# independent Monte Carlo of the cube statement by the plain rule on Z^3 boxes
import numpy as np
from itertools import product
rng=np.random.default_rng(9); L=8  # cube at 3..4, cone radius 3 fits
def run(e0,lin,n):
    a=rng.integers(0,2,(n,L+2,L+2,L+2),dtype=np.int8);b=rng.integers(0,2,(n,L+2,L+2,L+2),dtype=np.int8)
    for x,y,z in product((4,5),repeat=3):
        if (x+y+z)%2==0: a[:,x,y,z]=e0[(x-4,y-4,z-4)]
        else: b[:,x,y,z]=0
    out=[]
    for t in range(3):
        s=sum(np.roll(b,j,axis=i) for i in(1,2,3) for j in(1,-1)); m=(s%2) if lin else ((s+1)//3)%2
        a,b=b,(m-a)%2
        code=0
        for x,y,z in product((4,5),repeat=3): code=code*2+(b if (x+y+z+t)%2==0 else a)[:,x,y,z].astype(int)
        out.append(np.bincount(code,minlength=256))
    return out
EV=[c for c in product((0,1),repeat=3) if sum(c)%2==0]
def tvs(lin,n=100000,rep=2):
    A={c:v for c,v in zip(EV,(1,0,0,0))};B={c:1-v for c,v in A.items()}
    x=[sum(r) for r in zip(*[run(A,lin,n) for _ in range(rep)])];y=[sum(r) for r in zip(*[run(B,lin,n) for _ in range(rep)])]
    return [round(float(abs(p-q).sum()/2/n/rep),4) for p,q in zip(x,y)]
if __name__=="__main__":
    print('rounded',tvs(False),'linear',tvs(True))
