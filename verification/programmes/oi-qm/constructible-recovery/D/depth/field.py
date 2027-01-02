"""Rounded residual control. Low and high nibbles are the two rails."""
from collections import Counter
from itertools import product
import numpy as np


def layouts():
    good = []
    for t in range(16):
        low = sum(1 << i for i in range(4) if (t >> i) & 1 and not (t >> ((i+1)%4)) & 1)
        good.append(low + ((low ^ t) << 4))
    even = [x for x in range(16) if x.bit_count() % 2 == 0]
    bad = even + [16 * x for x in (1,3,5,6,8,10,12,15)]
    return good, bad


def algebra():
    good, bad = layouts()
    print("support G", good)
    print("support H", bad)
    def err(x,i):
        return ((x >> i)&1) + 2*((x >> (i+4))&1)
    for S in (good, bad):
        assert len(set(S))==16
        for i in range(4):
            assert Counter(err(e,i) for e in S)=={0:8,1:4,2:4}
        for x in range(256):
            assert len({x ^ e for e in S}) == 16
    assert len({a ^ (17*b) for a,b in product(good, range(16))}) == 256
    for x in range(256):
        tab = []
        for shift in range(16):
            parity = shift ^ (x&15) ^ (x>>4)
            y = x ^ good[parity]
            assert y ^ shift in [17*i for i in range(16)]
            tab.append(x^y)
        assert sorted(tab)==sorted(good)
    subgroup = {a + b*16 for a in bad[:8] for b in (0,3,5,6)}
    assert len(subgroup)==32 and all(u^v in subgroup for u in subgroup for v in subgroup)
    assert min(len(set(bad)&{a^z for a in bad}) for z in subgroup)==2
    for S in (good,bad):
        print("both rails show some error, out of 16",sum((a&15)!=0 and a>=16 for a in S))
    return good, bad


L = 96
groups = [12 + 24*i for i in range(4)]
ports = [a+d for d in (-3,3) for a in groups]


def step(z):
    return (sum(np.roll(z,sgn,axis) for axis in (1,2,3) for sgn in (-1,1))+1)//3


def stripe(drive,w,h):
    for j in range(4):
        drive[:,(-j)%4,j,w] += h * (-1)**j


def run(e):
    # Fixed representatives, not distribution samples.
    shape = (16,4,4,L)
    idx = np.arange(np.prod(shape[1:]),dtype=np.int32)
    c,z = ((idx*41+e*19+27) % 89 % 8), ((idx*17+e*61+15) % 113 % 8)
    c,z = [np.tile(x.reshape(1,4,4,L),(16,1,1,1)).astype(np.int16) for x in (c,z)]
    marker,load,turn = [np.zeros_like(c) for _ in range(3)]
    labels = np.array([i+16*((5*i+7)%16) for i in range(16)])
    for i,w in enumerate(ports):
        z[:,0,0,w] = (z[:,0,0,w] & ~1) + ((e>>i)&1)
        stripe(marker,w-1,1)
        stripe(marker,w+1,1)
        stripe(load,w,1-((labels>>i)&1))
        sign = 1 if (i%4)%2==0 else -1
        stripe(turn,w-1,sign)
        stripe(turn,w+1,-sign)
    b = (step(c)-z)%8
    a = (step(b)-c+marker)%8
    assert np.all(a==a[:1]) and np.all(b==b[:1])
    early,late = a,b
    for t in range(-4,5):
        early,late = late,(step(late)-early+{-4:marker,-3:load,0:turn}.get(t,0))%8
    # Back from (+3,+4) to (-4,-3) without the load or the label.
    for t in range(4,-3,-1):
        early,late = (step(early)-late+(turn if t==0 else 0))%8,early
    assert np.array_equal(early,c) and np.array_equal(late,(z+load)%8)
    word = sum((1-(late[:,0,0,w]&1)) << i for i,w in enumerate(ports))
    assert np.array_equal(word,labels^e)
    return len(labels)


if __name__ == "__main__":
    S,T=algebra()
    print("two-slice checks",sum(run(e) for e in S+T))
