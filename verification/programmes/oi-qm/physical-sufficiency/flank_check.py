"""Exact adjacent-witness controls in the two-square graph experiment."""
from itertools import product
from collections import Counter
from fractions import Fraction as F
import json


def product_map(s,t):
    return tuple(s[v] for v in t)


def step(x):
    return [product_map(s,t) for t,s in zip(x,x[1:])]


def rejoin():
    u=range(8)
    edge=[tuple(4*h+(v&2) for v in u) for h in (0,1)]
    for h in range(2):
        maps=[tuple(4+v%4 for v in u),tuple(4*h*(1-v//4)+v%4 for v in u),
              tuple(v&~1 for v in u),tuple(v%4 if v&2 else 0 for v in u)]
        assert [len(set(s)) for s in maps]==[4,4*(1+h),4,3]
        x=step(maps)
        assert x[0]==tuple(v%4 for v in u) and x[2]==edge[0]
        assert step(x)==[edge[h],edge[0]]
    # Finite witnesses use only the ordinary ranked maps.
    return 2


def update(v,u,h):
    r,g=v
    s,p=u
    return s,g^p^(r*h)


def command():
    for h,b in product(range(2),repeat=2):
        x=(0,0)
        for t,r in enumerate([b,b,0]):
            x=update(x,(r,0),h)
            assert x==[(b,0),(b,b*h),(0,0)][t]
    return 4


def flanks(n,a):
    # Observe the pairs on the right alone or also on the left.
    # For the latter keep the left component a known throughout.
    # The already formed left site supplies new uniform pairs each tick.
    # Its last unused pair can be appended independently.
    keys=[Counter(),Counter()]
    just=[Counter(),Counter()]
    q=list(product(range(2),repeat=2))
    total=0
    for data in product(q,repeat=n+2):
        for h in [0,1]:
            x,y,*u=data
            right=[y]
            for z in u:
                x,y=update(x,z,a),update(y,x,h)
                right.append(y)
            keys[h][tuple(right),tuple(u)]+=1
            just[h][tuple(right)]+=1
            for t in range(n-1):
                r,g=right[t]
                s=right[t+1][0]
                assert right[t+2][1]^g^u[t][1]^(a*s)==h*(s^r)
        total+=1
    assert just[0]==just[1]
    tv=F(sum((keys[0]-keys[1]).values()),total)
    assert tv==1-F(1,2**(n-1))
    return total,str(tv)


if __name__=='__main__':
    print(json.dumps(dict(rejoin=rejoin(),commands=command(),
                          flanks=[flanks(n,a) for n in range(1,7) for a in [0,1]]),
                     sort_keys=True))
