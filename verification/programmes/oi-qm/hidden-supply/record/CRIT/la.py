import sys; sys.argv=['x','none']
import numpy as np
src=open('as.py').read().split("if __name__")[0]; exec(src)
for N in (8,10,12):
    ok=[]
    for rep in range(6):
        S=1<<N; M=lin(N); T=np.arange(S); s=T.copy(); p=s&1; W=[]; 
        for t in range(N+1): s=M[s]; W.append(s&1)
        # find coefficients: solve p = sum c_t W_t over GF(2) from the N unit starts
        U=[1<<i for i in range(N)]; A=np.array([[w[u] for w in W]+[p[u]] for u in U])%2; piv=[];r=0
        for c in range(N+1):
            k=[i for i in range(r,N) if A[i,c]]
            if not k: continue
            A[[r,k[0]]]=A[[k[0],r]]
            for i in range(N):
                if i!=r and A[i,c]: A[i]^=A[r]
            piv.append(c); r+=1
        c=np.zeros(N+1,int)
        for i,j in enumerate(piv): c[j]=A[i,-1]
        acc=np.zeros(S,int)
        for t in range(N+1): acc^=c[t]*W[t]
        ok.append(float((acc==p).mean()))
    print('linear N',N,'1 bit running sum, all starts, share right',ok)
