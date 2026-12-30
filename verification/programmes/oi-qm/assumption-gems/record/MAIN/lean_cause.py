# own check of the critic's worlds: a shared cause that leans A's answers. World = list of (weight, Q0, Q1, G); Q[(a,x,p)], G[(x,p,y,q)] mean change of the second note
import sys
from itertools import product
from fractions import Fraction as F
R=(1,-1)
def test(W,tol=0):
    S=sum(w*sum(m*a*(x+(p if s==0 else -p)) for (a,x,p),m in Q[s].items()) for w,Q,G in W for s in (0,1))
    keep=0; sil=0; ref=None; sig=0; fsplit=0; one0=None
    for s,t in product((0,1),repeat=2):
        tab={(m,n):0 for m in R for n in R}; sep={}; got={}; one=[0,0,0]
        for w,Q,G in W:
            for (a,x,p),m in Q[s].items():
                if t==0:
                    for k,v in enumerate((a,x,p)): one[k]+=w*m*v
                for (b,y,q),n in Q[t].items():
                    M=w*m*n
                    if M==0: continue
                    sep[a,b,p*q]=sep.get((a,b,p*q),0)+M
                    g=G[x,p,y,q]
                    for f in R:
                        tab[x*y,p*q*f]+=M*(1+f*g)/2; got[a,b,p*q*f]=got.get((a,b,p*q*f),0)+M*(1+f*g)/2
        E=lambda d:sum(v*k[0]*k[1]*k[2] for k,v in d.items())
        keep=max(keep,abs(E(got)-E(sep))); fsplit=max([fsplit]+[abs(got.get(k,0)-sep.get(k,0)) for k in set(got)|set(sep)])
        ref=ref or tab; sil=max(sil,max(abs(tab[k]-ref[k]) for k in tab))
        if t==0: one0=one0 or one; sig=max(sig,max(abs(u-v) for u,v in zip(one,one0)))
    return S,"keep error",keep,"silence error",sil,"single means differ by",sig,"| strong keeping error",fsplit
def turn(W): return [(w/2,Q,G) for w,Q,G in W]+[(w/2,tuple({tuple(-z for z in k):v for k,v in q.items()} for q in Q),{tuple(-z for z in k):v for k,v in G.items()}) for w,Q,G in W]
q0={(1,1,-1):F(1,10),(-1,1,1):F(1,10),(-1,-1,-1):F(4,5)}; q1={(1,1,1):F(1,10),(-1,1,-1):F(1,10),(-1,-1,1):F(4,5)}
G={(x,p,y,q):F(1 if x==y==1 else 0 if x==y else -1) for x,p,y,q in product(R,repeat=4)}
if __name__=="__main__":
    print([str(z) for z in test(turn([(F(1),(q0,q1),G)]))])
    import numpy as np; np.set_printoptions(precision=5,suppress=True,linewidth=200)
    o=list(product(R,repeat=3)); L=np.load("CRIT/small.npy"); L[:,0]/=L[:,0].sum(); W=[]
    for r in L:
        W.append((r[0],({k:v/r[1:9].sum() for k,v in zip(o,r[1:9])},{k:v/r[9:17].sum() for k,v in zip(o,r[9:17])}),dict(zip(product(R,repeat=4),r[17:33]))))
        print("weight",r[0],"\n q0",{k:round(v,5) for k,v in W[-1][1][0].items() if v>1e-9},"\n q1",{k:round(v,5) for k,v in W[-1][1][1].items() if v>1e-9},"\n G",r[17:33])
    print([float(z) if not isinstance(z,str) else z for z in test(turn(W))])
