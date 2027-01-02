# exact integer contraction for d=3, q=6: sum over (12 shared + 6 private sites) of h-character, for each a
# c(W) table times 3: [3,1,-1,-3,-1,1]. work with exact Eisenstein-free integers: count of W mod q via vectors -> use CRT-free python ints through numpy object? use int64 with per-character trick:
# characters j=1,3,5 of Z6 ; use ring Z[t]/(t^q-1) as length-q int vectors (np.int64 overflow: 6^18~1e14 OK)
import numpy as np, sys
from math import comb
R=lambda m:(m+1)//3
def count3(q,a):
    n=2*q-1; TM=4*(q-1)+1
    def mul(A,B): # cyclic conv over last axis with broadcasting
        out=np.zeros(np.broadcast_shapes(A.shape,B.shape),dtype=np.int64)
        for i in range(q): out+=A[...,i:i+1]*np.roll(B,i,axis=-1)
        return out
    G=np.zeros((TM+q,q),dtype=np.int64)
    for T in range(TM):
        for p in range(q): G[T,R(a+T+p)%q]+=1
    KM=3*q-2
    K=np.zeros((KM,KM,q),dtype=np.int64)
    I=np.arange(KM)
    for f in range(q):
        ok=(I+f<TM); 
        g=np.where(ok[:,None],G[np.minimum(I+f,TM+q-1)],0)
        K+=mul(g[:,None,:],g[None,:,:])
    box=lambda s:range(max(0,s-q+1),min(s,q-1)+1)
    tot=np.zeros(q,dtype=object)
    # distribution of e1+e2 for pair sums
    D={}
    for s1 in range(n):
        for s2 in range(s1,n):
            v=np.zeros(2*q-1,dtype=np.int64)
            for e in box(s1):
                for f in box(s2): v[e+f]+=1
            D[s1,s2]=v
    GG={S:mul(G[:S+1][:TM+q],G[S::-1][:]) if S<TM+q else None for S in range(TM+q)}
    def gg(S,m): return mul(G[m],G[S-m]) if 0<=S-m<TM and m<TM else np.zeros(q,dtype=np.int64)
    KX={}
    keys=list(D)
    for x in keys:
        for y in keys:
            if y<x: continue
            S=sum(x)+sum(y); d=np.convolve(D[x],D[y]); kx=np.zeros(q,dtype=np.int64)
            for m in np.flatnonzero(d): kx+=d[m]*gg(S,int(m))
            (s1,s2),(s3,s4)=x,y
            e=np.arange(q)
            M=mul(K[s1:s1+q,s4:s4+q],K[s3:s3+q,s2:s2+q]).sum((0,1))
            w=(1 if s1==s2 else 2)*(1 if s3==s4 else 2)*(1 if x==y else 2)
            # python ints: product up to 6^18
            for i in range(q):
                if kx[i]:
                    for j in range(q): tot[(i+j)%q]+=w*int(kx[i])*int(M[j])
    return [int(x) for x in tot]
if __name__=="__main__":
    q=6; T=[0]*6
    for a in range(q):
        c=count3(q,a); assert sum(c)==q**18,(sum(c),q**18)
        A=sum(x*y for x,y in zip(c,[3,1,-1,-3,-1,1])); print(a,c,A,A/3/q**18)
        T=[u+v for u,v in zip(T,c)]
    A=sum(x*y for x,y in zip(T,[3,1,-1,-3,-1,1]));print('Q exact numerator',A,'/ 3*6^19 =',A/3/q**19)
