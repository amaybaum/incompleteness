# CNOT-type contact; the couple may carry more joint numbers. Plan: start, C, turn (k,l), C back, two questions.
# chance = A + kappa*B, kappa = share of j left along j after the turn (k,l); quantum kappa=1.
import numpy as np
from planar2 import *
for nm,(fp,fm,P,Q) in {"C":(1,1,[[1,0],[0,1]],[[1,0],[0,1]])}.items():
    T=contact(fp,fm,P,Q); S=swap(1)
    for nB,TB in {"same roles":T,"roles exchanged":S @ T @ S}.items():
        for k in range(4):
            for l in range(6):
                R=loc(k,l,1); R0=R.copy(); R0[9,9]=0
                full=eff @ TB @ R @ T @ starts; A=eff @ TB @ R0 @ T @ starts; B=full-A
                hi=1.; lo=-1.
                pos=B>1e-9; neg=B<-1e-9
                lo=(-A[pos]/B[pos]).max() if pos.any() else -9   # A+kB>=0 -> k>=-A/B
                hi=(-A[neg]/B[neg]).min() if neg.any() else 9
                print(nB,k,l,"kappa in [%.4f, %.4f]"%(lo,hi))
