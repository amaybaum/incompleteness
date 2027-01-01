from extended import *

def idle2(R,t):
    for s in (t,t+1):
        region={w:z for w,z in R[s].items() if (-12<=w<=40 or -340<=w<=-288)}
        if region!=add(dev(s),mirror(s,4,2)):return False
    return True

def two(T,m,n,D,finish):
    Q=T+D
    s=D-41 if D>201 else -41
    R=run(T,m,4,2,end=s+1)
    a,b=train(s,Q,n),train(s+1,Q,n)
    if D>201:
        assert idle2(R,s)
    assert not (R[s].keys() & a.keys() or R[s+1].keys() & b.keys())
    x=add(R[s],a)
    y=add(R[s+1],b)
    if D>201:
        # First add a to current at s, then the difference solely from the new train at s+1.
        c=add(b,{i:-z for i,z in step({},a).items()})
        assert add(step(R[s-1],x),c)==y
    R[s],R[s+1]=x,y
    assert valid(x) and valid(y)
    for t in range(s+2,finish+2):
        R[t]=step(R[t-2],R[t-1])
        assert valid(R[t])
    assert idle2(R,finish)
    r1=[read(R,T,u,k) for u,k in [(-4,626),(26,716),(-4,848)]]
    r2=[read(R,Q,u,k) for u,k in [(-4,626),(26,716),(-4,848)]]
    assert r1==[3+m]*3 and r2==[3+n]*3
    print(D,T,m,n,'reads',r1,r2,'idle at',finish,'and',finish+1,'nonzeros',len(R[finish]),len(R[finish+1]))
for D,end in [(201,2016),(1857,3824)]:
    for (T,m),n in product(L,range(2)):
        two(T,m,n,D,end)
