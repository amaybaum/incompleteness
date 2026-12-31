"""Opposition. Test full two-bit label/kick laws and construct a violating input.
Run with Python 3 in isolated mode. No author code or files are used.
"""
from collections import Counter
from itertools import product

bit = range(2)
space = range(4)


def dot(u, v):
    return (u & v).bit_count() % 2


def read(mask, x):
    return (mask >> x) & 1


def circuit(x, d, a, h, v, e):
    # pivot j is the target. H then C (if required) then q offsets.
    j = 0 if d & 1 else 1
    k = 1 - j
    q = [0, 0]
    p = [0, 0]
    q[j], p[j], p[k] = a, h, v
    q[j], p[j] = p[j], q[j]
    if d == 3:
        q[k] ^= q[j]
        p[j] ^= p[k]
    q[0] ^= x & 1
    q[1] ^= x >> 1
    sent = q[0] + 2 * q[1]
    p[0] ^= e & 1
    p[1] ^= e >> 1
    q[0] ^= x & 1
    q[1] ^= x >> 1
    if d == 3:
        q[k] ^= q[j]
        p[j] ^= p[k]
    q[j], p[j] = p[j], q[j]
    assert q[k] == 0
    return sent, q[j], p[j]


def port_check():
    # Group the 256 seed maps into laws but preserve their multiplicities.
    laws = Counter(tuple(t.count(e) for e in space)
                   for t in product(space, repeat=4))
    assert len(laws) == 35
    tested = violations = active = 0
    passes = {}
    for mask in range(16):
        fibre = {x for x in space if read(mask, x)}
        periods = {d for d in space if {x ^ d for x in fibre} == fibre}
        annihilator = {w for w in space if all(not dot(w, d) for d in periods)}
        passes[mask] = 0
        for freq, mult in laws.items():
            # Direct partition of the outgoing mass into constant cosets.
            block_ok = (not fibre or
                        all(freq[e] == freq[e ^ w] for e in space for w in annihilator))
            parity_ok = all(sum(freq[e] for e in space if dot(e, d)) == 2
                            for d in set(space) - periods)
            # Try all ordered pairs of encodable points and both q corrections.
            worst = 2
            for x, z in product(fibre, set(space) - fibre):
                d = x ^ z
                for a, v in product(bit, repeat=2):
                    scores = [0, 0]
                    for h, e in product(bit, space):
                        sent, out_q, out_p = circuit(x, d, a, h, v, e)
                        assert read(mask, sent) == 1 - h
                        assert out_p == h and out_q == (a ^ dot(e, d))
                        if not h:
                            scores[out_q ^ a] += freq[e]
                        tested += 1
                    worst = max(worst, max(scores))
            assert (worst == 2) == parity_ok == block_ok
            if fibre:
                active += 1
                violations += not parity_ok
            if parity_ok:
                passes[mask] += mult
    total = sum(passes[m] * passes[15 - m] for m in passes)
    print('nonempty fibres x kick histograms', active, 'violations', violations)
    print('pointwise circuit cases with separating mark', tested)
    print('one-outcome passes by fibre mask', list(passes.values()))
    print('full two-outcome laws', total, 'pass', 16 * 256**2 - total, 'fail')
    assert total == 143456
    # Marginally fair kicks nevertheless fail for the two-coordinate direction.
    assert {dot(e, 3) for e in (0, 3)} == {0}
    for h, v, r, a in product(bit, repeat=4):
        sent, q, p = circuit(0, 3, a, h, v, 3*r)
        assert (q, p, sent & 1) == (a, h, h)
    print('marginal fairness alone', 16, 'perfect returns with mark')


def writable():
    # Enumerate rigid versus fair by projecting reversible permutations.  Test
    # the rigid-column correction formula without using these types to predict it.
    from itertools import permutations
    rows = list(permutations(space))
    kinds = Counter()
    col = {}
    for s, t in product(rows, repeat=2):
        # Stored integer 2*p+r. List possible repairs as ordered shifts for h=0,1.
        repairs = {tuple(k ^ (d & h) for h in bit)
                   for k, d in product(bit, repeat=2)
                   if all(((out[2*v + r] >> 1) ^ v ^ k ^ (d & h)) == 0
                          for h, out in enumerate((s, t)) for v, r in product(bit, repeat=2))}
        fair = tuple(all({out[2*v + r] >> 1 for r in bit} == {0, 1} for v in bit)
                     for out in (s, t))
        assert bool(repairs) == (not any(fair))
        col[s,t] = (bool(repairs), all(fair))
    for q0, q1, t0, t1 in product(rows, repeat=4):
        a, b = col[q0, q1], col[t0, t1]
        regime = 'deterministic' if a[0] or b[0] else (
            'protected' if a[1] and b[1] else 'intermediate')
        kinds['writable', regime] += 1
        if all((u ^ i) % 2 == 0 for row in (q0, q1, t0, t1) for i,u in enumerate(row)):
            kinds['fixed', regime] += 1
    print('transverse tables', sorted(kinds.items()))
    assert tuple(kinds['writable', k] for k in ('protected', 'intermediate','deterministic')) == (
        65536,196608,69632)
    assert tuple(kinds['fixed', k] for k in ('protected','intermediate','deterministic')) == (
        16,128,112)
    # Directly enumerate the unchanged q, returning charge experiment. A fixed
    # q sees at most two profile permutations, so other rows can be arbitrary.
    cases = 0
    universal = set(range(1,25))
    for s,t,h,v,r in product(rows,rows,bit,bit,bit):
        x, c = v*2 + r, 0
        for it in range(1,25):
            x, c = (s,t)[c][x], c ^ h
            if (x,c) != (v*2 + r,0):
                universal.discard(it)
        cases += 1
    print('coflow cases', cases, 'uniform pair+control return times through 24', sorted(universal))
    assert universal == {24}


if __name__ == '__main__':
    port_check()
    writable()
