# equilibrium Monte Carlo: lagged laws of one site; memory; backflow
import numpy as np,sys
def R(m): return (m+1)//3
def run(q,d,L,steps,rng,lin=False,alpha=1):
    dt=np.int32
    a=rng.integers(0,q,(L,)*d).astype(dt); b=rng.integers(0,q,(L,)*d).astype(dt)
    h=[a,b]
    for t in range(steps):
        s=sum(np.roll(b,j,axis=i) for i in range(d) for j in(1,-1))
        n=((alpha*s if lin else R(s))-a)%q
        a,b=b,n; h.append(n)
    return h
if __name__=="__main__":
    rng=np.random.default_rng(1)
    for d,L in((1,1000000),(2,1000),(3,100)):
        for q in(2,3,4,5,7,8,16):
            K=8; tv=np.zeros((K,));M=np.zeros((K+1,q,q))
            for r in range(3 if q<16 else 6):
                h=run(q,d,L,2*K,rng)
                for k in range(1,K+1):
                    M[k]+=np.bincount((h[0]*q+h[2*k]).ravel(),minlength=q*q).reshape(q,q)
            out=[]
            for k in range(1,K+1):
                P=M[k]/M[k].sum(1,keepdims=True)
                out.append(max(.5*abs(P[i]-P[j]).sum() for i in range(q) for j in range(i)))
            print(d,q,' '.join('%.4f'%x for x in out),flush=True)
