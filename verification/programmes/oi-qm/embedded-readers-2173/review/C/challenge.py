"""Independent checks for #2175 C. Use python3 -IB challenge.py PATH.
PATH contains C/ and common/. No author code is executed.
"""
import ast
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
import json
from pathlib import Path
import re
import sys

assert __debug__
BASE = Path(sys.argv[1])
book = (BASE / 'C/depth/ReadersService.lean').read_text(encoding='utf8')
survey = (BASE / 'C/depth/SURVEY.txt').read_text(encoding='utf8')
notes = (BASE / 'C/first/RESULTS.txt').read_text(encoding='utf8')
joint = json.loads((BASE / 'common/joint/additions.json').read_text())
BITS = list(product(range(2), repeat=2))
WORDS = list(product(range(3), range(2), range(2), (1, -1)))


def commands(k):
    raw = book.split('def pulses%d : List Nat := [' % k)[1].split(']')[0]
    entries = [row.split('--')[0].strip() for row in raw.splitlines()]
    rows = ''.join(entries).split(',')
    assert len(rows) == 57
    events = []
    for t, row in enumerate(rows, 6):
        if row != '0':
            for term in row.split('+'):
                i, v = map(int, re.fullmatch(r'emit (\d+) (\d+)', term.strip()).groups())
                events.append((t, i-16, v-8 if v >= 4 else v))
    assert sorted([t+4*(t >= 24), z, d] for t, z, d in events) == sorted(joint[k])
    return events


TABLES = [commands(k) for k in range(3)]
TABLES.append([(int(t), w, v) for t, row in re.findall(r'^(\d+) (\{.*?\})$', notes, re.M)
               for w, v in ast.literal_eval(row).items()])
assert list(map(len, TABLES)) == [99, 108, 104, 51]


def pt(w, j=0, i=0):
    return (w*4 + j%4)*4 + i%4


@lru_cache(None)
def neighbors(p):
    w, r = divmod(p, 16)
    j, i = divmod(r, 4)
    return (pt(w+1, j, i), pt(w-1, j, i), pt(w, j+1, i), pt(w, j-1, i),
            pt(w, j, i+1), pt(w, j, i-1))


def q(now, p):
    return (1 + sum(now.get(f, 3) for f in neighbors(p))) // 3


def advance(old, now, additions):
    # Gather every affected output and evaluate the raw six digit rule.
    affected = old.keys() | additions.keys()
    for p in now:
        affected.update(neighbors(p))
    out = {}
    for p in affected:
        v = (q(now, p) - old.get(p, 3) + additions.get(p, 0)) % 8
        if v != 3:
            out[p] = v
    return out


def row_add(dr, epoch, word, held=False):
    k, a, b, s = word
    changes = [(-4, z, 1) for z in [-4, -2, 2, 4]]
    changes += [(-3, -3, 1-a), (-3, 3, 1-b)]
    changes += [(0, z, v) for z, v in [(-4, 1), (-2, -1), (2, 1), (4, -1)]]
    if k is not None:
        changes += joint[k] if held else TABLES[k]
    for t, w, d in changes:
        for j in range(4):
            dr[t+epoch][pt(s*w, j, -j)] += d * (-1)**j


def run(dr, last, edits=None, start=-4, x=None, y=None):
    h = {start-2: x or {}, start-1: y or {}}
    for t in range(start, last+1):
        h[t] = advance(h[t-2], h[t-1], dr[t])
        for p, v in (edits or {}).get(t, {}).items():
            if v == 3:
                h[t].pop(p, None)
            else:
                h[t][p] = v
    return h


def read(h, t, w):
    return h[t].get(pt(w), 3)


