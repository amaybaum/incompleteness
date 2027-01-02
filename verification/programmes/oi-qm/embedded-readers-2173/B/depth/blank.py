"""A short preparation from the outside of the contact cone."""
from tests import N, K, L, expected, stationary, val, dirs, nbr, np, step, guard, word

degrees=(0,1,-1,2,-2,3,-3,4)
rings=[[K]]
for i in range(3):
    rings.append(sorted({nbr(p,d) for p in rings[-1] for d in dirs}
                        -set().union(*map(set,rings))))


def one(j):
    return [(rings[j][0],0)]+[(p,d) for d in degrees[1:] for p in rings[j]]


def obstruction(h,t):
    for k,d in enumerate(dirs):
        n=nbr(K,d)
        raw=1+sum(val(h[t-2],nbr(n,r)) for r in dirs)-3*val(h[t-3],n)
        width=min(max((raw+x)%8)+1 for x in range(8))
        print(t,k,'mod8',word(raw%8),'width',int(width))


def plans(h,t):
    a,b=one(3),one(2)
    middle={K:val(h[t-2],K)}
    for p in rings[2]:
        before=1+sum(val(h[t-3],nbr(p,r)) for r in dirs)
        old=val(h[t-4],p)
        rows=[]
        for q,d in a:
            dx=((val(h[t-3],q)+d)%8-val(h[t-3],q)
                if q in [nbr(p,r) for r in dirs] else 0)
            rows.append((before+dx)//3-old)
        extra=np.array([d*(q==p) for q,d in b])[:,None]
        middle[p]=(np.stack(rows)[:,None,:]+extra[None,:,:])%8
    prev={}
    for p in rings[1]:
        inp=sum(middle[nbr(p,r)] for r in dirs)
        prev[p]=((1+inp)//3-val(h[t-3],p))%8
    same=(prev[N]==prev[N][...,:1]).all(axis=-1)
    print(t,'profiles',len(a)*len(b),'common N',int(same.sum()))
    options=[]
    for i,j in np.argwhere(same):
        pack={p:v[i,j] for p,v in prev.items()}
        src=1+3+sum(v for p,v in pack.items() if p!=N)
        common=(3-int(pack[N][0]))%8
        for q,d in one(1):
            if q==N and d!=0:
                continue
            delta=(pack[q]+d)%8-pack[q]
            dst=((src+delta)//3-middle[K])%8
            if np.array_equal(dst,val(h[t],K)):
                options.append(tuple((u,p,z) for u,(p,z) in
                                     [(t-3,a[i]),(t-2,b[j]),(t-1,(N,common)),(t-1,(q,d))] if z))
    return sorted(options,key=lambda x:(len(x),sum(min(v%8,(-v)%8) for u,p,v in x),x))


def prepare(h,t,plan):
    x={t-5:h[t-5],t-4:h[t-4]}
    for u in range(t-3,t+1):
        y=step(x[u-2],x[u-1])
        for s,p,d in plan:
            if u==s:
                y[(...,)+p]=(val(y,p)+d)%8
        guard(y)
        assert np.array_equal(val(y,K),val(h[u],K))
        x[u]=y
    assert word(val(x[t-1],N))==word(val(x[t],N))=='3333'
    return x


if __name__=='__main__':
    h=stationary()
    for t in expected:
        obstruction(h,t)
        if t!=29:
            selected=plans(h,t)
            print('usable',len(selected),selected[:4])
            for plan in selected[:4]:
                prepare(h,t,plan)
