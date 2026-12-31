"""Changing commands under the rounded binary cubic rule. Python 3.10+."""
from itertools import product
from collections import Counter


def require(p):
    if not p:
        raise AssertionError("pulse check failed")


def pair(i):
    return {i, i+1}


def initial(bits, cmds, t):
    # Independent preparations for t=-1 and t=0.
    p=set()
    for i,d in enumerate(bits):
        p.update(pair(-6-20*i-4*(1-d)+t))
    for i,h in enumerate(cmds):
        p.update(pair(5+20*i+4*(1-h)-t))
    return p


def predicted(i,d,h,t):
    u,v=1-d,1-h
    k,m=2*(v-u),6+20*i+2*(u+v)
    dist=abs(t-m)
    if dist==0:
        return set()
    if dist==1:
        return {k-1,k,k+1}
    return pair(k-dist)|pair(k+dist-1)


def train(bits,cmds,t):
    p=set()
    for i,(d,h) in enumerate(zip(bits,cmds,strict=True)):
        p ^= predicted(i,d,h,t)
    return p


def reduced():
    count=0
    n=5
    for inputs in product(range(2),repeat=2*n):
        bits,cmds=inputs[:n],inputs[n:]
        p,c=initial(bits,cmds,-1),initial(bits,cmds,0)
        for t in range(20*n+1):
            require(c==train(bits,cmds,t))
            if t%20==7:
                require((0 in c)==bool(bits[t//20]*cmds[t//20]))
                count+=1
            if t%20==17:
                require(not (p|c)&{-1,0,1})
            # Rounded six-neighbour rule with transverse planes held fixed.
            candidates={j for x in c for j in (x-1,x,x+1)}
            force={x for x in candidates if
                   ((2+(x-1 in c)+2*(x in c)+(x+1 in c))//3)%2}
            p,c=c,p^force
    print("Infinite-line reduction: 1024 paired five-slot starts, 101 slices each,",count,"raw AND outputs")


def cubic():
    # Full 3D evolution, 2 slots. The ring is long enough to avoid wrap.
    length=151
    sites=list(product(range(length),range(3),range(5)))
    def idx(x,y,z):
        return ((x%length)*3+y%3)*5+z%5
    neighbors=[(idx(x+1,y,z),idx(x-1,y,z),idx(x,y-1,z),
                idx(x,y+1,z),idx(x,y,z-1),idx(x,y,z+1)) for x,y,z in sites]
    def full(line):
        data={x%length for x in line}
        return [int(z==1 or z==2 or (z==0 and x in data)) for x,y,z in sites]
    def next_slice(old,s):
        return [(((1+s[a]+s[b]+s[c]+s[d]+s[e]+s[f])//3)-o)%2
                for (a,b,c,d,e,f),o in zip(neighbors,old,strict=True)]
    table=Counter()
    for d0,d1,h0,h1 in product(range(2),repeat=4):
        bits=(d0,d1)
        cmds=(h0,h1)
        p,c=start=(full(initial(bits,cmds,-1)),full(initial(bits,cmds,0)))
        for t in range(1,41):
            p,c=c,next_slice(p,c)
            require(c==full(train(bits,cmds,t)))
            if t in (7,27):
                d,h=bits[t//20],cmds[t//20]
                table[d,h,c[0]]+=1
                require(c[0]==d*h)
        for _ in range(40):
            c,p=p,next_slice(c,p)
        require((p,c)==start)
    print("3D 151 x 3 x 5: 16 two-slot starts, 40 full updates and inverse per start")
    print("Counts (data,command,output):",sorted(table.items()))


if __name__=='__main__':
    reduced()
    cubic()
