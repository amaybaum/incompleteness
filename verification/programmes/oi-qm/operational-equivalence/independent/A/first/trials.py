"""Exact A diagnostics. Run python3 -B trials.py with assertions enabled."""
import json
from collections import Counter
from rows import (N, I, X, Y, FREE, C, step, advance, ray, pair, swap, basis,
                  contains, label, load)

assert __debug__
out = {}


def pick(r, sites):
    return tuple(r[j] for s in sites for j in (s, N+s))


def diff(rows, d):
    return sum(1 << j for j, v in enumerate(rows) if (v & d).bit_count() % 2)


def sitezero(s, q, p):
    return load(load(s, 0, q), N, p)


def word(s):
    return ''.join(map(str, s))


def hist(counter):
    return dict(sorted(counter.items()))


# Unrestricted coefficient calculations including all auxiliary directions.
ts = [advance(I, t) for t in range(13)]
assert ts[12] == I and I not in ts[1:12]
for r in ts:
    assert all(pair(r[i], r[j]) == pair(I[i], I[j]) for i in range(24) for j in range(24))
    assert all(ray(step(r), j) == ray(r, j+1) for j in range(N))
assert all(pair(I[j], s) == 0 for j in C for s in (X, Y, *(I[k] for k in C)))
assert pair(X, Y) == 1
assert pair(ray(I, 9), ray(I, 10)) == pair(ray(I, 6), ray(I, 7)) == 1
assert all((ray(r, -t) & FREE, ray(r, 1-t) & FREE) == (X, Y) for t, r in enumerate(ts))

# Arbitrary replacement of BOTH source slots on every tick 2..5.
# High directions are fresh symbols. These are stress tests, not free gates.
r = ts[2]
for t in range(2, 6):
    r = step(sitezero(r, 1 << (24+2*t), 1 << (25+2*t)))
    if t+1 in (3, 6):
        block = (8, 9, 10) if t == 2 else (5, 6, 7)
        assert pick(r, block) == pick(ts[t+1], block)

# Cardinalities and possible recoveries for all simultaneous port masks.
def access(rows):
    h = basis([s & FREE for s in rows])
    return ''.join(k for k, v in (('X', X), ('Y', Y)) if contains(h, v)) or '-'


reports = {}
for block in ((8, 9, 10), (5, 6, 7), (0, 1, 2, 3, 4, 8, 9, 10, 11)):
    r = pick(ts[6], block)
    reports[str(block)] = [len(basis([s & FREE for s in r])), access(r)]
masks = [access(pick(ts[6], [j for j in range(N) if n & I[j]])) for n in range(1 << N)]
assert all(not ('X' in a and 'Y' in b) for a, b in zip(masks, reversed(masks)))
out['t6_rank_and_access'] = reports
out['complete_complement_counts'] = hist(Counter(a+' / '+b for a, b in zip(masks, reversed(masks))))
dx, dy = X ^ I[13], Y ^ I[11]
assert swap(ray(ts[6], 7)) == dx and swap(ray(ts[6], 6)) == dy
assert diff(ts[6], dx) == I[6] ^ I[19] and diff(ts[6], dy) == I[5] ^ I[18]
assert all(not (d & ~FREE) for d in (dx, dy))
out['moving_flips'] = {str(t): [label(diff(ts[t], d)) for d in (dx, dy)] for t in (0, 2, 3, 6)}
assert all(access(pick(ts[t], (i,))) == '-' for t in range(3, 11) for i in range(N))
assert all(access(pick(ts[t], (i,))) == '-' for t in range(3, 13) for i in range(1, N))
# Handling the mark at 3 and at 6.
for j in range(24):
    e = tuple(int(i == j) for i in range(24))
    d = advance(e, 3)
    assert (ray(d, 6), ray(d, 7)) == (int(j in (9, 20)), int(j in (10, 21)))
assert ts[7][5] == ts[6][4] ^ ray(ts[6], 6)
assert (ts[6][4] & FREE) == (ts[6][17] & FREE)
assert all(not (s & X) for s in pick(ts[7], (5, 6, 7)))
assert all(not (s & Y) for s in ts[7][5:8])
assert [j for j in (5,6,7) if ts[7][j+N] & Y] == [5,7]
# Check sensitivity to one independent change at q0(2), after tick-2 commitment.
rr = list(ts[2])
rr[0] ^= 1 << 24
rt = advance(tuple(rr), 5)
assert rt[5] ^ ts[7][5] == 1 << 24
assert ray(rt, 5) == ray(ts[7], 5)
out['action_rows_before_and_after'] = [label(row & FREE) for row in [ts[6][4], ts[6][17],
                                                                  ts[6][6], ts[7][5], ts[7][16]]]

# Tick-2 descriptions and later visits to sites 9..11. Dimensions on stock.
def rank(rs, mask=FREE):
    return len(basis([v & mask for v in rs]))


def exterior(r):
    return r[1:12]+r[13:24]


