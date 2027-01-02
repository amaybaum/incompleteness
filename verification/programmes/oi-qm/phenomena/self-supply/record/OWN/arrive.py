"""Own check: bits that arrive by themselves on stripes are copied again and again at ONE gate. Raw rounded rule, q=2, 3-D.
One half-world; every word of n bits, period P; the only things prepared are the sources and two helper signals per use. Decoder: comparison over all words."""
import numpy as np
from itertools import product
K=6;o=2
def run(w,P,helpers=2,m0=4):
    n=len(w); T=m0+P*(n-1)+4*n+24; H=T+m0+P*n+4; x,y,z=np.indices((K,K,2*H)); X,Y=x-o,y-o; bg=lambda t:((t//2+X+Y)%2).astype(np.int8)
    M=[np.zeros((K,K,2*H),np.int8) for _ in range(2)]
    for j in range(n):
        m=m0+P*j
        for s in(0,1):
            if w[j]: M[s][o+1,o,H+s-m]=1
            if helpers>0: M[s][o,o+1,H+m-s]=1
            if helpers>1: M[s][o,o-1,H+m-s]=1
    A,B=bg(0)^M[0],bg(1)^M[1]
    for t in range(2,T+1):
        s=np.zeros_like(B)
        for a in range(3): s+=np.roll(B,1,a)+np.roll(B,-1,a)
        A,B=B,(((s+1)//3-A)%2).astype(np.int8)
    a,b=A^bg(T-1),B^bg(T); part=lambda c:a[c][H:].tobytes()+b[c][H:].tobytes()       # only the part of the column above the gate
    return part((o,o+1)),part((o,o-1)),int(a[:,:,H-3:H+4].sum()+b[:,:,H-3:H+4].sum())
if __name__=='__main__':
    for P,n in((4,8),(6,8),(3,8),(10,6)):
        r=[run(w,P) for w in product((0,1),repeat=n)]
        print('period',P,', all',2**n,'words of',n,'uses: different contents of clone column 1:',len({u[0] for u in r}),', column 2:',len({u[1] for u in r}),', wrong cells left at the gate:',max(u[2] for u in r))
    for h in(0,1):
        r=[run(w,4,h) for w in product((0,1),repeat=6)]; print('control,',h,'helper(s): different contents',len({u[0] for u in r}),len({u[1] for u in r}),'of 64')
    r=[run(w,2) for w in product((0,1),repeat=8)]; print('control, period 2:',len({u[0] for u in r}),len({u[1] for u in r}),'of 256; left at the gate',max(u[2] for u in r))
