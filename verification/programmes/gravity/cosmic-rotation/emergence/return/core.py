import numpy as np
from itertools import product
F=np.array([1,0,-2,0,2,0,-1],dtype=np.int16);T=1628
def clock(t): return (1,0,-1,0)[t%4]
def pulse(z,t,c):
    k=3*z-t+c-2
    return (2*(t%2)-1)*F[k%7]*((k>=0)&(k<=6))
def step(a,b):
    n=-a; n[...,1:-1]+=(b[...,:-2]+b[...,2:]+1)//3
    return b,n
# one round, left lag A right lag B : sample at site 72 around 660 and -72; core reset?
if __name__=="__main__":
    z=np.arange(-900,901)
    lags=[(a,b) for a in(310,514) for b in (310,514)]
    A=np.array([l[0] for l in lags])[:,None];B=np.array([l[1] for l in lags])[:,None]
    def st(t): return (clock(t)*(abs(z)==72)+pulse(z,t,0)+pulse(z,t,A)+pulse(-z,t,B)).astype(np.int16)
    a,b=st(-1),st(0); m=abs(z)<=90
    for t in range(1,2*T+1):
        a,b=step(a,b)
        if t in(660,): print(t,[[(int(z[i]),int(r[i])) for i in np.flatnonzero(r) if abs(z[i])<100] for r in b])
        if t in (900,1200,T,):
            print(t)
            for k in range(4):
                nz=np.flatnonzero(b[k]); print(lags[k],[(int(z[i]),int(b[k][i])) for i in nz], 'reset' if t==T and (b[k][m]==(clock(0)*(abs(z)==72)+pulse(z,0,0))[m]).all() and (a[k][m]==(clock(-1)*(abs(z)==72)+pulse(z,-1,0))[m]).all() else '')
