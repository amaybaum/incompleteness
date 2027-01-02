from observer import *
import sys,itertools
def batch(n,P,T,Q=GQ):
    W=np.array(list(itertools.product((0,1),repeat=n))); H=(n*P+600)//3+60; z=np.arange(-2*H,80,)
    def f(t):
        v=np.zeros((len(W),len(z)),np.int16)+dev(z,t).astype(np.int16)
        for k in range(n):
            v+=(pulse(z,t-T,k*P)+pulse(z,t-T,k*P+Q)).astype(np.int16)
            for o in (0,1): v[W[:,k]==o]+=pulse(z,t-T,k*P+(GO if o else GE)).astype(np.int16)
        return v
    t=-40;a,b=f(t-1),f(t); i=int(np.flatnonzero(z==-4)[0]); got=np.zeros_like(W)
    rd={T+k*P+c:k for k in range(n) for c in (430,431)}
    while t<n*P+760:
        a,b=step(a,b);t+=1
        if t in rd: got[:,rd[t]]|=(b[:,i]!=0)
    m=z>-60
    idle=(a[:,m]==dev(z,t-1)[m]).all(1)&(b[:,m]==dev(z,t)[m]).all(1)
    return int(((got==W).all(1)&idle).sum()),len(W)
if __name__=="__main__":
    for n in (4,5,6):
        for P in (901,907,908,1208,2408): print(n,P,[batch(n,P,T) for T in range(4)],flush=True)
