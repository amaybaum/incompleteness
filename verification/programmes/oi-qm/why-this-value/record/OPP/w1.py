import itertools, random
random.seed(1)
def nb(Ls):
    sites=list(itertools.product(*[range(L) for L in Ls])); ix={s:i for i,s in enumerate(sites)}
    N=[]
    for s in sites:
        l=[]
        for d in range(len(Ls)):
            for e in(1,-1):
                t=list(s); t[d]=(t[d]+e)%Ls[d]; l.append(ix[tuple(t)])
        N.append(l)
    return sites,ix,N
def step(u,v,N,q): return [(sum(u[j] for j in N[i])-v[i])%q for i in range(len(u))],u
def run(u,v,N,q,t):
    for _ in range(t): u,v=step(u,v,N,q)
    return u,v
def dep(u,v,q):  # OI SM110 ring: right neighbour i+2 if x_{i+1}=0
    L=len(u); return [(u[i-1]+(u[(i+2)%L] if u[(i+1)%L]==0 else u[(i+1)%L])-v[i])%q for i in range(L)],u
