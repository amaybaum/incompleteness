# own replay of K1's finite claims: value-level, no mask algebra; raw rule, sparse differences
import itertools,random,numpy as np
NB=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
S=["0010111010","1101000101","1101000101","0010111010"]
def crossed(t,r):
    x,y,z=r;return int(S[t%4][(3*(y if (x+y+z+t)%2==0 else x)+5*z)%10])
def evolve(bg,q,t,p,c,T,cap=10**9):
    """p,c: dicts cell->true value where it differs from bg on slices t-1,t; yields (t, c)"""
    for _ in range(T):
        cand=set(p)
        for r in c:
            for d in NB: cand.add((r[0]+d[0],r[1]+d[1],r[2]+d[2]))
        n={}
        for r in cand:
            m=0
            for d in NB:
                s=(r[0]+d[0],r[1]+d[1],r[2]+d[2]);m+=c[s] if s in c else bg(t,s)
            v=((m+1)//3-(p[r] if r in p else bg(t-1,r)))%q
            if v!=bg(t+1,r): n[r]=v
        p,c=c,n;t+=1
        yield t,p,c
        if len(c)>cap: return
def solves(bg,q,per,box,ts):
    return all(((sum(bg(t,(r[0]+d[0],r[1]+d[1],r[2]+d[2])) for d in NB)+1)//3-bg(t-1,r)-bg(t+1,r))%q==0 for t in ts for r in itertools.product(*map(range,box)))
def singles(T):
    mx=0;tot=np.zeros(T+1);mom=np.zeros((T+1,3,3));four=np.zeros((T+1,2));n=0
    for t0 in range(4):
        for r in itertools.product(range(10),range(10),range(2)):
            e=1-2*crossed(t0,r);n+=1
            for t,p,c in evolve(crossed,2,t0,{},{r:1-crossed(t0,r)},T):
                mx=max(mx,len(c));i=t-t0
                for s,v in c.items():
                    w=e*(2*v-1);x=np.array(s)-r;tot[i]+=w;mom[i]+=w*np.outer(x,x);four[i]+=[w*x[0]**4,w*x[0]**2*x[1]**2]
    return mx,tot/n,mom/n,four/n
def table(a,g0,g1,q,Tm=64):
    N=len(g0);h=[list(map(int,g0)),list(map(int,g1))]
    while True:
        u,v=h[-2],h[-1];w=[((sum(v[(n+x)%N]+v[(n-x)%N] for x in a)+1)//3-u[n])%q for n in range(N)]
        h.append(w)
        if len(h)>3 and h[-2]==h[0] and h[-1]==h[1]: break
    h=h[:-2];P=len(h);return P,(lambda t,r:h[t%P][(a[0]*r[0]+a[1]*r[1]+a[2]*r[2])%N])
if __name__=='__main__':
    print(solves(crossed,2,4,(10,10,10),range(1,5)))
    mx,tot,mom,four=singles(16);print('max',mx)
    for t in range(1,17): print(t,tot[t].round(3),(mom[t].diagonal()/t**2).round(3),abs(mom[t]-np.diag(mom[t].diagonal())).max(),(four[t]/t**4).round(3))
    P,bg=table((1,2,3),'11010010','11000000',2);print('period',P)
    best={}
    for t0 in range(P):
        for n0 in range(8):
            for t,p,c in evolve(bg,2,t0,{},{(n0,0,0):1-bg(t0,(n0,0,0))},120): best[t-t0]=max(best.get(t-t0,0),len(c))
    print({t:best[t] for t in(15,30,60,120)})
