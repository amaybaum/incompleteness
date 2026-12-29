from rk import *
def mk(T):
    def f(a,d):
        S=a.sum(0); ok=S%d==0; opp=a[[c^1 for c in range(2*d)]]
        t={'1':a,'-1':-a,'P':opp,'-P':-opp}[T]
        b=np.where(ok,S//d-opp,t)
        return np.stack([np.roll(b[c],1 if c%2==0 else -1,axis=c//2) for c in range(2*d)])
    return f
def names(K,rs):
    o=[]
    for rr in rs:
        for c in range(K):
            for e in range(K):
                if (tuple(-x for x in rr),e,c)<(tuple(rr),c,e): continue
                o.append((rr,c,e))
    return o
def count(T,d,L,rs,mult=1):
    K=2*d; nm=names(K,rs); idx={x:i for i,x in enumerate(nm)}; q=len(nm); step=mk(T)
    F=[];G=[]
    for _ in range(q+K+25):
        a=mult*rng.integers(-6,7,(K,)+(L,)*d)
        if mult>1: pass
        F.append([y-x for x,y in zip(feats(a,d,rs),feats(step(a,d),d,rs))])
    M=np.array(F,dtype=np.int64); Q=M[:,:q]; lin=M[:,q:]
    # inversion: a_c(n)->a_{-c}(-n): (r,c,e)->(-r,c^1,e^1)
    def inv(x):
        r,c,e=x; y=(tuple(-z for z in r),c^1,e^1)
        if y not in idx: y=(tuple(-z for z in y[0]),y[2],y[1])
        return idx[y]
    odd=[(i,inv(x)) for i,x in enumerate(nm) if i<inv(x)]
    O=np.stack([Q[:,i]-Q[:,j] for i,j in odd],1)
    print('d',d,'L',L,'tie',T if mult==1 else 'none needed (control)','quadratic',q-rankmod(Q),'of them odd',O.shape[1]-rankmod(O),'linear',K-rankmod(lin),flush=True)
rs=[(0,0,0),(2,0,0),(-2,0,0)]+[tuple(x) for s in(1,-1) for x in((s,1,0),(s,-1,0),(s,0,1),(s,0,-1))]
count('1',3,5,rs,3)
for T in('1','-1','P','-P'): count(T,3,5,rs)
