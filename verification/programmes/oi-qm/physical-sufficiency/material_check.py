"""Independent contact, renewal and driven-command controls for #2092."""
from collections import deque
from fractions import Fraction as F
from itertools import combinations, product
import json


def hit(x, y):
    if x is None or y is None:
        return False
    return (x < 3) != (y < 3) or (x >= 3 and ((x-3)^1) == y-3)


def one(x,y,z):
    return None not in (x,y,z) and hit(x,y)+hit(y,z)+hit(z,x)==1


def stays(left, x, right):
    return x if None in (left,right) or hit(left,x) or hit(x,right) else None


def material():
    types = range(7)
    assert all(sum(hit(i,j) for i in types)==4 for j in types)
    triples=batches=0
    for t in product(types,repeat=3):
        if not one(*t):
            continue
        triples+=1
        assert min(t)>=3 and len(set(t))==3
        pair, = [(i,j) for i,j in combinations(t,2) if hit(i,j)]
        for z in types:
            assert (hit(z,pair[0]) and hit(z,pair[1])) == (z<3)
    for t in product(types,repeat=4):
        successes = [j for j in range(4) if one(*(t[:j]+t[j+1:]))
                     and all(hit(t[j],t[i]) for i in range(4) if i!=j)]
        batches += bool(successes)
        assert all(t[j]<3 for j in successes)

    stable=eligible=wrong=reports=0
    need_e=[0,0]
    for r,c,d,e,f in product(types,repeat=5):
        if not (hit(r,c) and hit(r,d)):
            continue
        # r and c are now guaranteed to stay by their mutual hit.
        if stays(c,d,e) is None:
            continue
        eligible+=1
        last = stays(d,e,f)
        flag = one(c,d,last)
        if flag:
            assert r<3 and last is not None
            stable+=1
        for src in types:
            w = 99 if flag else 1
            err = hit(r,src) != (src>=3)
            reports+=w
            wrong+=w*err
            if last is not None:
                need_e[0]+=w*err
                need_e[1]+=w
    assert (triples,batches,eligible,stable)==(24,288,3892,264)
    assert F(wrong,reports)==F(2296*6,29764*7)
    # Search the signal and contact logic for a one-change false
    # positive at use. The replacement is an external adversary.
    example=None
    for c,d,e in product(types,repeat=3):
        if not one(c,d,e):
            continue
        for j,z,r in product(range(3),types,range(3,7)):
            t=[c,d,e]
            if t[j]==z:
                continue
            t[j]=z
            if hit(r,t[0]) and hit(r,t[1]):
                example=[r,[c,d,e],t]
                break
        if example:
            break
    assert example and not all(hit(example[0],j) for j in example[1][:2])
    return dict(triples=triples,batches=batches,eligible=eligible,stable=stable,
                report_error=str(F(wrong,reports)),require_third=str(F(*need_e)),
                substitution=example)


def ring():
    resting=[0,3,5,6,3,3,0,0]
    moving=[None]*8
    signal=False
    events=[]
    for t in range(34):
        if (signal and hit(resting[0],resting[1]) and
                hit(resting[0],resting[2]) and moving[0] is not None):
            source=moving[0]
            assert (source>=3)==hit(resting[0],source)
            events.append([t,source])
        signal=one(*resting[1:4])
        new=[stays(resting[i-1],x,resting[(i+1)%8]) if moving[i] is None
             else x for i,x in enumerate(resting)]
        flying=[m if m is not None else (None if n==x else x)
                for x,n,m in zip(resting,new,moving)]
        moving=flying[-1:]+flying[:-1]
        resting=new
        assert resting[:4]==[0,3,5,6] and sum(x is not None for x in moving)==2
        assert sum(x is not None for x in resting)==6
    assert events[:2]==[[1,0],[4,3]]
    assert all(events[i+2]==[t+8,x] for i,(t,x) in enumerate(events[:-2]))
    return events


def mirror(f):
    return sum(((f>>i)&1) << (((i&1)<<2)+(i&2)+(i>>2)) for i in range(8))


def table(f,n,left,right):
    def update(i):
        row=[left]+[(i>>j)&1 for j in range(n)]+[right]
        return sum(((f>>(4*row[j]+2*row[j+1]+row[j+2]))&1)<<j for j in range(n))
    return [update(i) for i in range(1<<n)]


def toggles():
    found={}
    sets=set()
    pulse=set()
    cumulative=[]
    for n in range(1,7):
        for f in range(256):
            raw=[[table(f,n,b,z) for z in (0,1)] for b in (0,1)]
            maps=[[x if x==y else -1 for x,y in zip(a,b)] for a,b in raw]
            for b in (0,1):
                fixed=[i for i,x in enumerate(maps[b]) if i==x]
                for x,y in combinations(fixed,2):
                    queue=deque([(x,y,"")])
                    seen=set()
                    while queue:
                        i,j,w=queue.popleft()
                        if min(i,j)<0 or (i,j) in seen:
                            continue
                        seen.add((i,j))
                        if (i,j)==(y,x):
                            for label in (f,mirror(f)):
                                found.setdefault(label,[n,f,b,x,y,w])
                        for u,m in enumerate(maps):
                            queue.append((m[i],m[j],w+str(u)))
                    if (x,x) in seen and (y,y) in seen:
                        sets.update((f,mirror(f)))
                # A separate one-tick pulse with fixed opposite boundary.
                for z in (0,1):
                    idle=raw[b][z]
                    def rest(i):
                        visited=set()
                        while idle[i]!=i:
                            if i in visited:
                                return -1
                            visited.add(i)
                            i=idle[i]
                        return i
                    fx=[i for i,x in enumerate(idle) if i==x]
                    swap={x:rest(raw[1-b][z][x]) for x in fx}
                    if any(x!=y and swap.get(y)==x for x,y in swap.items()):
                        pulse.update((f,mirror(f)))
        cumulative.append([len(found),len(sets),len(pulse)])
    for label,(n,f,b,x,y,w) in found.items():
        assert label in (f,mirror(f))
        for a,target in [(x,y),(y,x)]:
            for digit in w:
                results={table(f,n,int(digit),z)[a] for z in (0,1)}
                assert len(results)==1
                a=results.pop()
            assert a==target
    assert [r[0] for r in cumulative]==[4,4,10,12,14,14] and not sets
    assert len(pulse)==94
    return sorted(found),cumulative


if __name__=="__main__":
    labels,counts=toggles()
    print(json.dumps(dict(passed=True,material=material(),ring=ring(),
                          labels=labels,cumulative=counts),sort_keys=True))
