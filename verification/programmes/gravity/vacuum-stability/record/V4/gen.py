import sys,random
from rodsat import *
def dump(r,K,M,Lz,T,fh):
    print(K,M,Lz,T,file=fh); print(*[r.get((t,x,y,z),0) if (t+x+y+z)%2 else 0 for t in range(T) for x in range(K) for y in range(M) for z in range(Lz)],file=fh,flush=True)
if __name__=='__main__':
    K,M,wx,wy,Lz,T,n=map(int,sys.argv[1:8]); import time; t0=time.time(); random.seed(n)
    strict=int(sys.argv[8]) if len(sys.argv)>8 else 0
    k=0
    while k<n and time.time()-t0<25:
        h=[(random.randrange(T),random.randrange(K),random.randrange(M),random.randrange(Lz),random.randrange(2)) for _ in range(random.randrange(0,7))]
        def ex(v,key): return [[v(key(*a[:4])) if a[4] else -v(key(*a[:4]))] for a in h if sum(a[:4])%2==1]
        r=solve(K,M,Lz,T,(wx,wy),extra=ex,tl=5,strict=strict)
        if not isinstance(r,str): dump(r,K,M,Lz,T,sys.stdout); k+=1