def proof_cases():
    runs = {}
    for word in WORDS + [(k, a, b, s) for k, (a, b), s in product((3, None), BITS, (1, -1))]:
        k, a, b, s = word
        d = defaultdict(Counter)
        row_add(d, 0, word)
        h = run(d, 92)
        runs[word] = d, h
        assert read(h, 4, 0) == 4-a and read(h, 4, s*6) == 4-b
        if k is not None and k < 3:
            f = (a, b, a^b)[k]
            for t, w, v in [(9, 1, 3-a), (9, 3, 4-b), (21, 1, 3+f), (22, 2, 3+f),
                            (24, 2, 3-f), (31, 3, 3+f)]:
                assert read(h, t, s*w) == v
            D = (1, 1-b*(1-a), 1-b)[k]
            E = (b, 1-a, 1-a*(1-b))[k]
            for t, expected in [(8, {-2: -a, 6: -b}), (9, {1: -a, 3: 1-b}),
                                (22, {-2: a, 0: -D, 2: f, 4: -E, 6: b}), (23, {1: -f})]:
                assert h[t] == {pt(w*s, j, -j): 3+r*(-1)**j for w, r in expected.items()
                                if r for j in range(4)}, (word, t)
            free, bound = 61, 68
        else:
            free, bound = (19, 26) if k == 3 else (5, 12)
            if k == 3:
                assert [read(h, t, s) for t in (7, 9, 11)] == [3+a, 4-a*(1-b), 4-b]
                assert read(h, 12, 2*s) == 3+(a^b)
        for t, row in h.items():
            if t >= free+6:
                assert row == {p+32*s: v for p, v in h[t-6].items()}
            for p, v in row.items():
                w, r = divmod(p, 16)
                j, i = divmod(r, 4)
                assert (i+j)%4 == 0 and (t+w)%2 == 0
                assert v == 3+(-1)**j*(read(h, t, w)-3) and 0 <= v <= 6
                assert (3*(s*w if t >= free else abs(w)) - t >= -bound and
                        3*abs(w)-t <= 16)
                if bound == 68:
                    if 3*abs(w)-t == 16:
                        assert t == -4 and read(h, t, w) == 4
                    if 3*abs(w)-t == -68 and t == 86:
                        assert read(h, t, w) == 2
    print('Nominal words including first and ordinary, shift and support', len(runs))
    return runs


