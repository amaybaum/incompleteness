# independent count: graphs with at most g n/2 links, times 24^n turns, against the number of simple quantum states
from math import comb,log2
def lS(n): return n+sum(log2(2**j+1) for j in range(1,n+1))
for g in (3,6,12,10**9):
    for n in range(2,80):
        N=n*(n-1)//2; m=min(N,g*n//2)
        if log2(sum(comb(N,k) for k in range(m+1)))+n*log2(24)<lS(n): print(g,n); break
    else: print(g,'never up to 79')
for n in (2,4,10,24): print(n,round(lS(n)-log2(5*3**(n-2)),1), n*(n-1)/2)
