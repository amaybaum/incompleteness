"""second program for R3: wrong-cell law, open sides, numpy.  rho=0.001, T=100, box 14x14, window radius 3, returns counted from t=12."""
import numpy as np
from fin import bstep
rng=np.random.default_rng(11); r=1e-3; T=100; X=14; Z=2*T+20; q=Z//2; m=X//2; got=[]
for rep in range(4):
    B=48; w=(rng.random((2,B,X,X,Z))<r).astype(np.int8); w[:,:,:,:,q-4:q+5]=0
    o,n=w[0],w[1]; o2,n2=o.copy(),n.copy(); n[:,m,m,q]^=1; o=o.copy(); hit=np.zeros(B,bool)
    for t in range(2,T+1):
        o,n=n,bstep(o,n); o2,n2=n2,bstep(o2,n2)
        if t>=12: hit|=(n!=n2)[:,m-3:m+4,m-3:m+4,q-3:q+4].any((1,2,3))
    got.append(hit.mean())
print("rho 0.001, T=100: returned",np.mean(got),"of",4*48,"samples; first program 0.59 to 0.65")
