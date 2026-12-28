"""Exact independent local, causal and entry controls for #2092."""
from collections import Counter
from itertools import product
import json


def node(f,g,l,c,r):
    u=4*(l%2)+2*(c%2)+r%2
    gate=2*(l%2)+r%2
    return 2*(c%2)+(((f>>u)&1)^((g>>gate)&(c>>1)))


def step(x,f=137,g=13):
    return tuple(node(f,g,*x[j:j+3]) for j in range(len(x)-2))


def closed(x,f=137,g=13):
    after={step((l,)+x+(r,),f,g) for l,r in product((0,1),repeat=2)}
    assert len(after)==1
    return after.pop()


def pair(p,c):
    return tuple(2*int(i)+int(j) for i,j in zip(p,c))


def cycle(x,f,g):
    out=[]
    while x not in out:
        out.append(x)
        x=closed(x,f,g)
    assert x==out[0]
    return out


def entry(t,orbits,alphabet):
    # Compose local updates for a single output. A chain of overlapping
    # input cones spells the 7 target symbols. Count all such chains.
    edges={}
    for ini in product(alphabet,repeat=2*t+1):
        x=ini
        for _ in range(t):
            x=step(x)
        edges.setdefault((ini[:-1],x[0]),[]).append(ini[1:])
    tot=0
    for target in orbits:
        state=dict.fromkeys(product(alphabet,repeat=2*t),1)
        for v in target:
            nxt=Counter()
            for old,n in state.items():
                for new in edges.get((old,v),()):
                    nxt[new]+=n
            state=nxt
        tot+=sum(state.values())
    return tot


def verify():
    a=pair("0111001","0110001")
    b=pair("0111001","0100001")
    orb=cycle(a,137,13)
    assert len(orb)==10 and orb.index(b) in (4,6)
    assert [closed(x[::-1],193,11) for x in orb]==[closed(x)[::-1] for x in orb]
    for h in range(4):
        j=orb[h]
        k=orb[(orb.index(b)+h)%len(orb)]
        assert [i for i in range(7) if j[i]!=k[i]]==[[2],[2,3],[3],[3,4]][h]
    seed=tuple(2*int(i in (0,2)) for i in range(-7,8))
    for _ in range(4):
        seed=step(seed)
    assert seed==a and seed in orb
    swapped=tuple(int(i in (0,2)) for i in range(-7,8))
    fresh=tuple(int(i in (-2,-1,1)) for i in range(-7,8))
    for _ in range(4):
        swapped,fresh=step(swapped),step(fresh)
    assert swapped not in orb and fresh in orb
    assert entry(4,orb,(0,1))==560
    counts=[entry(t,orb,range(4)) for t in range(4)]
    duplicate=[entry(t,orb,(0,3)) for t in range(4)]
    assert counts[0]==10 and counts[3]==614160 and not any(duplicate)

    left=pair("1001011","1000001")
    right=pair("1001011","1100001")
    path=cycle(left,35,15)
    assert len(path)==207 and path.index(right) in (6,201)
    off=path.index(right)
    hidden=[]
    for t in range(1,17):
        u,v=path[t],path[(t+off)%207]
        if t<=15:
            assert u[2:4]!=v[2:4] and u[4:]==v[4:]
        if 2<=t<=15:
            repaired=u[:2]+v[2:4]+u[4:]
            assert repaired==v
            for _ in range(16-t):
                repaired=closed(repaired,35,15)
            assert repaired[4:]!=path[16][4:]
        if all(s%2==z%2 for s,z in zip(u,v)):
            hidden.append(t)
    assert hidden==[3,5,9,13]
    return dict(passed=True,entry=counts,duplicate=duplicate,hidden=hidden,
                period=len(path),interventions=14)


if __name__=="__main__":
    print(json.dumps(verify(),sort_keys=True))
