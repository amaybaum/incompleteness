"""Independent finite adversarial controls for the delivery and challenge claims.

CPython 3.12.14 with assertions. No imports from the revision under review.
A packed direction is q + (p << n). Gates take single-bit masks for sites.
"""
from collections import Counter, deque
from fractions import Fraction
from itertools import combinations, product


def bits(mask):
    while mask:
        i = mask & -mask
        yield i
        mask ^= i


def gate(z, n, kind, i, j=0):
    if kind == 'H':
        if bool(z & i) != bool(z & (i << n)):
            z ^= i | i << n
    elif kind == 'C':
        if z & i:
            z ^= j
        if z & (j << n):
            z ^= i << n
    elif kind == 'F':
        if z & i:
            z ^= i << n
        if z & j:
            z ^= (i | j) << n
    else:
        raise AssertionError(kind)
    return z


def run(z, n, word):
    for step in word:
        z = gate(z, n, *step)
    return z


def charge(z, n):
    return ((z & (z >> n)) & ((1 << n) - 1)).bit_count() % 2


def pivot(v, n, corrected=True):
    """Produce a pure p vector using the indicated version of B section 4."""
    y, x = divmod(v, 1 << n)
    j = (x | y) & -(x | y)
    assert j and not charge(v, n)
    w = [('H', i) for i in bits(y & ~x)]
    w.extend(('C', j, i) for i in bits((x | y) ^ j))
    reduced = run(v, n, w)
    assert reduced % (1 << n) == j and not (reduced & (j << n))
    clearing = [('C', i, j) for i in bits(reduced >> n)]
    if corrected:
        w += [('H', j)] + clearing
    else:
        w += clearing + [('H', j)]
    return j, w


def synthesize(readings, n):
    """Reduce a family of compatible directions to separate p axes."""
    w = []
    while readings:
        v = min(readings)
        j, part = pivot(v, n)
        w += part
        moved = {run(u, n, part) for u in readings}
        assert j << n in moved
        assert not any(u & j for u in moved)
        readings = {u & ~(j << n) for u in moved} - {0}
    return w


def charts(n):
    """Generate graph ensembles using each simple graph and lane orientation."""
    sites = (1 << n) - 1
    edges = list(combinations(bits(sites), 2))
    seen = set()
    for graph in range(1 << len(edges)):
        rows = []
        for q in range(1 << n):
            p = 0
            for pos, (i, j) in enumerate(edges):
                if graph >> pos & 1:
                    if q & i:
                        p ^= j
                    if q & j:
                        p ^= i
            rows.append(q | p << n)
        for mask in range(1 << n):
            word = [('H', i) for i in bits(mask)]
            seen.add(tuple(sorted(run(z, n, word) for z in rows)))
    return sorted(seen)


def count_wins(rows, read, need, point=False):
    """Count optimal correct guesses by grouping all actual runs."""
    table = {}
    for z in rows:
        key = z & read
        group = table.setdefault(key, {})
        outcome = z & need
        group[outcome] = group.get(outcome, 0) + 1
    if point:
        for group in table.values():
            assert len(group) ** 2 == 1 << need.bit_count()
            assert len(set(group.values())) == 1
    return sum(max(group.values()) for group in table.values())


