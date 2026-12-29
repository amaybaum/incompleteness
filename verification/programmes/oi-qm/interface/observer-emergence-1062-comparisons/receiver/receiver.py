"""Direct vertex simulation of a seven-slice receiver. Standard library only."""
from itertools import product
import sys
if not __debug__:sys.exit("Keep assertions enabled.")
bits=(0,1)
W=((0xca53,0x33cc,0x9669,0x6ff6),(0x35ac,0xcc33,0x9669,0x6ff6))
end=(W[0]*2)[:7]
def sites(x,v):
    return {(x,i//4,i%4) for i in range(16) if v>>i&1}
def word(s,x):
    return sum(1<<(4*y+z) for xx,y,z in s if x==xx)
def tetra(x,y,z):
    p,q=set(),set()
    for i,j,k in product(bits,repeat=3):
        (q if (i+j+k)%2 else p).add((x+i,y+j,z+k))
    return p,q
cubes={x:[tetra(x,y,z) for y,z in product(range(3),repeat=2)] for x in range(-16,7)}
# No cube outside these transverse bounds can fire: both tetrahedra require
# the empty outer plane. The causal cone shrinks from the left by one per tick.
def step(s,left):
    out=set()
    for x in range(left,7):
        for p,q in cubes[x]:
            if p<=s or q<=s:out^=p|q
    return {v for v in out if v[0]>left}
def ideal(x,t,seq):
    n,j=divmod(x-t,4)
    return W[seq[-n-1]^(t%2)][j]
cube=sites(1,0x660)|sites(2,0x660)
inputs={}
for seq in product(bits,repeat=4):
    b,c,d,e=seq
    s=set().union(*(sites(x,ideal(x,0,seq)) for x in range(-16,0)),
                  *(sites(i,v) for i,v in enumerate(end)))
    first=None
    for t in range(1,15):
        s=step(s,t-17)
        if word(s,-1)!=ideal(-1,t,seq) and first is None:first=t
        if t==6:
            assert word(s,0)==0x9669 and word(s,1)==0x6ff6
            assert word(s,2)==(0x660,0x33cc)[b]
            assert word(s,3)==(0,0x35ac)[b]
        if t==7:
            assert word(s,0)==W[1-c][1]
            assert word(s,1)==(0xffff,0xcc33)[b]
            p,q=cubes[0][2]
            assert (p<=s or q<=s)==(b==0 and c==1)
            inputs[seq]=s
        if t==8:
            assert ((0,0,2) in s)==(b==0 and c==1)
        if t==14:
            target=cube if b==0 and c!=d else set()
            assert {v for v in s if v[0]>=0}==target
            # x=0 is now empty. Even arbitrary activity on the left cannot
            # transmit through a single occupied vertex in this slice.
            for flip in [set()]+[{v} for v in product(range(7),range(4),range(4))]:
                after=step(s^flip,-2)
                assert {v for v in after if v[0]>=0}==target
    assert first==(10 if b==0 else 9)
    if e==0:
        print(b,c,d,"pulse",int(b==0 and c==1),"cube",int(bool(target)),"reflection",first)
# Counterfactual necessity: replace just the first-bit-dependent x=1 slice
# with its opposite at tick 7. This is a diagnostic, not part of the device.
for seq,s in inputs.items():
    b,c,d,e=seq
    other=inputs[1-b,c,d,e]
    hybrid={v for v in s if v[0]!=1}|{v for v in other if v[0]==1}
    assert ((0,0,2) in step(hybrid,-9))==(b==1 and c==1)
print("All 16 input prefixes, 16 slice interventions, 1792 post-record flips passed.")
print("PASS")
