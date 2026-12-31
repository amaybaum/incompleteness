"""Two disjoint squares. Independent table and distribution checks."""
from itertools import product
from collections import Counter
from fractions import Fraction
from random import Random
import json


def compose(s,t):
    return tuple(s[i] for i in t)


def step(row):
    return [compose(s,t) for s,t in zip(row[1:],row)]


I=tuple(range(8))
R=[s for s in product(range(4),repeat=4)
   if all(s[i]//2!=s[j]//2 for i in [0,1] for j in [2,3])]
blocks=[tuple(x+4*j for x in s) for j in [0,1] for s in R]
maps=[a+b for a,b in product(blocks,repeat=2)]
three=[s for s in maps if len(set(s))==3]
open_supply=[s for s in maps if len(set(s))>2]


def formed(l,c0,c1,g,r):
    def at(v):
        d=(v//2)%2 ^ g ^ (r & (v//4))
        return 4*l+2*d+(c1 if d else c0)
    return tuple(at(v) for v in I)


records={formed(*w): w for w in product(range(2),repeat=5)}


def orientation(s):
    a,b=(s[i]//2%2 for i in [0,4])
    return a,a^b


def verify():
    assert len(maps)==len(set(maps))==4096 and len(three)==448
    assert {s for s in maps if len(set(s))==2}==set(records)
    tests=0
    for s,(l,c0,c1,g,r) in records.items():
        for supply in (maps,three,open_supply):
            left=Counter(records[compose(s,x)] for x in supply)
            right=Counter(records[compose(x,s)] for x in supply)
            assert len(left)==4 and set(left.values())=={len(supply)//4}
            assert len(right)==16 and set(right.values())=={len(supply)//16}
            assert all(k[:3]==(l,c0,c1) for k in left)
            assert all(k[-1]==r for k in right)
            tests+=len(supply)*2
        for t,(j,_,_,u,v) in records.items():
            assert records[compose(s,t)]==(l,c0,c1,g^u^(r&j),v)
    survivors=Counter(sum(len(set(compose(s,t)))>2 for t in three) for s in three)
    assert max(survivors)<=len(three)//2
    p=sum(k*c for k,c in survivors.items())
    # Identical unformed center at t=1, two different causal pasts.
    P=tuple(v if v&2==0 else v&~1 for v in I)
    J=tuple(v^2 for v in I)
    probs=[]
    for a,b in [(P,I),(J,compose(J,P))]:
        assert compose(a,b)==P
        def sensitive(x):
            z=step(step([x,b,a]))[0]
            return any(z[i]!=z[i+1] for i in range(0,8,2))
        probs.append(sum(sensitive(x) for x in maps))
    assert probs[0]>0 and probs[1]==0
    return dict(ranks=sorted(Counter(len(set(s)) for s in maps).items()),
                tests=tests,pairs=len(three)**2,counts=sorted(survivors.items()),
                survival=str(Fraction(p,len(three)**2)),unformed=probs)


def interventions():
    # Vary ONLY the upstream component. All initial symbols incomplete.
    # The failed shortcut that phases at the sender always coincide
    # is replaced by an explicit two-history difference recurrence.
    rng=Random(2092)
    source=[tuple(v%4+4*h for v in I) for h in [0,1]]
    store=tuple(v&~1 for v in I)
    receiver=tuple((v%4 if v&2 else 0) for v in I)
    assert all(x in open_supply for x in source+[store,receiver])
    isolated=drift=0
    for trial in range(128):
        upstream=rng.choices(open_supply,k=48)
        rows=[upstream+[s,store,receiver] for s in source]
        for t in range(1,49):
            rows=[step(row) for row in rows]
            a,b=(records[row[-2]] for row in rows)
            assert a[0]!=b[0] and a[1:3]==b[1:3] and a[4]==b[4]
            u,v=(records[row[-1]] for row in rows)
            assert u[:3]==v[:3] and u[4]==v[4]
            d,e=a[3]^b[3],u[3]^v[3]
            if t==1:
                assert d==e==u[4]==a[4]==0
            else:
                assert d==prior_d^r and e==prior_e^prior_d^gate and u[4]==r
                if armed:
                    assert e
                    isolated+=1
            prior_d,prior_e,r,gate=d,e,a[4],u[4]
            armed=(d==e==0 and gate==1)
            drift+=d
    assert drift>0 and isolated>0
    return dict(sampled_isolated=isolated,sampled_phase_differences=drift)


if __name__=='__main__':
    print(json.dumps(dict(verify(),**interventions()),sort_keys=True))
