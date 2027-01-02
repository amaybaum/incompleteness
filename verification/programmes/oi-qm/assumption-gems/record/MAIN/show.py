import sys,numpy as np
from itertools import product
from glob import glob
U=list(product((1,-1),repeat=3)); L=sorted(glob("MAIN/ref_*.npy"))
def S(v): v=v.reshape(-1,33); f0=np.array([a*x+a*p for a,x,p in U]); f1=np.array([a*x-a*p for a,x,p in U]); return sum(r[0]*(r[1:9]@f0+r[9:17]@f1) for r in v)
for f in L: print(f,S(np.load(f)))
f=max([f for f in L if "ref_3" in f] or L,key=lambda f:S(np.load(f))); v=np.load(f).reshape(-1,33); np.set_printoptions(precision=4,suppress=True,linewidth=200)
for r in v:
    print("w %.6f"%r[0],"q0",{k:round(float(z),5) for k,z in zip(U,r[1:9]) if z>1e-5},"q1",{k:round(float(z),5) for k,z in zip(U,r[9:17]) if z>1e-5}); print("   G",r[17:])
