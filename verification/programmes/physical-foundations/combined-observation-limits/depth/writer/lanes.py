"""Check direct current-slot copies, no XOR decoder, for 2*n ticks.
All orientation strings for rings of 3 to 9 sites with one known slot per
auxiliary. Print max of the smaller replication counts at possibly different
times and one best witness or None. Zero means no such pair of times.
"""
from itertools import product
for n in range(3,10):
    m=None; best=(0,None)
    for z in product(range(2),repeat=n-1):
        p=[2]+[(4<<i) if o==0 else 0 for i,o in enumerate(z)]
        q=[1]+[(4<<i) if o==1 else 0 for i,o in enumerate(z)]
        T={}
        for t in range(1,2*n+1):
            p,q=q,[p[i]^q[(i+1)%n]^q[i-1] for i in range(n)]
            for x in (1,2):
                hits=[i for i,v in enumerate(q) if i and v==x]
                if hits and (x not in T or len(hits)>len(T[x][1])):T[x]=(t,hits)
        if len(T)==2 and min(len(a[1]) for a in T.values())>best[0]:
            best=(min(len(a[1]) for a in T.values()),(z,T))
    print(n,best)
