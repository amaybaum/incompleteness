import sys, collections, random, numpy as np
from explore import *
import explore
def go(seed,N,mode):
    explore.rng=random.Random(seed); rng=explore.rng; H=collections.Counter(); keep=[]
    for n in range(N):
        if mode=='gates':
            w=[rng.choice(gates) for _ in range(rng.choice((2,3,4,5,6,8)))]+[rng.choice(gates[12:])]; mk=lambda i,j: perm(w,i,j)
        else:
            w=list(range(16))
            if mode=='swaps':                       # linear probe contact followed by few exchanges of contents
                for _ in range(rng.choice((1,2,3))): a,b=rng.sample(range(16),2); w[a],w[b]=w[b],w[a]
                w=[w[(s^((s&1)<<2))^((s>>3&1)<<1)] for s in range(16)]
            else: rng.shuffle(w)
            def mk(i,j):
                k=bit(S,2*i)|bit(S,2*i+1)<<1|bit(S,2*j)<<2|bit(S,2*j+1)<<3; o=np.array(w)[k]
                r=S&~(3<<2*i)&~(3<<2*j); return r|(o&1)<<2*i|(o>>1&1)<<2*i+1|(o>>2&1)<<2*j|(o>>3&1)<<2*j+1
        for t in (0,1):
            gens=[mk(i,j) for i in range(3) for j in range(3) if i!=j]+([turn(i) for i in range(3)] if t else [])
            r=test(gens,800); H[r[0],'window' if 1.5<r[1]+r[2]<=1.7072 else '']+=1
            if r[0]=='ok' and 1.5<r[1]+r[2]: keep.append((t,w,r))
    return H,keep
if __name__=="__main__":
    for m,N in (('gates',4000),('swaps',2000),('random',2000)):
        H,k=go(int(sys.argv[1]),N,m); print(m,dict(H),k[:3],flush=True)
