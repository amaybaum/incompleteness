"""Exact replay using the standard library. No files or network required."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import lcm
import json

PAIRS = list(product((0, 1), repeat=2))
TRUTH = ['0011', '0101', '0110']


@lru_cache(None)
def neighbours(p):
    a, b, c = p
    return ((a+1,b,c), (a-1,b,c), (a,b+1,c), (a,b-1,c), (a,b,c+1), (a,b,c-1))


def step(old, now):
    counts = Counter(v for p in now for v in neighbours(p))
    return old ^ {v for v, n in counts.items() if 2 <= n <= 4}


def table(height):
    box = sorted(product(range(2), range(2), range(height)), key=lambda p: sum(p) % 2)
    weights = [sum(1 << i for i, p in enumerate(box) if p in neighbours(q)) for q in box]
    even = sum(1 << i for i, p in enumerate(box) if sum(p) % 2 == 0)
    def sweep(s, half):
        toggles = sum(1 << i for i, mask in enumerate(weights)
                      if (even >> i) & 1 == half and ((s & mask).bit_count()+1)//3 % 2)
        return s ^ toggles
    f = [sweep(sweep(s, 0), 1) for s in range(1 << len(box))]
    assert sorted(f) == list(range(len(f)))
    # Check every transition by an unrestricted sparse cubic step, including the exterior.
    for s, out in enumerate(f):
        old = {v for i, v in enumerate(box) if (s & ~even) >> i & 1}
        now = {v for i, v in enumerate(box) if (s & even) >> i & 1}
        one = step(old, now)
        two = step(now, one)
        assert one == {v for i,v in enumerate(box) if (out & ~even) >> i & 1}
        assert two == {v for i,v in enumerate(box) if (out & even) >> i & 1}
    periods = {}
    for s in range(len(f)):
        if s not in periods:
            path = [s]
            while f[path[-1]] != s:
                path.append(f[path[-1]])
            periods.update(dict.fromkeys(path, len(path)))
    return f, periods


def tick_pairs(s, f, n):
    for _ in range(n):
        s = f[s]
    return s


def word(rows, port):
    return ''.join(str((s >> port) & 1) for s in rows)


def offsets(indices):
    return [sum(bit << i for i, bit in zip(indices, row))
            for row in product((0, 1), repeat=len(indices))]


def rank(rows, cols):
    # Full rank modulo this prime certifies full rank over the reals.
    prime = 1009
    pivots = {}
    for v in rows:
        if v == 0:
            continue
        row = [(v >> j) & 1 for j in range(cols)]
        for i in range(cols):
            a = row[i]
            if not a:
                continue
            if i not in pivots:
                inv = pow(a, -1, prime)
                pivots[i] = [(x*inv) % prime for x in row]
                break
            row = [(x-a*y) % prime for x,y in zip(row, pivots[i])]
        if len(pivots) == cols:
            return cols
    return len(pivots)


def span_test(f):
    # Bit masks on all 256 initial words, one per physical site and tick 1..11.
    masks = []
    values = list(range(256))
    for t in range(1, 7):
        values = [f[v] for v in values]
        for i in range(8):
            if t == 6 and i < 4:
                continue
            masks.append(sum(((v >> i) & 1) << s for s,v in enumerate(values)))
    totals = []
    for size in range(1, 6):
        passed = 0
        for src in combinations(range(8), size):
            messages = offsets(src)
            settings = offsets([i for i in range(8) if i not in src])
            width = len(messages)
            rows = {(1 << width)-1}
            for program in settings:
                for mask in masks:
                    rows.add(sum(((mask >> (program+m)) & 1) << j
                                 for j,m in enumerate(messages)))
            assert rank(sorted(rows), width) == width
            passed += 1
        totals.append(passed)
    return totals


def small(f, periods):
    assert lcm(*set(periods.values())) == 6
    restricted = set()
    for s in range(0, 256, 16):
        states = [s+v for v in [0,4,11,15]]
        for t in range(1, 7):
            states = [f[v] for v in states]
            restricted.update(word(states, j) for j in range(4, 8))
            if s == 0 and t == 1:
                assert word(states, 2) == '0110'
            if t == 2 and s in (0,48):
                assert word(states, 6) == ('0011' if s == 0 else '0101')
                if s == 48:
                    assert word(states, 4) == '0011'
    assert restricted == {'0000','1111','0011','0101','1100'}
    return dict(periods=sorted(set(periods.values())), layouts=span_test(f),
                restricted=sorted(restricted))


def large(f, periods):
    code = [0,8,21,29]
    for setting, fn in zip([0,576,738], TRUTH):
        starts = [setting+v for v in code]
        assert all(6 % periods[v] == 0 for v in starts)
        assert word([tick_pairs(v,f,2) for v in starts], 6) == fn
    # Primitive inputs are two distinct single-site bits at indices 7 and 10.
    results = []
    for setting, fn in zip([770,842,768], TRUTH):
        starts = [setting+r for r in [0,1024,128,1152]]
        prep = [f[v] for v in starts]
        assert [u & 29 for u in prep] == code
        assert word([tick_pairs(v,f,14) for v in starts], 6) == fn
        assert [tick_pairs(v,f,792) for v in starts] == starts
        swapped = [word([tick_pairs((u & ~29) | w,f,13) for w in code], 6) for u in prep]
        wrong = ready = 0
        for u, v, y in zip(prep, starts, fn):
            for bit in range(12):
                fault = u ^ (1 << bit)
                wrong += (tick_pairs(fault,f,13) >> 6 & 1) != int(y)
                ready += (tick_pairs(fault,f,791) ^ v) & ~1152 == 0
        results.append(dict(period=lcm(*(periods[v] for v in starts)),
                            wrong=wrong, ready=ready, swaps=swapped))
    assert [r['period'] for r in results] == [18,264,36]
    assert [r['wrong'] for r in results] == [19,22,20]
    assert sum(r['ready'] for r in results) == 0
    # Separate causal control. One input starts at the eventual parity site itself.
    variants = [f[v] for v in [768,776,896,904]]
    assert [u & 29 for u in variants] == code
    for u in variants:
        assert word([f[(u & ~29) | w] for w in code], 3) == '0110'
    return results


def stream(x,p,queries,damage):
    old, now = set(), {(0,0,0)}
    times = [32+12*i for i in range(len(queries))]
    lines = [(8+12*x,2),(8+12*p,-2)]
    for t,b in zip(times, queries):
        lines.extend([(t+1-b,2),(t+1-b,-2)])
    for t, sl in [(-1,old),(0,now)]:
        for u,z in lines:
            sl.update((i,t-u-i,z) for i in range(-70,71))
    m = int(x==p)
    for t in range(1,times[-1]+7):
        old, now = now, step(old, now)
        if t == 26:
            assert ((0,0,0) in now) == m
            if damage:
                now ^= {(0,0,0)}
                m ^= 1
        for u,b in zip(times,queries):
            if t == u+1:
                assert ((0,0,1) in now) == m*b
            if t == u+6:
                assert ((0,0,0) in now) == m


def main():
    a = small(*table(2))
    b = large(*table(3))
    streams = 0
    for x,p in PAIRS:
        for query in product((0,1), repeat=3):
            for damage in (False,True):
                stream(x,p,query,damage)
                streams += 1
    print(json.dumps(dict(cube=a, generated=b, streams=streams), sort_keys=True))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be on')
    main()
