import numpy as np, itertools
from scipy.spatial import ConvexHull
def full(h): h=np.asarray(h,float); return np.concatenate([h,-h],-1)       # antiperiodic half -> full clock
def hull(m):                                             # facets of shift-averaged local tables, m=K/2
    S=np.array(list(itertools.product((1,-1),repeat=m)),float);V=set()
    F=full(S)
    for d in range(m):pass
    C=np.stack([(S[:,None,:]*F[None][:,:,d:d+m]).sum(-1)/m for d in range(m)],-1).reshape(-1,m)
    C=np.unique(np.round(C,12),axis=0);return ConvexHull(C).equations
def tab(sa,ra,sb,rb):                                    # sign*rate vectors, full clock; E(d)
    K=sa.shape[-1];n=[];c=[]
    for d in range(K//2):
        n.append((sa*np.roll(sb,-d,-1)).sum(-1));c.append((ra*np.roll(rb,-d,-1)).sum(-1))
    return np.stack(n,-1),np.stack(c,-1)
def qnorm(E):                                            # Tsirelson for shift-invariant tables: sum of |Fourier| <= 1
    return np.abs(np.fft.fft(full(E),axis=-1)).sum(-1)/(2*E.shape[-1])
def classify(E,H,tol=1e-7):
    loc=np.concatenate([(e@H[:,:-1].T+H[:,-1]).max(-1) for e in np.array_split(E,max(1,len(E)//20000))])<tol
    q=qnorm(E)<1+tol;assert not (loc&~q).any();return loc,q&~loc,~q
def chsh(E):
    f=full(E);K=f.shape[-1];b=0
    for x in range(K):
        for y in range(K):
            for z in range(K):b=np.maximum(b,f[...,x]+f[...,y]+f[...,z]-f[...,(x+y-z)%K])   # a-b, a-d, c-d.. : (a,b)+(a,d)+(c,b)-(c,d)
    return b
if __name__=='__main__':
    for K in(6,8,10,12):
        m=K//2;H=hull(m);R=np.array(list(itertools.product((1,0,-1),repeat=m)));R=R[np.abs(R).sum(1)>0]
        c=np.zeros(4,int);T=np.zeros(4,int)
        for r in R:
            n,ct=tab(full(r)[None],np.abs(full(r))[None],full(R),np.abs(full(R)))
            ok=(ct>0).all(-1);E=n[ok]/ct[ok]
            if len(E):
                l,q,s=classify(E,H);c+=[l.sum(),q.sum(),s.sum(),(~ok).sum()]
            else:c[3]+=(~ok).sum()
        print('deterministic rules K',K,'classical,quantum-only,stronger,undefined',c,np.round(c[:3]/c[:3].sum(),3))
    for K in(6,8,10,12):
        m=K//2;H=hull(m);D=[min(i,K-i) for i in range(K)];lv=[d for d in range(m//2+1) if 4*d<K]
        sg=np.array([1 if 4*d<K else (0 if 4*d==K else -1) for d in D],float)
        G=[(1,)+r for r in itertools.product((1,.75,.5,.25,0),repeat=len(lv)-1) if all(x>=y for x,y in zip((1,)+r,r))]
        rate=np.array([[ (g[min(d,m-d)] if 4*d!=K else 0) for d in D] for g in G])
        out={}
        for mode in('any pair of rules','same rule both sides','one side always clicks'):
            c=np.zeros(4,int);qs=[]
            for i,ra in enumerate(rate):
                if mode[0]=='o' and G[i]!=(1,)*len(lv):continue
                J=[i] if mode[0]=='s' else range(len(G))
                rb=rate[list(J)];n,ct=tab((sg*ra)[None],ra[None],sg*rb,rb);ok=(ct>0).all(-1);c[3]+=(~ok).sum()
                if ok.any():
                    E=n[ok]/ct[ok];l,q,s=classify(E,H);c+=[l.sum(),q.sum(),s.sum(),0];qs+=[(G[i],G[np.array(list(J))[ok][t]]) for t in np.where(q)[0]]
            print('sided rules K',K,mode,c,qs[:6])
