"""Signed stripe dynamics on (i+j) mod 4 = 0."""
import itertools

PAIRS = tuple(itertools.product((0,1), repeat=2))


def station(a,b):
    return {-4:{z:1 for z in (-4,-2,2,4)},
            -3:{-3:1-a,3:1-b},
             0:{-4:1,-2:-1,2:1,4:-1}}


def steps(d,n=25):
    rows={-6:{},-5:{}}
    for t in range(-4,n+1):
        row=rows[t-1]
        keys={z+i for z in row for i in (-1,1)}|set(rows[t-2])|set(d.get(t,{}))
        vals={z:(1+row.get(z-1,0)+row.get(z+1,0))//3-rows[t-2].get(z,0)+d.get(t,{}).get(z,0)
              for z in keys}
        assert all(abs(v)<=3 for v in vals.values())
        rows[t]={z:v for z,v in vals.items() if v}
    return rows


def diff(a,b):
    """A schedule of changes relative to load 00. Negate and delay two ticks."""
    h=a*b
    p=a+b-h
    return {
        4:{-2:-a,0:-a,4:-b,6:-b},
        5:{1:-a,3:-b},
        6:{-2:a,2:-h,6:b},
        7:{-3:a,1:a-h,3:b-h,7:b},
        8:{2:p},
        9:{-3:-a,1:b,3:a,7:-b},
        10:{-2:-a,2:-(a^b),6:-b},
        11:{1:-b,3:-a},
        12:{-2:a,2:-h,6:b},
        13:{1:b-h,3:a-h},
        14:{-2:-a,2:p,6:-b},
        15:{1:a,3:b},
        16:{-2:a,0:a,4:b,6:b},
        17:{}}


def solve():
    """Choose row origins by dynamic programming, then read off fixed drives."""
    deltas={p:{t+2:{z:-u for z,u in row.items()} for t,row in diff(*p).items()} for p in PAIRS}
    normal = {p:steps(station(*p)) for p in PAIRS}

    def v(p,t,z):
        if t<6:
            return normal[p][t].get(z,0)-normal[0,0][t].get(z,0)
        return deltas[p][t].get(z,0)

    def options(t,z):
        if z==1 and t in (7,9,11):
            return (int(t>7),)
        if z < -4 or z > 7:
            return (0,)
        return tuple(h for h in range(-3,4)
                     if all(abs(v(p,t,z)+h)<=3 for p in PAIRS))

    def feasible(t,z,h):
        return all((1+h+v(p,t,z-1)+v(p,t,z+1))//3-(1+h)//3 ==
                   v(p,t-1,z)+v(p,t+1,z) for p in PAIRS)

    h={t:normal[0,0][t] for t in range(-6,6)}
    for t in range(6,19):
        table={0:(0,())}
        scope=range(-8+t%2,13,2)
        for z in scope:
            nex={}
            for x in options(t,z):
                good=[(s+abs(x),path+(x,)) for u,(s,path) in table.items()
                      if feasible(t,z-1,x+u)]
                if good:
                    nex[x]=min(good)
            assert nex,(t,z)
            table=nex
        h[t]={z:u for z,u in zip(scope,table[0][1]) if u}
    for t in range(19,21):
        h[t]={z:-u for z,u in normal[1,1][t-14].items()}
    drive={}
    for t in range(6,21):
        c=h[t-1]
        row={z:h[t].get(z,0)+h[t-2].get(z,0)-(1+c.get(z-1,0)+c.get(z+1,0))//3
             for z in range(-12,13)}
        drive[t]={z:x for z,x in row.items() if x}
    for p in PAIRS:
        rows=steps(station(*p)|drive,37)
        for t in range(6,20):
            for z in range(-12,13):
                assert rows[t].get(z,0)==h[t].get(z,0)+v(p,t,z)
        for t in range(19,38):
            assert rows[t]=={z:-u for z,u in normal[1-p[0],1-p[1]][t-14].items()}
    return drive
