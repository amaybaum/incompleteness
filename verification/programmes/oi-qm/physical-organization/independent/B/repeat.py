from extended import *
reads=[(-4,430),(-4,626),(26,716),(-4,848)]
def old(t,Q,f): return out(t-Q+Q%4,Q%4,f)
def values(R,T):
    return [read(R,T,u,k) for u,k in reads]
def side(r,lo=-12,hi=40): return {w:z for w,z in r.items() if lo<=w<=hi}
def both(R,t):
    return int(t+1 in R and idle(R,t,4,2) and all(side(R[i])==dev(i) for i in (t,t+1)))
def redo(T,m,n,D,load=True):
    Q = T+D
    R = run(T,m,4,2,load=load,end=Q-299)
    ports=set()
    for c in (0,360+6*n,500):
        s=Q-300+c
        while max(R)<s+1:
            t=len(R)-41
            r=step(R[t-2],R[t-1])
            if not valid(r): return R,ports
            R[t]=r
        for t in (s,s+1):
            r=pulse(t-Q,c)
            if any(abs(w+100)<=5 for w in R[t]): ports.add(c)
            R[t]=add(R[t],r)
            assert valid(R[t])
    for t in range(len(R)-41,3301):
        r=step(R[t-2],R[t-1])
        if not valid(r): break
        R[t]=r
    return R,ports
for D in range(1260,1264):
    count=[0]*14
    for (T,m),n in product(L,range(2)):
        R,P=redo(T,m,n,D)
        a,b=values(R,T),values(R,T+D)
        h=[int(x==3+m) for x in a]+[int(x==3+n) for x in b]
        flags=[both(R,t) for t in [740,2000,D+740,D+2000]]
        print(D,T,m,n,'end',max(R),'conflicts',sorted(P),'reads',a,b,'idle',flags)
        count=[u+v for u,v in zip(count,h+flags+[int(not P),int(max(R)==3300)])]
        Z,P=redo(T,m,n,D,False)
        for Q,f in [(T,m),(T+D,n)]:
            assert any(Z[Q+k].get(-4,0)!=0 for k in [430,431])==bool(f)
            for t in [740+Q-T,741+Q-T]:
                assert Z[t]==add(dev(t),old(t,Q,f),old(t,T,m) if Q!=T else {})
    print('summary',D,count)
