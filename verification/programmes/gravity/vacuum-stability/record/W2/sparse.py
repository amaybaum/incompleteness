"""independent sparse simulator of the deviation rule on the striped background: sets of cells (x,y,z)"""
from collections import Counter
def step(p,c):
    n=Counter();k=Counter()
    for x,y,z in c:
        n[x,y,z-1]+=1;n[x,y,z+1]+=1
        for q in((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z)): k[q]+=1
    r={q for q in set(n)|set(k) if n[q]>k[q] or k[q]>=n[q]+3}
    return c,p^r
def run(p,c,T,errs={}):      # errs: tick -> cells flipped in the newest slice (slice index of c is 0)
    p,c=set(p),set(c)
    c^=set(errs.get(0,()))
    for t in range(1,T+1):
        p,c=step(p,c); c=c^set(errs.get(t,()))
    return p,c
def movers(p,c,T,sg=1):      # content on rays, valid if only movers remain
    return sorted((x,y,z-sg*T) for x,y,z in c if (x,y,z-sg) in p)
