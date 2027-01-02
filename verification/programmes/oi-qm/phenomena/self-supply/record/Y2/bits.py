"""Own program (Y2). Raw rule on the infinite lattice, no box: a slice is a dict cell -> big integer, bit i = value in case i.
Absent cell = 0 in all cases. Only cells next to a non-zero cell are computed; nothing is cut off. rule 'r' = rounded q=2, 'a' = additive q=2."""
import numpy as np, itertools
D=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
def add(a,b): return (a[0]+b[0],a[1]+b[1],a[2]+b[2])
def step(P,C,rule='r'):
    N=dict(P); S={}
    for c,v in C.items():
        for d in D:
            r=add(c,d); s=S.get(r)
            if s is None: S[r]=[v,0,0]
            else:
                k=s[0]&v; s[0]^=v; k2=s[1]&k; s[1]^=k; s[2]^=k2
    for r,(a,b,c) in S.items():
        f=a if rule=='a' else (b&~c)|(c&~b&~a)
        w=N.get(r,0)^f
        if w: N[r]=w
        else: N.pop(r,None)
    return C,N
def var(i,n):                      # the i-th free bit of n cases (n a power of two)
    b=((1<<(1<<i))-1)<<(1<<i); w=2<<i
    while w<n: b|=b<<w; w*=2
    return b
def arr(v,n): return np.unpackbits(np.frombuffer(v.to_bytes(n//8,'little'),np.uint8),bitorder='little')
def setup(cells,known,src,wait,rule='r'):
    """known: {(cell,slot):value} at tick -wait (slot 0 older, 1 newer), other slots free. Then src gets (p,c) = the two lowest case bits."""
    free=[(r,s) for r in cells for s in (0,1) if (r,s) not in known]; n=1<<(len(free)+2); full=(1<<n)-1; W=({},{})
    for (r,s),v in known.items():
        if v: W[s][r]=full
    for i,(r,s) in enumerate(free): W[s][r]=var(i+2,n)
    for t in range(wait): W=step(*W,rule)
    P,C=dict(W[0]),dict(W[1]); assert src not in P and src not in C
    before=(dict(P),dict(C)); P[src]=var(0,n); C[src]=var(1,n)
    return n,before,(P,C)
def views(W,part,n):
    """cases -> integer label of everything the part shows (both slots); part = predicate on cells"""
    k=np.zeros(n,np.uint64)
    for s in (0,1):
        for r in sorted(W[s]):
            if part(r): k=np.unique(k*np.uint64(2)+arr(W[s][r],n),return_inverse=True)[1].astype(np.uint64)
    return k
def tells(W,part,n,f):
    k=views(W,part,n); a=f(np.arange(n)); order=np.lexsort((a,k)); k,a=k[order],a[order]
    return not ((k[1:]==k[:-1])&(a[1:]!=a[:-1])).any()
pc=lambda i:i&3
p=lambda i:i&1
c=lambda i:(i>>1)&1
