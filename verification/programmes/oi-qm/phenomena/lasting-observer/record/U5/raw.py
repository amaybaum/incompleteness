"""U5: raw rounded rule on a 3-D torus (integer rule, no use of the wrong-cell law), q=2. slices o (older), n (newer)."""
import numpy as np
def bg(t,sh):
    x,y,z=np.indices(sh); return (t//2+x+y)%2
def step(o,n):
    m=sum(np.roll(n,d,a) for a in(0,1,2) for d in(1,-1)); return ((m+1)//3-o)%2
def run(old,new,T,sh):
    o=bg(0,sh); n=bg(1,sh)
    for p in old:o[p]^=1
    for p in new:n[p]^=1
    yield 0,o^bg(0,sh); yield 1,n^bg(1,sh)
    for t in range(2,T+1):
        o,n=n,step(o,n); yield t,n^bg(t,sh)
