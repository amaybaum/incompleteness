from extended import *

def erase(R,t,w):
    S={t-1: R[t-1], t:dict(R[t])}
    S[t].pop(w,None)
    for i in range(t+1,t+331):
        r=step(S[i-2],S[i-1])
        if not valid(r): break
        S[i]=r
    return S

def tail(R,T):
    return [read(R,T,u,k) for u,k in [(-4,626),(26,716),(-4,848)]]

def lags(R,T):
    def residual(t):
        return {w:z for w,z in R[t].items() if -287<=w<=-13}
    Y=[residual(t) for t in (2000,2001)]
    cs=[c for c in range(2000,2901,2) if all(all(Y[t-2000].get(w)==z for w,z in pulse(t-T,c).items()) for t in (2000,2001))]
    assert all(add(dev(t),mirror(t,4,2),*(pulse(t-T,c) for c in cs))==R[t] for t in (2000,2001))
    return cs

for T in range(4):
    A,B=[run(T,m,4,2,end=2200) for m in (0,1)]
    print('T',T,'lags',lags(A,T),lags(B,T))
    for start in [(-12,40),(0,40),(30,35)]:
        t=next(t for t in A if near(A[t],*start)!=near(B[t],*start))
        print(start,'first',t-T-900,near(A[t],*start),near(B[t],*start))
    for m,R in enumerate([A,B]):
        U=run(T,m,1,2,end=1850)
        print('m',m,'tail',tail(R,T),'no rear',tail(U,T))
        for u,k in [(-4,626),(26,716)]:
            t=T+900+k
            V=erase(R,t,-300-u)
            print('erase',u,k,'before',near(R[t]),'end',max(V)-T-900,'tail',tail(V,T))
