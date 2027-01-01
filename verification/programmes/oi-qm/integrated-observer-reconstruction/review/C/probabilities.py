"""Integer reconstruction of one-bit mixtures and independent archive checks."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb

# Pair index is 2*u + v. Color is u+v, corresponding to raw digit 5-u-v.
color = [0, 1, 1, 2]
N = 240
events = [{z for z in range(4) if k >> z & 1} for k in range(16)]


def mixtures(common, target, x):
    # 240 equally weighted public rows. Each row transmits only one bit.
    trit, binary = Counter(), Counter()
    for ticket, sign, private in product(range(60), range(2), range(2)):
        J = (int(ticket >= 23) + int(ticket >= 37)) if common else ticket // 20
        alphabet = [k for k in range(3) if k != J]
        d = color[x]
        if J != d:
            bit = alphabet.index(d)
        elif J == 1:
            bit = (x//2) ^ sign
        else:
            extreme = common and (ticket if J == 0 else 59-ticket) >= 14
            bit = alphabet.index(2-J if extreme else 1)
        assert bit in (0,1)
        # Decoder has no x or true mask, only the coins and the bit.
        D = alphabet[bit]
        trit[D] += 1
        if J == 1:
            z = 1 + (bit ^ sign)
        elif D == 1:
            z = 1 + private
        else:
            z = 3*(D//2)
        for k, event in enumerate(events):
            # Partition events by whether the trit suffices to decide them.
            answer = [0,1,3][D] in event if ((1 in event) == (2 in event)) else z in event
            binary[k] += answer
    correct = [N * target[x ^ y] // 20 for y in range(4)]
    true = [correct[0], correct[1]+correct[2], correct[3]]
    trit_tv = Fraction(sum(abs(true[j]-trit[j]) for j in range(3)), 2*N)
    ev_tv = max(Fraction(abs(binary[k]-sum(correct[i] for i in e)), N)
                for k, e in enumerate(events))
    return trit_tv, ev_tv


for common, weights, rival in [(False, [14,3,3,0], [10,5,5,0]),
                               (True, [17,0,0,3], [10,0,0,10])]:
    trit, binary = zip(*(mixtures(common, weights, x) for x in range(4)))
    # Disjoint-event trace budget, three labels 00,01,11, then all four.
    lower = Fraction(3*weights[0]+weights[3]-40, 60)
    joint = Fraction(sum(abs(i-j) for i,j in zip(weights,rival)),40)
    assert lower == max(trit)
    assert joint == Fraction(4*weights[0]-40,80)
    if common:
        assert max(binary) == lower
    print("Masks", weights, "trit", lower, "joint", joint,
          "binary menu" if common else "binary menu outside claim",
          max(binary))


def distance(n, reused):
    # TV = 1 - overlap of the two mask laws.
    d = 2**n
    if reused:
        overlap = sum(min(Fraction(v,20), Fraction(1,d)) for v in (3,17))
    else:
        overlap = sum(comb(n,k) * min(Fraction(3**k * 17**(n-k),20**n), Fraction(1,d))
                      for k in range(n+1))
    return 1-overlap


for n in (1,2,10,20,100):
    both = (distance(n,False), distance(n,True))
    if n == 100:
        assert both[0] > Fraction(999919833,10**9)
    print("n", n, "independent and reused TV times 10^12 floored",
          *(v*10**12//1 for v in both))

# Check correct masses for all deterministic one-bit codes on one pair.
# Then check the sharp parity loss on two pairs.
for encoder in product(range(2), repeat=4):
    for decoder in product(range(4), repeat=2):
        assert sum(x == decoder[encoder[x]] for x in range(4)) <= 2
for law in [(289,51,51,9), (340,0,0,60), (1,3,195,201), (100,100,100,100)]:
    true = []
    for x in range(16):
        row = Counter()
        for k,w in enumerate(law):
            row[x ^ (3*(k%2)+12*(k//2))] += w
        true.append(row)
    for y in range(16):
        assert sum(r[y] for r in true) == 400
    delta = sum(max(w-100,0) for w in law)
    relation = [[y for y in range(16) if row[y] > 100] for row in true]
    assert all(sum(y in r for r in relation) == len(relation[0]) for y in range(16))
    assert all(sum(row[y]-100 for y in r) == delta for row,r in zip(true, relation))
print("One-bit deterministic codes", 16**2, "two-pair archive laws", 4)

# Clip-and-select simulator, two pairs, two candidate indices including zero.
# S=2 clips the heavy atom. On two rejections select candidate zero.
w = [289,51,51,9]
accept = [min(200,i) for i in w]
a = Fraction(sum(accept),400)
fail = (1-a/2)**2
for x in range(4):
    sample = Counter()
    for i,j in product(range(4), repeat=2):
        first, second = x^i, x^j
        sample[first] += accept[first]*200 + (200-accept[first])*(200-accept[second])
        sample[second] += (200-accept[first])*accept[second]
    total = 16 * 200**2
    assert sum(sample.values()) == total
    error = sum(abs(Fraction(sample[i],total)-Fraction(w[i],400)) for i in range(4))/2
    assert 1-a <= error <= 1-a+fail
print("Two-pair, K=8, clipping loss", 1-a, "all fail", fail, "TV", error)

# Remote-setting attack on PRICE, with actual absolute difference fixed.
# Order W=0 then W=1, within each stratum UV in order 00,01,10,11.
X0 = (34,14,0,2, 34,0,14,2)
Z0 = (68,11,11,0, 0,3,3,4)
X16 = (32,18,0,0, 32,0,18,0)
Z16 = (72,9,9,0, 0,1,1,8)
Z36 = (81,0,0,9, 1,0,0,9)
X100 = (0,50,0,0, 0,0,50,0)
vertices = [(0,X0,Z0), (16,X16,Z16), (36,X16,Z36), (100,X100,Z36)]
truth = [[81,9,1,9], [81,9,1,9], [50,0,32,18], [32,18,50,0]]


def marg(row, i):
    return [sum(row[j] for j in range(8) if 2*(j//4) + (j>>i & 1) == k)
            for k in range(4)]


def flag(row):
    return sum(row[k] for k in (1,2,5,6))


checked = {}
for (l,x,z), (h,X,Z) in zip(vertices, vertices[1:]):
    for delta in range(l,h+1):
        t = Fraction(delta-l,h-l)
        u,v = [[a*(1-t)+b*t for a,b in zip(first,second)]
               for first,second in [(x,X),(z,Z)]]
        assert min(u+v) >= 0 and sum(u) == sum(v) == 100
        assert flag(u)-flag(v) == delta
        outputs = [marg(row,i) for row in [v,u] for i in [1,0]]
        tv = max(sum(abs(a-b) for a,b in zip(f,g))/2 for f,g in zip(outputs,truth))
        checked[delta] = tv
        assert tv == max(0,Fraction(16-delta,4),Fraction(delta-36,2))
assert set(checked) == set(range(101))
print("Fixed shift in percentage points", list(range(0,101,20)),
      "minimax TV", [int(checked[t]) for t in range(0,101,20)], "all integer shifts verified")
