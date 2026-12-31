"""X3 on R5: recovery on request, raw rule, own engine. Preparation as in W3/check.py (device definition), wide box, all 256 words of 8 bits.
requests: list of (bit, pass k, extra delay): two helpers per request."""
import numpy as np, itertools, sys
from eng import *
P=lambda n,z:(z<0 and z+n>=0 and (z+n)%4==0) or (z>0 and z+2<=n and (n-z)%4==2) or (z==0 and n%2==0 and n>=2)
M=4   # extra margin on each side
def dev(X,req,h=28,T=200,LL=8,s=2,gate=True):
    c=T+6; Z=max(2*T+h+20,c+2*h+2*T); o=M; w=World(len(X),10+2*M,8+2*M,Z)
    for n in (0,1):
        if n==0: w.flip(0,o+1,o+1,c)
        for z in range(-3,4):
            if P(n,z): w.flip(n,o+1,o+3,c+z)
            if P(n,-z): w.flip(n,o+2,o+2,c+z)
        if gate:
            for x,y,z in (((5,3,0),(6,3,1),(6,3,-1)) if n==0 else ((6,3,0),(6,2,-1),(7,3,1))): w.flip(n,o+x,o+y,c+h+z)
        for j in range(X.shape[1]):
            for v,e in ((1,0),(0,s)):
                z=c+n-2*(1+j*LL+e)
                if z>=1: w.flip(n,o+3,o+3,z,X[:,j]==v)
        for (j,at) in req:                      # helper pair meets at the gate at tick at, at+2s
            for i in (0,1):
                z=c+h+at+2*s*i-n
                if z<Z-1: w.flip(n,o+4,o+4,z)
    out=[]; w.run(T,lambda t,W:out.append(bits(W(o+2,o+3,c),len(X)).copy()))
    return np.array(out)
std=lambda j,h=28,LL=8:(j,2*(1+j*LL+j)+h)       # W3's time for bit j on its first pass
def ticks(R,X): return [[t for t in range(len(R)) if (R[t]==X[:,j]).all()] for j in range(X.shape[1])]
if __name__=="__main__":
    X=np.array(list(itertools.product((0,1),repeat=8)),np.uint8)
    print("no request",ticks(dev(X,[]),X))
    for j in range(4): print("ask",j,ticks(dev(X,[std(j)]),X),flush=True)