assert rank(exterior(ts[2])) == 13
assert rank(ts[2][1:12]) == 11
assert rank(ts[2][1:12] + (X, Y)) == 13
arrival = [ts[2][j] for j in (9, 10, 11)]
for k in ('A0', 'A1'):
    a = arrival if k == 'A0' else arrival+[X, Y]
    ranks = []
    for t in range(2, 13):
        if t > 2:
            a = a + list(ts[t][9:12])
        ranks.append(rank(a))
    out[k+'_cumulative_ranks_t2_to_t12'] = ranks
    assert ranks[-1] == 13

# Structured precursor test. Supply only ten affine equations at -1.
# At 0 all but q1 of the initial restrictions now hold, w=q1.
F14 = FREE | I[1]
prior = list(I)
prior[11] = 0
for j in range(2, 11):
    prior[N+j] = prior[j-1] ^ prior[j+1]
prepared = step(tuple(prior))
assert rank(prepared, (1 << 24)-1) == 14
assert all((v != 0) == bool(F14 & I[j]) for j,v in enumerate(prepared))
dw = I[1] ^ I[11] ^ I[12] ^ I[14] ^ I[22]
assert diff(ts[2], dw) == I[12] and diff(ts[3], dw) == I[0]
assert diff(ts[4], dw) == I[1] ^ I[11] ^ I[12]
assert (ts[4][1] ^ ts[4][5] ^ ts[4][9]) & F14 == I[1]
assert rank([ts[4][j] for j in (1,5,9)], F14) == 3
assert rank([ts[2][j] for j in (11,14,16)] + [I[1]], F14) == 4
assert (ts[4][1] ^ ts[2][11] ^ ts[2][14] ^ ts[2][16]) & F14 == I[1]
assert all(not contains(basis([k & F14 for k in pick(ts[t], [j])]), I[1])
           for j in range(N) for t in range(2, 12))
out['structured_exterior_ranks_t2_t3_t4'] = [rank(exterior(ts[t]), F14) for t in (2,3,4)]
assert out['structured_exterior_ranks_t2_t3_t4'] == [13,13,14]

# Whole trials by actual bit iteration, independently checking the row results.
# Duplicated partitions are diagnostics, not repeated runs in the same installation.
def inputs(n):
    return (n & 1,) + ((n >> 1) & 1,) + (0,)*9 + tuple((n >> j) & 1 for j in range(2,14)) + (0,)


counts = {k: Counter() for k in ('structured_wXY_D6D7', 'direct_XY_D6D7',
                                 'direct_X_q5at7', 'erased_X_q5at7', 'no_input_D6D7',
                                 'late_direct_w_q1at4', 'absent_aux_D6D7')}
hists = {k: Counter() for k in ('000','100','010','001')}
prior_count = 0
for n in range(1 << 14):
    s = inputs(n)
    x, y, w = s[0], s[12], s[1]
    r2 = advance(s, 2)
    r3 = step(r2)
    r4 = step(r3)
    r6 = advance(r4, 2)
    report = word((ray(r6, 6), ray(r6, 7)))
    assert report == word((x,y^w))
    assert r4[1] ^ r4[5] ^ r4[9] == w
    counts['structured_wXY_D6D7'][word((w,x,y))+' '+report] += 1
    if r2[11] == r2[14] == r2[16] == 0:
        counts['late_direct_w_q1at4'][word((w,r4[1]))] += 1
    if w:
        continue
    prior_count += 1
    assert word((ray(r3, 9),ray(r3, 10))) == report
    assert r2[23] == x
    counts['direct_XY_D6D7'][word((x,y))+' '+report] += 1
    counts['direct_X_q5at7'][word((x,step(r6)[5]))] += 1
    erased = load(r6, 17, r6[6])
    assert ray(step(erased), 5) == 0
    counts['erased_X_q5at7'][word((x,step(erased)[5]))] += 1
    if x == y == 0:
        counts['no_input_D6D7'][report] += 1
    lost = advance(load(s, 11, 0), 6)
    counts['absent_aux_D6D7'][word((ray(lost, 6),ray(lost, 7)))] += 1
    assert ray(lost,6) == x and ray(lost,7) == y
    h = word((r2[19],r2[21],r2[23]))
    if h in hists:
        a0 = word(r2[9:12])
        hists[h][a0+' '+report+' '+str(r3[9])] += 1
    for q in range(2):
        for p in range(2):
            post = step(sitezero(r2, q, p))
            assert pick(post, (8,9,10)) == pick(r3, (8,9,10))
            assert pick(advance(post, 3), (5,6,7)) == pick(r6, (5,6,7))
assert prior_count == 8192
assert all(sum(c.values()) == 1024 for c in hists.values())
assert all(v == 128 for c in hists.values() for v in c.values())
for key,c in hists.items():
    a,b,x = map(int, key)
    assert all(int(k[1]) == (x^b) and int(k[4]) == x and int(k[-1]) == (x^a^b) for k in c)
assert all(v == 2048 for v in counts['direct_X_q5at7'].values())
assert counts['direct_X_q5at7'] == counts['erased_X_q5at7']
assert counts['late_direct_w_q1at4'] == {'00':1024, '11':1024}
out.update({k: hist(c) for k,c in counts.items()})
out['diagnostic_abx_A0_D6D7_q9at3'] = {k: hist(c) for k,c in hists.items()}
out['postcut_unchanged_both_blocks'] = 4*prior_count
print(json.dumps(out, indent=2, sort_keys=True))
