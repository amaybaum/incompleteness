"""Local initial conditions and exact incoming stripe profiles."""
from itertools import product

frames={29:{-16:1,-14:-2},33:{-22:-2,-20:2,-18:-2,-16:-1},41:{-22:1,-20:-2}}


def advance(a,b):
    positions=set(a)|{x+d for x in b for d in (-1,1)}
    c={x:(b.get(x-1,0)+b.get(x+1,0)+1)//3-a.get(x,0)
       for x in positions}
    assert all(abs(v)<=3 for v in c.values())
    return {x:v for x,v in sorted(c.items()) if v}


def run(t):
    h={1:{},2:frames[t]}
    for u in range(3,51):
        h[u]=advance(h[u-2],h[u-1])
    for u in range(0,-9,-1):
        h[u]=advance(h[u+2],h[u+1])
    return h


if __name__=='__main__':
    for t in frames:
        print('query',t)
        h=run(t)
        for u in range(-8,41):
            print(u,h[u])
