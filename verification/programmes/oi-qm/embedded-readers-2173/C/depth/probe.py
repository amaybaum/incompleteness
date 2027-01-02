from itertools import product
from collections import defaultdict
from functools import lru_cache
from build import prepare,menus

PAIRS=tuple(product(range(2),repeat=2))
modes=tuple(prepare(path) for path in menus())


@lru_cache(None)
def near(site):
    i,j,w=site
    return (((i+1)%4,j,w),((i-1)%4,j,w),(i,(j+1)%4,w),
            (i,(j-1)%4,w),(i,j,w+1),(i,j,w-1))


def step(a,b,c):
    neigh=defaultdict(int)
    for p,t in b.items():
        for q in near(p):
            neigh[q]+=t
    out={p:-x for p,x in a.items()}
    for p,x in neigh.items():
        out[p]=out.get(p,0)+(1+x)//3
    for p,x in c:
        out[p]=out.get(p,0)+x
    return {p:(x+3)%8-3 for p,x in out.items() if x%8}


def put(e,t,z,d):
    for j in range(4):
        e[t].append((((-j)%4,j,z),d*(-1)**j))


def install(e,mode,a,b,s=1,T=0):
    for z,x in ((-3,a),(3,b)):
        put(e,T-4,s*(z-1),1)
        put(e,T-4,s*(z+1),1)
        put(e,T-3,s*z,1-x)
        put(e,T,s*(z-1),1)
        put(e,T,s*(z+1),-1)
    if mode is not None:
        for t,row in modes[mode][0].items():
            for z,x in row.items():
                put(e,T+t,s*z,x)


def run(e,n,start=-4,old=None,now=None):
    h={start-2:old or {},start-1:now or {}}
    for t in range(start,n+1):
        h[t]=step(h[t-2],h[t-1],e[t])
    return h


def p(z):
    return 0,0,z


def test():
    for k,(_,d,h) in enumerate(modes):
        for a,b in PAIRS:
            e=defaultdict(list)
            install(e,k,a,b)
            r=run(e,60)
            for t in range(10,34):
                for z in range(-9,10):
                    goal=h[t].get(z,0)+((0,)+d[t].get(z,(0,0,0)))[2*a+b]
                    assert goal==r[t].get(p(z),0),(k,a,b,t,z,goal,r[t].get(p(z),0))
            e2=defaultdict(list)
            install(e2,None,1-a,1-b)
            ref=run(e2,32)
            for t in range(33,61):
                assert r[t]=={i:-x for i,x in ref[t-28].items()},(k,a,b,t,r[t],ref[t-28])
            for u,v in PAIRS:
                mr=r[9].copy()
                mr[p(1)]=-u
                mr[p(3)]=1-v
                tr=run(e,32,10,r[8],mr)
                f=(u,v,u^v)[k]
                assert tr[21].get(p(1),0)==f and tr[22].get(p(2),0)==f,(k,a,b,u,v,tr[21],tr[22])
                for g in (0,1):
                    cut=tr[21].copy()
                    cut[p(1)]=g
                    alt=step(tr[20],cut,e[22])
                    assert alt.get(p(2),0)==g
            print(k,a,b,'ok')


if __name__=='__main__':
    test()
