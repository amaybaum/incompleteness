"""A–B test over the structured precursor at -1. Diagnostic branch counts."""
from collections import Counter, defaultdict
from itertools import combinations, product
from functools import reduce
import json


def step(s):
    q, p = s
    return tuple((x+y+z) % 2 for x, y, z in zip(q[-1:]+q[:-1], q[1:]+q[:1], p)), q


def prec(bits):
    q = tuple(bits[:11]) + (0,)
    p = (bits[11], bits[12]) + tuple(q[j-1] ^ q[j+1] for j in range(2, 11)) + (bits[13],)
    return q, p


def ex(s):
    return s[0][1:] + s[1][1:]


def ray(s, i):
    return s[0][i] ^ s[1][i-1]


def test():
    H, count, marks = Counter(), Counter(), Counter()
    pair = defaultdict(Counter)
    e = {k: [Counter(),Counter()] for k in ("w","Y","p2")}
    split = defaultdict(Counter)
    exterior = {j: set() for j in (2,3,4)}
    all0, direct2, augmented = set(), set(), set()
    probe, rhs = [0]*22, [0]*3
    keep = [set() for _ in range(6)]
    for bits in product(range(2), repeat=14):
        s = step(prec(bits))
        q, p = s
        assert p[11] == 0 and not any(q[2:11])
        all0.add(s)
        X, Y, w = q[0], p[0], q[1]
        mark = w, Y, p[2]
        count[(w,X,Y)] += 1
        t = [s]
        for _ in range(7):
            t.append(step(t[-1]))
        assert t[1][1][1] == w
        for k in (2,3,4):
            exterior[k].add(ex(t[k]))
        g, l, f = [ex(t[k]) for k in (2,3,4)]
        d = ray(t[2],11)
        assert d == Y ^ w
        assert w == t[4][0][1] ^ t[4][0][5] ^ t[4][0][9]
        assert Y == t[4][0][1] ^ t[4][0][5] ^ t[4][1][8]
        assert p[2] == t[4][0][11] ^ t[4][1][10]
        assert t[2][1][2] == w ^ p[2]
        assert t[4][0][1] == w ^ t[2][0][11] ^ t[2][1][2] ^ t[2][1][4]
        assert t[2][1][0] == w ^ q[11] ^ Y
        for label, value in zip(("w","Y","p2"),mark):
            e[label][value][g,l] += 1
        augmented.add((g,w))
        marks[(Y,w,d)] += 1
        split[p[2]][w,d] += 1
        if sum(bits) == 1:
            col = 1 << bits.index(1)
            for j, val in enumerate(f):
                probe[j] |= col * val
            for j, val in enumerate(mark):
                rhs[j] |= col * val
        if not w:
            direct2.add(g)
            h = tuple(t[2][1][j] for j in (7,9,11))
            a, b, x = h
            H[h] += 1
            assert (a,b,x) == (p[7],p[9],X)
            a0 = t[2][0][9:12]
            xy = ray(t[2],10), d
            assert xy == (X,Y)
            assert t[3][0][9] == x ^ b ^ a == t[2][0][8] ^ xy[0]
            assert t[4][1][9] == t[3][0][9]
            for j in range(2,8):
                v = ray(t[j],12-j), ray(t[j],13-j)
                keep[j-2].add(v)
                assert v == xy
            out = dict(a0=a0,a1=a0+xy,ray=xy,q9=t[3][0][9],yref=(Y,a))
            for k, v in out.items():
                pair[k,h][v] += 1
    assert len(all0) == len(augmented) == 16384
    assert {t:len(z) for t,z in exterior.items()} == {2:8192,3:8192,4:16384}
    assert len(direct2)==8192 and len(count)==8 and set(count.values())=={2048}
    assert len(H)==8 and set(H.values())=={1024} and all(len(k)==4 for k in keep)
    assert all(v[0]==v[1] and len(v[0])==8192 for v in e.values())
    assert sorted(marks.values())==[4096]*4
    assert split[0]==split[1] and sorted(split[0].values())==[2048]*4
    for v in product(range(2),repeat=3):
        assert len(pair["a0",v])==4 and len(pair["a1",v])==8
    i,j,k,m = (0,0,0),(1,0,0),(0,1,0),(0,0,1)
    for a in ["a0","a1","ray"]:
        assert pair[a,i]==pair[a,j]
    assert pair["q9",i]=={0:1024} and pair["q9",j]=={1:1024}
    assert pair["a0",k]!=pair["a0",i] and pair["ray",i]!=pair["ray",m]
    assert pair["yref",i]!=pair["yref",j]
    assert pair["a0",k]==pair["a0",m] and pair["a1",k]!=pair["a1",m]

    # Shortest raw readouts of the three bits using all 22 exterior slots.
    names=[r+str(j) for r in ("q","p") for j in range(1,12)]
    witnesses={}
    for label,z in zip(("w","Y","p2"),rhs):
        for n in (1,2,3):
            ways=[[names[i] for i in idx] for idx in combinations(range(22),n)
                  if reduce(int.__xor__,(probe[i] for i in idx),0)==z]
            if ways:
                witnesses[label] = ways
                break
    assert [len(witnesses[k][0]) for k in ("w","Y","p2")] == [3,3,2]
    return dict(V=len(all0), direct=len(direct2), failures=sum(v for k,v in count.items() if k[0]),
                all_H={''.join(map(str,x)):H[x] for x in sorted(H)},
                H000_H100_future_counts=[dict(pair['q9',key]) for key in (i,j)],
                exterior={t:len(v) for t,v in exterior.items()},
                equal_joint_exterior_2_3=list(e.keys()), minimum_exterior_4=witnesses,
                equal_w_D11_hist_given_p2=sorted(split[0].values()),
                joint_w_D11_11_given_Y=[marks[y,1,1] for y in range(2)],
                possible_V_per_Y=sum(marks[0,w,d] for w,d in product(range(2),repeat=2)),
                extended_exterior_types=len(augmented),
                transported_pair_types=list(map(len,keep)))


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Assertions required.")
    print(json.dumps(test(),sort_keys=True,indent=2))
