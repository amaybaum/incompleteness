"""Exhaustive finite attacks on selection, conditional delivery and comparison."""
import json
from itertools import product

assert __debug__
# Index x*4+y*2+j on one slice, plus 8*z for one extra independent bit.
def bit(n, i):
    return (n >> i) & 1

def pack(bits):
    return sum(v << i for i,v in enumerate(bits))

def cube(d):
    return {pack((i & m).bit_count() % 2 ^ c for i in range(1<<d))
            for c in range(2) for m in range(1<<d)}

X, Y, J = [pack(bit(i,j) for i in range(8)) for j in (2,1,0)]
Z = 255
target = (X & (Z ^ J)) | (Y & J)
def count(m):
    return ((m & (J ^ Z)).bit_count(), (m & J).bit_count())

def hits(m):
    return count(Z ^ target ^ m)

result = {}
rows = cube(3)
cross = {hits(m) for m in rows}
assert cross == {(4,2),(0,2),(2,4),(2,0),(2,2)}
result["direct_per_4"] = sorted(cross)

# Enumerate all two-channel linear/affine encodings and fixed Boolean decoders.
got = set()
for a,b in product(rows, repeat=2):
    for mask in range(16):
        decoded = pack(bit(mask,2*bit(a,i)+bit(b,i)) for i in range(8))
        got.add(hits(decoded))
assert max(a+b for a,b in got) == 6 and (3,3) in got
assert hits(X & Y) == (3,3)
assert hits(X | (J & Y)) == (4,3)
assert count(Z ^ X ^ Y) == (2,2)
votes = (X,X ^ J,Y,Z ^ Y ^ J)
majority = pack(int(sum(bit(v,i) for v in votes)>2) for i in range(8))
assert hits(majority) == (4,4)
assert hits(X ^ ((X ^ (X ^ J)) & (X ^ Y))) == (4,4)
result["two_channels_per_4"] = sorted(got)
result["decoders_checked"] = len(rows)**2*16

# In the 16-point cube choose ANY success subset. Grant all affine effects.
# A success is certified iff a witness covers that sample and misses all
# opposite successes, regardless of its behaviour on failures.
two = target * 257
rails = cube(4)
def coverage(opp):
    reach = 0
    for event in rails:
        if not event & opp:
            reach |= event
    return reach

legal = 0
one_or_more = set()
for s in range(1<<16):
    yes,no = s & two, s & ~two
    if (yes & ~coverage(no)) or (no & ~coverage(yes)):
        continue
    legal += 1
    a,b = count(s)
    c,d = count(s>>8)
    assert min(a+c,b+d) <= 4
    # Stronger challenge. In this fixed success pattern, can changing
    # the weights of the slices make both branches above chance?
    assert max(a,c) <= 2 or max(b,d) <= 2
    one_or_more.add((a+c,b+d))
result["exclusive_patterns_of_65536"] = legal
result["exclusive_per_8"] = sorted(one_or_more)

# Two independent draws, same command. R_j can be any decoder of XYj,
# including timeout 2. Compare using only the XOR of the two words XYj.
# Group required comparisons by that XOR. An optimal deterministic common
# comparator minimizes the number of pair errors in every group.
cases = 0
best = {}
for r in product(range(3), repeat=8):
    cases += 1
    good = [i for i in range(8) if r[i] == bit(target,i)]
    excess = max(0,len(good)-6)
    conflicts = [[0,0] for _ in range(4)]
    for j,i,k in product(range(2),range(4),range(4)):
        a,b = r[2*i+j],r[2*k+j]
        if a!=2 and b!=2:
            conflicts[i^k][a^b] += 1
    errors = sum(map(min, conflicts))
    allowed = "optional" if 2 in r else "required"
    lower = 4*excess if allowed == "optional" else 2*excess*(4-excess)
    assert errors >= lower
    key = f"{allowed} u={excess}/4"
    best[key] = min(best.get(key,99),errors)
assert best["required u=1/4"]==6 and best["required u=2/4"]==8
assert best["optional u=1/4"]==4
result["comparison_certificates_per_16"] = best
result["comparison_rules"] = cases

# Show that adding a variable-difference output rail defeats the direct rule.
# Removing X's sensitivity on one command alone is impossible under a
# common slope. An unchanged one-bit reading of X under both commands
# does hit all X requests while ignoring Y.
assert all((len({bit(m,i) for i in range(0,8,2)}) ==
            len({bit(m,i) for i in range(1,8,2)})) for m in rows)
assert hits(X) == (4,2)
print(json.dumps(result,sort_keys=True,indent=2))
