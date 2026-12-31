"""exactly one unknown wrong cell, equally likely at every place ahead (5x5 columns, heights 1..T/2+2, both slices, own half-world); window 1 or 9 columns, ticks 2..T; exact law"""
import numpy as np
from collections import Counter
from math import log2
from lab import step
for T in (8,16,32,48):
    P=[(s,x,y,z) for s in (0,1) for x in range(5) for y in range(5) for z in range(1,T+2) if (x+y+z+s)%2==0 and (s,x,y,z)!=(1,2,2,1)]; n=len(P); c=T+3
    S=[np.zeros((2*n,5,5,2*T+8),np.uint8) for _ in (0,1)]
    for i,(s,x,y,z) in enumerate(P): S[s][[i,i+n],x,y,c+z]^=1
    S[0][n:,2,2,c]^=1; S[1][n:,2,2,c+1]^=1
    a,b=S; H=[]
    for t in range(2,T+1): a,b=step(a,b); H.append(b[:,1:4,1:4,c-1:c+1].copy())
    H=np.array(H); r=[]
    for f in (lambda i:H[:,i,1,1].tobytes(),lambda i:H[:,i].tobytes()):
        k=[f(i) for i in range(2*n)]; C=[Counter(k[:n]),Counter(k[n:])]
        r+=[np.mean([k[i]!=k[i+n] for i in range(n)]),sum(m/(2*n)*log2(2*m/(m+C[1-w][q])) for w in (0,1) for q,m in C[w].items())]
    print("T %d places %d: one column known %.4f unknown %.4f ratio %.2f | nine columns known %.4f unknown %.4f ratio %.2f"%(T,n,*r[:2],r[1]/r[0],*r[2:],r[3]/r[2]),flush=True)