def reciprocal():
    print('H C graph charts and all labelled target cuts')
    cases, fibres = 0, 0
    for n in range(1, 5):
        sites = (1 << n) - 1
        dirs = charts(n)
        singular = {v for v in range(4 ** n) if charge(v, n) == 0}
        assert {v for rows in dirs for v in rows} == singular
        miss = 0
        for v in sorted(singular - {0}):
            j, wrong = pivot(v, n, False)
            miss += run(v, n, wrong) != j << n
            j, right = pivot(v, n)
            assert run(v, n, right) == j << n
        print('sites', n, 'supports', len(dirs), 'singular incl zero', len(singular),
              'old order fails', miss, 'repaired fails 0')
        maxima = {}
        for rows in dirs:
            for T in range(1, sites + 1):
                t = T.bit_count()
                E = sites ^ T
                bothT, bothE = T | T << n, E | E << n
                k = sum(1 for z in rows if not z & bothE)
                assert k >= 2 ** max(0, 2*t-n)
                point = count_wins(rows, E, bothT, True)
                assert point * 2 ** t == len(rows)
                fibres += len({z & E for z in rows})
                late, early = 0, 0
                for ask_p in range(1 << n):
                    if ask_p & E:
                        continue
                    wanted = (T ^ ask_p) | (ask_p << n)
                    committed = count_wins(rows, E, wanted)
                    full = count_wins(rows, bothE, wanted)
                    replies = {z & wanted for z in rows if not z & bothE}
                    assert full * len(replies) == len(rows)
                    probes = {z & bothE for z in rows if not z & wanted} - {0}
                    word = synthesize(probes, n)
                    out = [run(z, n, word) for z in rows]
                    assert all(not ((x ^ y) & bothT) for x, y in zip(rows, out))
                    assert count_wins(out, E, wanted) == full
                    early += committed
                    late += full
                    cases += 1
                prior, post = maxima.get(t, (0, 0))
                maxima[t] = (max(prior, early), max(post, late))
                assert Fraction(late, 2 ** (n+t)) <= Fraction(3, 4) ** (k.bit_length()-1)
        for t, counts in sorted(maxima.items()):
            x, y = (Fraction(c, 2 ** (n+t)) for c in counts)
            assert x == Fraction(3, 4) ** t
            assert y == Fraction(3, 4) ** max(2*t-n, 0)
            print('  targets', t, 'committed', x, 'delayed', y)
    print('settings with actual exterior words', cases, 'point fibres', fibres)


def channel():
    print('Direct copy and forced replay controls')
    h = ('H', 1)
    c = ('C', 1, 2)
    mismatches = 0
    for u, v in product(range(2), repeat=2):
        start = (u | v << 1) << 2
        after = run(start, 2, [h, c, h])
        assert after == (v | u << 1 | u << 2 | v << 3)
        mismatches += (v, u) != (0, u ^ v)
    print('direct source mismatch in printed formula', mismatches, 'of 4')
    rows = []
    for a, b, d, e in product(range(2), repeat=4):
        # T, M, blank B and donor A in order, with visible initial 0001.
        start = 8 | ((a | b << 1 | d << 2 | e << 3) << 4)
        mid = run(start, 4, [h, c])
        chosen = int(bool(mid & 2))
        out = []
        for take in range(2):
            branch = [('C', 8, 4)] if take else []
            end = run(mid, 4, branch + [c, h])
            assert (end & 17) == a << 4 and (end & 14) == (8 | take << 2)
            out.append(end)
        assert bool(out[chosen] & 4) == bool(a)
        physical = run(mid, 4, [('C', 2, 4), c, h])
        assert (physical & 17) == (d | a << 4)
        rows.append(physical)
    assert count_wins(rows, 14, 17) == 8
    print('erased switch 16/16, forced cell follows 8/16, physical copy 8/16')
    # Compare uniform diagonal and antidiagonal supports on a single site.
    laws = [((0, 0), (1, 1)), ((0, 1), (1, 0))]
    for law in laws:
        assert len({p for q, p in law}) == 2
    assert len({p for law in laws for q, p in law if q == 0}) == 2
    assert len({(p, q) for law in laws for q, p in law}) == 4
    assert all(sorted(x[i] for x in laws[0]) == sorted(x[i] for x in laws[1])
               for i in range(2))
    print('q then H then q recovers first bit on each separate support only')


