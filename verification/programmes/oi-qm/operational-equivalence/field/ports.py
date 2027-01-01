"""Exact tests of native port histories. Python 3, no dependencies.

The integers represent rows of cells packed in the low twelve bits. This is
an observer outside the system. A trace or a comparison to a target does
not construct a material sensor.
"""
from collections import Counter, defaultdict
import json

N = 12
MASK = (1 << N) - 1


def advance(s):
    q, p = s
    left = ((q << 1) & MASK) | (q >> 11)
    right = (q >> 1) | ((q & 1) << 11)
    return (p ^ left ^ right, q)


def bit(a, j):
    return (a >> (j % N)) & 1


def pair(s, j):
    return tuple(bit(r, j) for r in s)


def shell(s, j):
    return pair(s, j) + tuple(
        bit(r, j-k) ^ bit(r, j+k) for r in s for k in range(1, 6))


def at(s, j):
    return bit(s[0], j) ^ bit(s[1], j-1)


def stock(i):
    # X, Y, q11 and p1,...,p10 are unconstrained
    return ((i & 1) | (bit(i, 2) << 11), bit(i, 1) | ((i >> 3) << 1))


def trajectory(s):
    result = []
    for _ in range(N):
        result.append(s)
        s = advance(s)
    assert s == result[0]
    return result


def trace(tr, i):
    return tuple(bit(tr[t % N][0], i) for t in range(3, 3+N))


def unique(d, k, v):
    assert d.setdefault(k, v) == v


def run():
    hs, th, nxt, step, eye = {}, {}, {}, {}, {}
    size = Counter()
    posterior = defaultdict(Counter)
    one = [Counter() for _ in range(12)]
    two, widths = Counter(), [set() for _ in range(12)]
    # List all realized stock states once. These are support points,
    # not a claim that each can be physically selected as a preparation.
    for i in range(1 << 13):
        s = stock(i)
        x, y = pair(s, 0)
        tr = trajectory(s)
        cut = tr[3]
        f0 = pair(cut, 9)
        h = shell(cut, 9)
        z = bit(cut[0], 8) ^ bit(cut[0], 10)
        w = trace(tr, 9)
        left = trace(tr, 8)
        assert z == y ^ bit(s[1], 6)
        assert pair(tr[4], 9) == (f0[1] ^ z, f0[0])
        assert w[0] ^ w[6] == x
        assert at(cut, 9) == at(tr[6], 6) == x
        assert at(cut, 10) == at(tr[6], 7) == y
        assert at(tr[4], 9) == y
        unique(hs, h, w)
        unique(th, w, h)
        unique(nxt, h, shell(tr[4], 9))
        unique(step, (f0, z), pair(tr[4], 9))
        unique(eye, (w, left), i)
        size[h] += 1
        posterior[h][y] += 1
        two[(f0, z)] += 1
        for j in range(12):
            one[j][pair(tr[j], 9), x, y] += 1
            widths[j].add((f0, w[:j+1]))
    assert all(c[0] == c[1] for c in posterior.values())
    for c in one:
        for r, _, _ in c:
            assert len({c[r, x, y] for x in range(2) for y in range(2)}) == 1
    extras = Counter(h[:2] for h in hs)
    assert len(extras) == 4 and len(set(extras.values())) == 1
    assert len(set(two.values())) == 1 and len(two) == 8
    assert len(hs) == len(th) == len(nxt) == 256
    assert set(size.values()) == {32} and len(eye) == 8192

    # Single-tick alias and separated control with all other stock
    # labels zero. A time cut retaining no prior transcript contrasts
    # with the extra commissioning of a permanent external logger.
    s0 = stock(0)
    challenges = {'origin': s0, 'change_Y': stock(2),
                  'change_pair': (0, 1 | (1 << 6)), 'change_X': stock(1)}
    examples = {}
    for key, initial in challenges.items():
        t = trajectory(initial)
        examples[key] = {
            'pair3': pair(t[3], 9), 'pair4': pair(t[4], 9),
            'trace9': trace(t, 9), 'trace8': trace(t, 8),
            'weight': '1/8192'
        }
    assert examples['origin']['trace9'] == examples['change_pair']['trace9']
    assert examples['origin']['trace8'] != examples['change_pair']['trace8']
    assert examples['origin']['pair3'] == examples['change_Y']['pair3']
    assert examples['origin']['pair4'] != examples['change_Y']['pair4']
    assert examples['origin']['pair3'] != examples['change_X']['pair3']
    return {
        'stock': len(eye), 'pair3_types': len(extras),
        'pair3_and_next_types': len(step),
        'each_next_type_count': min(two.values()),
        'shell_types': len(hs), 'starts_per_shell': min(size.values()),
        'per_pair_shells': min(extras.values()),
        'pair3_and_increasing_current_prefix_types': list(map(len, widths)),
        'matched_trace9_types': len(th), 'two_port_trace_types': len(eye),
        'each_instant_pair_independent_of_XY': True,
        'Y_balanced_given_trace9': True,
        'controls': examples,
    }


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Use ordinary Python with assertions enabled.")
    print(json.dumps(run(), indent=2, sort_keys=True))
