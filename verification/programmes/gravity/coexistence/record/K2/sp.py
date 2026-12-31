# sparse evolution of the error field on the stripes; d_new = d_old xor (n>k or k>=n+3)
from collections import Counter
def step(p,c):
    n=Counter();k=Counter()
    for x,y,z in c:
        n[x,y,z+1]+=1;n[x,y,z-1]+=1
        for a,b in((1,0),(-1,0),(0,1),(0,-1)):k[x+a,y+b,z]+=1
    r=set(p)
    for q in set(n)|set(k):
        N,K=n[q],k[q]
        if N>K or K>=N+3: r^={q}
    return c,r