def cadence():
    lines = next(line for line in survey.splitlines() if line.startswith('gap,first'))
    failures = ast.literal_eval('[' + lines.split('[', 1)[1])
    assert [g for g, *_ in failures] == list(range(2, 90, 2))
    count = 0
    for gap, i, j, x, y in failures:
        for step in [gap] + ([gap//2] if gap % 4 == 2 else []):
            d = defaultdict(Counter)
            for epoch in range(0, gap+36, step):
                w = i if epoch == 0 else j if epoch == gap else 0 if epoch % gap == 0 else 23
                row_add(d, epoch, WORDS[w])
            h = run(d, gap+31)
            targets = []
            actual = []
            for idx, t in [(i, 31), (j, gap+31)]:
                k, a, b, s = WORDS[idx]
                targets.append(3+(a, b, a^b)[k])
                actual.append(read(h, t, s*3))
            assert actual == [x, y] and targets != actual
            count += 1
    print('Excluded uniform spacings with full intervening scripts', count)


def repairs(runs):
    for k in range(4):
        costs = Counter()
        for t, w, value in TABLES[k]:
            for j in range(4):
                p, v = pt(w, j, -j), value*(-1)**j
                options = set()
                for a, b in BITS:
                    d, h = runs[k, a, b, 1]
                    omitted = d[t].copy()
                    del omitted[p]
                    bad = advance(h[t-2], h[t-1], omitted)
                    assert (bad.get(p, 3) - h[t].get(p, 3)) % 8 == -v % 8
                    nxt = d[t+1].copy()
                    fixes = tuple((q(h[t], r)-q(bad, r)) % 8 for r in neighbors(p))
                    for r, f in zip(neighbors(p), fixes):
                        nxt[r] += f
                    options.add(fixes)
                    restored = advance(h[t-1], bad, nxt)
                    assert restored == h[t+1]
                    last = d[t+2].copy()
                    last[p] -= v
                    assert advance(bad, restored, last) == h[t+2]
                costs[len(options)] += 1
        print('Correction vector counts for', k, [costs[n] for n in range(1, 5)])


def offers():
    # Enumerate exterior totals at three adjacent members. The fourth
    # is forced. A single interval checks feasibility of all four bonds.
    best = {}
    for p, q0, r in product(range(29), repeat=3):
        s = p+r-q0
        if s < 0 or s > 28:
            continue
        L = max(0, q0-14, q0-r, p-14)
        U = min(14, q0, q0-r+14, p)
        if L > U:
            continue
        bonds = min(((x, q0-x, r-q0+x, p-x) for x in range(L, U+1)),
                    key=lambda b: (sum(abs(y-6) for y in b), b))
        price = sum(abs(y-6) for y in bonds)
        # Representatives of (13 + axial sum) modulo three, in order.
        axial = (5, 6, 7)
        totals = (p, q0, r, s)
        fields = []
        for a in axial:
            pairs = (a, 12-a, a, 12-a)
            fields.append(tuple(((1+b+c)//3 - (13+b)//3) % 8 for b, c in zip(pairs, totals)))
        for mask in range(1, 8):
            effect = {fields[j] for j in range(3) if mask >> j & 1}
            if len(effect) > 1:
                continue
            x = effect.pop()
            for v in (-2, -1, 1, 2):
                add = tuple((a-b) % 8 for a, b in zip((v, -v, v, -v), x))
                score = (4-add.count(0), price, bonds, add)
                if (v, mask) not in best or score < best[v, mask]:
                    best[v, mask] = score
    assert len(best) == 28 and min(row[0] for row in best.values()) == 1
    assert all(best[v, m][0] == 1 for v in (-2, -1, 1, 2) for m in (1, 2, 4))
    return best


def surfaces(runs):
    best = offers()
    for k in range(3):
        for scope in [BITS] + [[pair] for pair in BITS]:
            target = defaultdict(dict)
            drive = defaultdict(Counter)
            n = 0
            for t, w, v in TABLES[k]:
                def residue(a, b):
                    h = runs[k, a, b, 1][1]
                    return (13+read(h, t-1, w-1)+read(h, t-1, w+1)) % 3
                mask = sum(1 << u for u in {residue(a, b) for a, b in scope})
                number, _, bonds, direct = best[v, mask]
                n += number
                for j, (x, e) in enumerate(zip(bonds, direct)):
                    i = (-j) % 4
                    p = pt(w, j, i)
                    p1, p2 = pt(w, j, i-1), pt(w, j+1, i)
                    a0, b0 = min(((y, x-y) for y in range(8) if 0 <= x-y < 8),
                                 key=lambda ab: (sum(z != 3 for z in ab),
                                                 sum(abs(z-3) for z in ab), ab))
                    if a0 != 3:
                        target[t-1][p1] = a0
                    if b0 != 3:
                        target[t-1][p2] = b0
                    if e:
                        drive[t][p] = e
            out = 0
            for t in range(5, 64):
                free = advance(target[t-2], target[t-1], {})
                for p in target[t].keys() | free.keys():
                    j, i = divmod(p%16, 4)
                    if (i+j)%4:
                        dv = (target[t].get(p, 3)-free.get(p, 3)) % 8
                        if dv:
                            drive[t][p] = dv
                            out += 1
            assert sum(len(row) for row in drive.values()) == n+out
            hit = [0]*3
            for a, b in scope:
                d = defaultdict(Counter, {t: e.copy() for t, e in drive.items()})
                row_add(d, 0, (None, a, b, 1))
                got = run(d, 68)
                ref = runs[k, a, b, 1][1]
                for t in got:
                    assert got[t] == ref[t] | target[t]
                if scope == BITS:
                    for u, v in BITS:
                        g = (u, v, u^v)[k]
                        alt = run(d, 31, {9: {pt(1): 3-u, pt(3): 4-v}}, 9, got[7], got[8])
                        for j, (t, w) in enumerate(((21, 1), (22, 2), (31, 3))):
                            hit[j] += read(alt, t, w) == 3+g
            if scope == BITS:
                print('Fixed program per setting, direct, exterior, exchange hits', k, n, out, hit)
            else:
                assert n == len(TABLES[k])
        print('With load access, one direct site per stripe on every load', k, n)


def causal(runs):
    changed = acted = modes = 0
    leaks = []
    for word in WORDS:
        k, a, b, s = word
        d, h = runs[word]
        for u, v in BITS:
            edit = {9: {pt(s): 3-u, pt(3*s): 4-v}}
            r = run(d, 31, edit, 9, h[7], h[8])
            f = (u, v, u^v)[k]
            assert [read(r, t, s*w) for t, w in [(21, 1), (22, 2), (24, 2), (31, 3)]] == [
                3+f, 3+f, 3-f, 3+f]
            clamp = {t: {pt(s): 3} for t in range(23, 32)}
            for g in (0, 1):
                c = run(d, 31, {21: {pt(s): 3+g}, **clamp}, 21, r[19], r[20])
                assert read(c, 22, s*2) == 3+g and read(c, 31, s*3) == 3+g
                for pin in (False, True):
                    extra = dict(clamp) if pin else {}
                    extra[24] = {**extra.get(24, {}), pt(2*s): 3-g}
                    z = run(d, 31, extra, 23, r[21], r[22])
                    if pin:
                        changed += any(z[24].get(p, 3) != r[24].get(p, 3)
                                       for p in z[24].keys() | r[24].keys() if p != pt(2*s))
                    acted += read(z, 31, s*3) == 3+g
                    modes += 1
            if s == 1 and (u, v) != (a, b):
                # Try a stronger requirement outside the nominal reuse theorem.
                new = defaultdict(Counter, {t: row.copy() for t, row in d.items()})
                row_add(new, 45, word)
                row_add(new, 90, word)
                h2 = run(new, 121, edit, 9, h[7], h[8])
                expected = 3 + (a, b, a^b)[k]
                if read(h2, 121, 3) != expected:
                    leaks.append((k, a, b, u, v, read(h2, 76, 3), read(h2, 121, 3), expected))
    print('Forward clamp from 23, extra changed contexts at 24, actions, trials', changed, acted, modes)
    print('Third-action misses after a changed first record at cadence 45', len(leaks), '/36', leaks[:1])


def prior_control():
    for s in (1, -1):
        table = []
        for a, b in BITS:
            d = defaultdict(Counter)
            row_add(d, 0, (None, a, b, s))
            row_add(d, 48, (None, 0, 0, 1))
            h = run(d, 52, x={pt(0, 2, 2): 2})
            table.append(tuple(read(h, t, 0) for t in (4, 14, 52)))
        print('One initial change, orientation, O4 O14 O52 in load order', s, table)


def joint_checks():
    count = 0
    for s in (1, -1):
        init = {pt(w*s, j, -j): 3+v*(-1)**j for j in range(4)
                for w, v in ((16, -1), (20, 2))}
        free = advance({}, init, {})
        assert len(free) == 8
        for k in range(3):
            rows = []
            for a, b in BITS:
                f = (a, b, a^b)[k]
                d = defaultdict(Counter)
                row_add(d, 0, (k, a, b, s), held=True)
                h = run(d, 179, x=init)
                assert read(h, 35, s*3) == 3+f
                for t in (158, 178):
                    assert read(h, t, s*16) == (2, 4, 3, 1)[2*a+b]
                    assert read(h, t+1, s*17) == 3+(a^b)
                # Explicit transverse exchange at both ends of the seam.
                ref = defaultdict(Counter)
                row_add(ref, 0, (None, 1-a, 1-b, s))
                alt = run(ref, 6, x={p: 6-v for p, v in init.items()})
                for t in (65, 66):
                    target = {}
                    for p, digit in alt[t-60].items():
                        w, z = divmod(p, 16)
                        j, i = divmod(z, 4)
                        target[pt(w, j-1, i+1)] = digit
                    assert h[t] == target
                count += 1
                # Supply only the older setup at -6 and leave -5 to evolve.
                r = run(d, 159, x=init, y=free)
                assert read(r, 35, s*3) == 3+f
                rows.append((read(r, 158, s*16), read(r, 159, s*17)))
                if (s, k, a, b) == (1, 1, 0, 0):
                    edit = {9: {pt(1): 3, pt(3): 3}}
                    alt = run(d, 158, edit, 9, h[7], h[8])
                    print('Joint 00 replaced by 01 at 9 for setting b, action and archive',
                          read(alt, 35, 3), read(alt, 158, 16))
            assert rows == [(2, 3), (3, 2), (3, 4), (2, 2)]
    print('Held seams and nominal records', count, 'with free -5, 158 and 159', rows)


def seams(runs):
    # Whenever two current nonblank cells can feed the same rounding,
    # check that superposing before and after the rounding agrees.
    for mode, gap, lo, hi in [('first', 48, -6, 32), ('depth', 90, -6, 68)]:
        words = [w for w in runs if (w[0] in (None, 3)) == (mode == 'first')]
        touched = 0
        for a in words:
            for b in words:
                for u in range(lo, hi+1):
                    t = gap+u
                    if mode == 'depth' and u != -4:
                        continue  # Only onset can saturate the gap bound.
                    x = runs[a][1][t]
                    y = runs[b][1][u]
                    assert x.keys().isdisjoint(y)
                    z = x | y
                    left = {n for p in x for n in neighbors(p)}
                    right = {n for p in y for n in neighbors(p)}
                    for p in left & right:
                        assert q(z, p)+6 == q(x, p)+q(y, p)
                        touched += 1
        print('Seam pairs, shared rounding sites', mode, len(words)**2, touched)
    # Gap 43 isolates the middle launch. Repeating the first word as
    # third requires just 24 distinct same-sector tests, each 24-fold.
    hits = 0
    for w in WORDS:
        k, a, b, s = w
        d = defaultdict(Counter)
        row_add(d, 0, w)
        row_add(d, 43, WORDS[23])
        row_add(d, 86, w)
        h = run(d, 117)
        f = (a, b, a^b)[k]
        hits += all(read(h, t+86, s*z) == v for t, z, v in
                    [(4, 0, 4-a), (4, 6, 4-b), (9, 1, 3-a), (9, 3, 4-b),
                     (21, 1, 3+f), (22, 2, 3+f), (24, 2, 3-f), (31, 3, 3+f)])
    print('At spacing 43, complete triples by parity', hits*24, '/576')


def even_gap(runs):
    good = Counter()
    for first, second in product(WORDS, repeat=2):
        k, a, b, s = second
        f = (a, b, a^b)[k]
        drive, rows = runs[first]
        d = defaultdict(Counter, {t: row.copy() for t, row in drive.items()})
        row_add(d, 48, second)
        h = run(d, 79, start=44, x=rows[42], y=rows[43])
        origin = read(h, 52, 0) == 4-a
        action = read(h, 79, s*3) == 3+f
        good['origin'] += origin
        good['action'] += action
        good['full'] += origin and action and all(read(h, t+48, s*z) == v for t, z, v in
            [(4, 6, 4-b), (9, 1, 3-a), (9, 3, 4-b), (21, 1, 3+f), (22, 2, 3+f), (24, 2, 3-f)])
    print('At spacing 48, second origin, action and full', good['origin'], good['action'], good['full'])


def clocked(runs):
    # All 24 words once in an order that mixes settings and orientations.
    jobs = [(45*n, WORDS[(7*n+5)%24]) for n in range(24)]
    d = defaultdict(Counter)
    for epoch, word in jobs:
        row_add(d, epoch, word)

    def markers(t):
        out = {}
        for epoch, _ in jobs:
            for u, delta in ((-2, -1), (0, 2), (2, -2), (4, 1)):
                w, rem = divmod(t-epoch-21-u, 3)
                if rem == 0:
                    for j in range(4):
                        p = pt(w, j, 2-j)
                        assert p not in out
                        out[p] = 3 + delta*(-1)**((w+j)%2)
        return out

    old, now = markers(-6), markers(-5)
    last = jobs[-1][0] + 68
    for t in range(-4, last+1):
        old, now = now, advance(old, now, d[t])
        wanted = markers(t)
        for epoch, word in jobs:
            i = t-epoch
            if i < -4:
                break
            hops = max(0, (i-61)//6)
            local = runs[word][1][i-6*hops]
            for p, v in local.items():
                dest = p + 32*hops*word[3]
                assert dest not in wanted
                wanted[dest] = v
        assert now == wanted
    print('At spacing 45 with clock, verified complete 24-launch field through', last)


def held_causal():
    hits = Counter()
    for word in WORDS:
        _, _, _, s = word
        x = {pt(w*s, j, -j): 3+v*(-1)**j for j in range(4)
             for w, v in ((16, -1), (20, 2))}
        d = defaultdict(Counter)
        row_add(d, 0, word, held=True)
        h = run(d, 35, x=x)
        for u, v in BITS:
            altered = {9: {pt(s): 3-u, pt(3*s): 4-v}}
            r = run(d, 35, altered, 9, h[7], h[8])
            f = (u, v, u^v)[word[0]]
            assert read(r, 35, 3*s) == 3+f
            for tick, g, pin in product((21, 22, 24, 28), (0, 1), (False, True)):
                where = pt(s if tick == 21 else 2*s)
                value = 3+g if tick <= 22 else 3-g
                extras = {t: {pt(s): 3} for t in range(23, 36)} if pin else {}
                extras.setdefault(tick, {})[where] = value
                z = run(d, 35, extras, 21, r[19], r[20])
                hits[tick, pin] += read(z, 35, 3*s) == 3+g
    assert len(hits) == 8 and set(hits.values()) == {192}
    print('Joint held action hits by (replacement time, clamp) out of 192', dict(hits))


if __name__ == '__main__':
    prior_control()
    runs = proof_cases()
    seams(runs)
    cadence()
    even_gap(runs)
    clocked(runs)
    repairs(runs)
    surfaces(runs)
    causal(runs)
    joint_checks()
    held_causal()
