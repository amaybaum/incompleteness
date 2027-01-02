# two partial copies, half-known supply, law 354 on ring 6, by size of the two memories; and T4 world: partner cell
import numpy as np, itertools, math
G=np.zeros((4,4),int)
for (a,b),v in {(0,1):1,(0,3):3,(1,1):2,(1,2):1,(2,3):1,(3,3):2}.items(): G[a,b]=G[b,a]=v
Z=np.add.outer(np.arange(4),np.arange(4))%4
def H(k):
    _,n=np.unique(k,return_counts=True);f=n/n.sum();return -(f*np.log2(f)).sum()
def go(T,n,known,tm,name):
    q=4;f=1+n;N=q**(n+1);i=np.arange(N);d=[(i//q**k)%q for k in range(n+1)]
    P=np.zeros((N,n),int);C=P.copy();P[:,0]=d[0];C[:,0]=d[1]
    for j in range(1,n):
        if known=='c':P[:,j]=d[j+1]
        else:C[:,j]=d[j+1]
    p0,c0=P[:,0].copy(),C[:,0].copy();best={}
    for t in range(1,tm+1):
        P,C=C,(T[np.roll(C,1,1),np.roll(C,-1,1)]-P)%q
        I={}
        for r in range(1,2**n):
            if bin(r).count('1')>n-1: continue
            key=np.zeros(N,np.int64)
            for j in range(n):
                if r>>j&1: key=(key*q+P[:,j])*q+C[:,j]
            h=H(key);I[r]=((2+h-H(key*q+c0))/2,(2+h-H(key*q+p0))/2)
        for r in I:
            for s in I:
                if not r&s:
                    e=I[r][0]+I[s][1];k=(bin(r).count('1'),bin(s).count('1'))
                    if e>best.get(k,0)+1e-9:best[k]=e
    print(name,'known',known,{k:round(v,3) for k,v in sorted(best.items())})
go(Z,5,'c',5,'linear ring5')
for kn in 'cp': go(G,5,kn,5,'354 ring5'); go(G,6,kn,5,'354 ring6')
# T4 world on a random start with all K values 0: q=2, L=8 : check partner cells equal for ever
