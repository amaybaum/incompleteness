"""Writer check of the critics' three changes to the grading contract.

The control is derived from that review, not an independent discovery.
It propagates all eight cubic trials together by direct local updates.
"""
from itertools import product
from collections import defaultdict


def ring():
    # Label X, Y, the six random previous slots and two possible
    # replacements of what the source emits after commitment.
    q, p = [1] + [0] * 6, [2] + [1 << i for i in range(2, 8)]
    history = {}
    for t in range(6):
        if t in (3, 4):
            q[0] = 1 << (t + 5)
        history[t] = (q[:], p[:])
        q, p = [q[(i+1) % 7] ^ q[i-1] ^ p[i] for i in range(7)], q
    for sign in (-1, 1):
        i, j = 2*sign, 3*sign
        q, p = history[4]
        assert q[i] ^ p[i] ^ q[j] ^ p[j] == 1
        assert q[-j] ^ p[j] == 2
        q, p = history[5]
        assert p[i] ^ q[j] == 2
    print('Ring. Both X at four and both Y at five, identities on ten independent rows.')


def tick(q, p):
    nxt = defaultdict(int, p)
    for (x, y, z), val in q.items():
        for d in (-1, 1):
            nxt[x+d, y, z] ^= val
            nxt[x, y+d, z] ^= val
            nxt[x, y, z+d] ^= val
    return {k:v for k,v in nxt.items() if v}, q


def arrival():
    labels = list(product(range(2), repeat=3))
    x,y,r = (sum(row[i] << j for j,row in enumerate(labels)) for i in range(3))
    # Maximum used radius 19 from points within 19 of the origin.
    # No boundary of the side-128 torus can affect the answer.
    q = {(-12,0,0):x,(16,0,0):y,(0,14,0):r,(0,-14,0):255,
         (0,10,0):r,(0,-10,0):r,(0,0,-18):255}
    for a in [-19,-15,-11,11,15,19]:
        q[a,0,0] = 255
    p = {}
    traces = [[],[]]
    for t in range(20):
        for j in (0,1):
            traces[j].append(q.get((0,0,j),0))
        if t == 8:
            assert q[-12,0,-8] == x and q[16,0,-8] == y
        q,p = tick(q,p)
    scores = [0,0]
    for j,(a,b,c) in enumerate(labels):
        times = [next(k for k,val in enumerate(s) if val >> j & 1) for s in traces]
        assert times[1] == times[0]+1
        predicted = 12 if a else 14 if not c else 16 if b else 18
        assert times[0] == predicted
        correct = int(times[0] in [12,16]) == (b if c else a)
        scores[c] += int(correct)
        assert correct == ((a,b,c) != (1,0,1))
        print('X Y R, first arrival, relay, correct',a,b,c,*times,int(correct))
    assert scores == [4,3]
    # At least one error for every affine decision list with a constant
    # report per first hit. A nonempty first test cannot be monochromatic.
    ideal = [a if not c else b for a,b,c in labels]
    for u,v,w,h in product(range(2),repeat=4):
        active = [ideal[j] for j,(a,b,c) in enumerate(labels) if u*a ^ v*b ^ w*c ^ h]
        assert not active or sorted(set(active)) == [0,1]
    assert len(set(ideal))==2
    print('At most 7 of 8 under ordered affine first hits. No latch claimed.')


def travelling():
    # All independent coefficient rows. The postcommitment source is
    # deliberately assigned two extra symbols at tick 2.
    q = [1]+[0]*10+[4]
    p = [2]+[1<<k for k in range(3,13)]+[0]
    for t in range(7):
        if t==2:
            q[0],p[0]=8192,16384
        if t==3 or t==6:
            i=12-t
            assert q[i]^p[i-1]==1
            assert q[(i+1)%12]^p[i]==2
        q,p=[p[j]^q[j-1]^q[(j+1)%12] for j in range(12)],q
    print('Twelve sites. X and Y on the first block at 3 and second at 6 across 15 independent rows.')


ring()
travelling()
arrival()
