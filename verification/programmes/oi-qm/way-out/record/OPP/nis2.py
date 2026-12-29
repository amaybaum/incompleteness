import numpy as np
g=np.random.default_rng(2);m=8;k=3;K=200000
def mul(a,b):
    r=np.zeros_like(a)
    for i in range(m): r^=np.where((b>>i)&1,a<<i,0)
    for i in range(2*m-2,m-1,-1): r^=np.where((r>>i)&1,0x11B<<(i-m),0)
    return r
def stream(x,A,B):
    out=[]
    for i in range(2**k):
        y=x.copy()
        for j in range(k-1,-1,-1):
            if (i>>j)&1: y=mul(A[j],y)^B[j]
        out+=[(y>>t)&1 for t in range(m)]
    return np.array(out)
x=g.integers(0,256,K);A=g.integers(0,256,(k,K));B=g.integers(0,256,(k,K))
S=stream(x,A,B);T=len(S)
print("Q1 wrap: tick T+1 equals tick 1 (held bit) in",(np.concatenate([S,S])[T]==S[0]).mean(),"of keys; T =",T)
t0=40;Sf=np.concatenate([S[:t0],S[t0-1:]])
print("Q2 clock steps back once at tick",t0,": held last digit right in",(Sf[t0]==S[t0-1]).mean(),"| control no fault, same guess:",round(float((S[t0]==S[t0-1]).mean()),3))
pb=max(abs(1-2*(S[i]^S[j]).mean()) for i in range(T) for j in range(i))
A2=A.copy();A2[0]^=1<<g.integers(0,m)   # one bit of a_1 flips, at block 4
S2=stream(x,A2,B);F=np.concatenate([S[:4*m],S2[4*m:]])
fb=max(abs(1-2*(F[i]^F[j]).mean()) for i in range(T) for j in range(i))
print("Q3 largest pair bias, no fault %.4f, one a_1 bit flipped at block 4: %.4f (noise level about %.4f)"%(pb,fb,3/np.sqrt(K)))
