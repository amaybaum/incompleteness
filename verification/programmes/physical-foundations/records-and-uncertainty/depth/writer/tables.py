"""Reproduce the fixed H and visible q-add classification without a majority shortcut.
The 24^4 ordered maps factor into 4 independently checkable profile permutations.
The tests on one swapped input separate profile by profile.
"""
from collections import Counter,deque
from itertools import permutations,product
from math import factorial
import json

def admissible(t):
    # hidden input 2p+r. Varying r flips both outputs.
    # Varying p flips the high one.
    return (all(t[j]^t[j^1]==3 for j in range(4))
            and all((t[j]^t[j^2])&2 for j in range(4)))

def action(x,F,g):
    a,b,p,r=x
    if g=='h':return p,b,a,r
    if g=='j':return a,r,p,b
    if g=='d':a,b,p,r=b,a,r,p
    P,R=divmod(F[2*a+b][2*p+r],2)
    return (a,b^a,P,R) if g=='c' else (b^a,a,R,P)

def exposed(F):
    # Initial visible 00 only. Exact witness, no majority shortcut.
    node=frozenset((0,0,p,r) for p,r in product(range(2),repeat=2))
    seen={node}
    todo=deque([(node,'')])
    while todo:
        s,w=todo.popleft()
        for t,b in product(range(2),repeat=2):
            group=[(x[t],x[t+2]) for x in s if x[1-t]==b]
            if len(set(group))==1:
                return len(w),len(group)
        for g in 'hjcd':
            v=frozenset(action(x,F,g) for x in s)
            if v not in seen:
                todo.append((v,w+g))
                seen.add(v)
    return None

def sym(F):
    # Offset s as a function of output q, then base point and columns.
    z,b,a,h=[F[i][0] for i in (0,1,3,2)]
    return (z^a^b^h)==0 and ((a^z)&1)==((b^z)>>1)

def charge(x):
    a,b,p,r=x
    return (a&p)^(b&r)

def run():
    reps=[t for t in permutations(range(4)) if admissible(t)]
    assert len(reps)==4
    stats=Counter()
    for F in product(reps,repeat=4):
        witness=exposed(F)
        preserves=all(charge(x)==charge(action(x,F,'c'))
                      for x in product(range(2),repeat=4))
        assert (witness is None)==sym(F)
        stats[str((preserves,witness))]+=1
    n=len(reps)**4
    assert sum(stats.values())==n
    return dict(full_labelled_ordered_pairs=factorial(16)**2,
                visible_write_family=factorial(4)**4,
                exposed_by_profile=factorial(4)**4-n,
                residual=n,survive=stats[str((False,None))]+stats[str((True,None))],
                by_charge_and_first_exact_witness_length_rows=dict(stats))
if __name__=="__main__":
    print(json.dumps(run(),sort_keys=True,indent=2))
