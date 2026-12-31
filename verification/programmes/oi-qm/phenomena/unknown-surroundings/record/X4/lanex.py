import itertools
from collections import Counter
def first(T,d0,d1):
    """tick of the first arrival (<=T) at cell 1 above a held quiet border, or None"""
    L=len(d0)-1; a=list(d0); b=list(d1)
    if a[1]: return 0
    if b[1]: return 1
    for t in range(2,T+1):
        n=[0]+[a[z]^(b[z-1]|(b[z+1] if z<L else 0)) for z in range(1,L+1)]
        a,b=b,n
        if b[1]: return t
def table(T):
    """grow silent starts tick by tick; the pair (d0[z],d1[z+1]) is first felt at tick z+1.  Returns for each tick the counts of silent pairs per inner start."""
    S=[((0,),(0,0))]; res={}                       # d0[0..z-1], d1[0..z]
    for z in range(1,T):
        N=[];c=Counter()
        for d0,d1 in S:
            ok=[]
            for p in itertools.product((0,1),repeat=2):
                if z==1 and p[0]: continue
                e0=d0+(p[0],);e1=d1+(p[1],)
                if first(z+1,e0+(0,),e1)is None: N.append((e0,e1)); ok.append(p)
            c[tuple(ok)]+=1
        S=N; res[z+1]=dict(c)
    return res
if __name__=='__main__':
    for t,c in table(14).items(): print(t,c)