def extra():
    print('Additional claim on the two-site F')
    h, k = ('H', 1), ('H', 2)
    c, d = ('C', 1, 2), ('C', 2, 1)
    f, g = ('F', 1, 2), ('F', 2, 1)
    for u, v in product(range(2), repeat=2):
        z = (u | v << 1) << 2
        out = run(z, 2, [h, f, k, f, h])
        assert out == (v | v << 1 | u << 2 | v << 3)
        assert not run(out, 2, [c, k, c]) & 10
        supplied = run(z, 2, [h, f, k, d, f, h, c])
        assert supplied == (v << 1 | (u ^ v) << 3)
    for a, b, r in product(range(2), repeat=3):
        z = (a | b << 1 | r << 2) << 3
        out = run(z, 3, [h, k, ('H', 4), f, ('F', 2, 4), c, h])
        assert out == ((a ^ b ^ r) | (a ^ b) << 1 | r << 2 | a << 3 | r << 4 | r << 5)
        assert not run(out, 3, [c, ('C', 4, 2), k, ('C', 4, 2)]) & 18
    print('explicit two- and three-site exact preparation controls passed')
    # Exhaust the finite set of different direction supports, no depth cutoff.
    steps = {h:'H1', k:'H2', c:'C12', d:'C21', f:'F12', g:'F21'}
    for n in [2, 3]:
        letters = [('H', i) for i in bits(2**n-1)]
        letters += [(op, i, j) for op in ['C', 'F']
                    for i in bits(2**n-1) for j in bits(2**n-1) if i != j]
        start = tuple(z << n for z in range(1 << n))
        words = {(0, start): ()}
        pending = deque([(0, start)])
        hits = {}
        while pending:
            used, rows = pending.popleft()
            prefix = words[used, rows]
            for i in bits(2**n-1):
                target, ext = i | i << n, (2**n-1) ^ i
                if count_wins(rows, ext, target) > len(rows) // 2:
                    assert used == 2
                    hits.setdefault('conditional', prefix)
                if all(not v & target for v in rows):
                    assert used == 2
                    hits.setdefault('unconditional', prefix)
            for step in letters:
                m = used + (step[0] == 'F')
                if m > 2:
                    continue
                key = m, tuple(sorted(gate(v, n, *step) for v in rows))
                if key not in words:
                    words[key] = prefix + (step,)
                    pending.append(key)
        assert set(hits) == {'conditional', 'unconditional'}
        print('sites', n, 'supports by F count', sorted(Counter(k for k, _ in words).items()))
        for label, word in hits.items():
            print(' ', label, 'minimum length', len(word))
            if n == 2:
                print('   ', ' '.join(steps[g] for g in word))


def directed():
    print('Directed admission, two old active pairs and one incoming pair')
    B = range(2)
    pairs = list(product(B, repeat=2))
    old = list(product(pairs, repeat=2))
    tests = list(product([0, 1, 2], repeat=3))
    forbidden = [m for m in range(16) if m & 3 == 3 or m & 12 == 12]

    def sign(x, choice):
        return -1 if choice and x[choice-1] else 1

    def probe(target, incoming, lane):
        a, b = target[lane], target[1-lane]
        u, v = incoming
        return a, ((a, u) if lane == 0 else (u, a)), (v, v ^ b)

    checks = 0
    for index, lane, seen, terms in product(B, B, B, tests):
        values = []
        for state in old:
            total = 0
            for entrant in pairs:
                a, left, right = probe(state[index], entrant, lane)
                if a == seen:
                    total += (sign(left, terms[0]) * sign(right, terms[1]) *
                              sign(state[1-index], terms[2]))
            values.append(total)
        for mask in forbidden:
            moment = sum(value * (-1 if (mask & p).bit_count() & 1 else 1)
                         for p, value in enumerate(values))
            assert moment == 0
            checks += 1
    print('forbidden coefficients on branch and test pullbacks', checks, 'all zero')
    assert all(probe((0, i), (0, j), 0)[1] == (0, 0) for i, j in pairs)
    assert all(probe((x, z), (x, v), 0)[1] == (x, x) for x, z, v in product(B, repeat=3))

    def couple(i, j):
        return (i[0], i[1] ^ j[1]), (j[0] ^ i[0], j[1])

    def calibrate(i, j, lane):
        a, retained, _ = probe(i, j, lane)
        return (retained[0] ^ a, retained[1]) if lane == 0 else (retained[0], retained[1] ^ a)

    count = 0
    for a, b, c, m1, m2, m3, m4, m5, m6, m7 in product(pairs, repeat=10):
        first = calibrate(a, m1, 1)
        second = calibrate(b, m2, 0)
        third = calibrate(c, m3, 1)
        _, _, diag = probe(third, m4, 0)
        kept, tested = couple(first, second)
        x, _, w = probe(tested, m5, 0)
        w, diag = couple(w, diag)
        s, _, _ = probe(diag, m6, 0)
        t, _, _ = probe(w, m7, 1)
        assert kept == (x, s ^ t)
        count += 1
    print('re-entry and correlated stream attacks passed')
    print('additional G attack, full hidden starts', count, 'all successful')


if __name__ == '__main__':
    assert __debug__
    channel()
    reciprocal()
    directed()
    extra()
