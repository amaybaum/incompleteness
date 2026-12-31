# which single extra turn breaks T_2 (d=5)?
import sys; sys.argv=['x']
import numpy as np
src=open(__file__.replace('chk2.py','chk.py')).read().split("def ratunit")[0]; exec(src)
def lowest(m,extra,trials=160,seed=0):
    d,N,G,J=world(m); rng=np.random.default_rng(seed)
    def rot(i,j,th):
        R=np.eye(N); c,s=np.cos(th),np.sin(th); R[i,i]=c;R[j,j]=c;R[i,j]=-s;R[j,i]=s; return R
    turns=[rot(*e) for e in extra]
    gens=[np.kron(R,np.eye(N)) for R in turns]+[np.kron(np.eye(N),R) for R in turns]+[G.astype(float)]
    def mins(vec):
        M=vec.reshape(N,N); A=M[1:,0];B=M[0,1:];T=M[1:,1:]; mn=9
        for _ in range(5):
            q=rng.normal(size=d); q/=np.linalg.norm(q)
            for _ in range(10):
                p=-(A+T@q); p/=max(np.linalg.norm(p),1e-12); q=-(B+T.T@p); q/=max(np.linalg.norm(q),1e-12)
            mn=min(mn,(1+A@p+B@q+p@T@q)/4)
        return mn
    best=1
    for t in range(trials):
        a=rng.normal(size=d);a/=np.linalg.norm(a);b=rng.normal(size=d);b/=np.linalg.norm(b)
        v=np.kron(np.r_[1,a],np.r_[1,b])
        for _ in range(10): v=gens[rng.integers(len(gens))]@v; best=min(best,mins(v))
        if best<-1e-3: break
    return best
h=np.pi/2
print("d=5, turn in x-plane kept by J (allowed):",round(lowest(2,[(2,3,.7)]),6))
print("d=5, one quarter turn mixing z and x1:   ",round(lowest(2,[(1,2,h)]),4))
print("d=5, one turn mixing x1,x3 (not with J): ",round(lowest(2,[(2,4,h)]),4))
print("d=3, all turns (control):                ",round(lowest(1,[(1,2,.7),(2,3,.9)]),6))
