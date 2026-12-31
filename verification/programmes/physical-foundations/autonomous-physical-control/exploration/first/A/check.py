"""Exact controls for the two-rail gas. Use python3 -I -B check.py."""
from itertools import product

assert __debug__
T, B, D, L = range(4)
bits = (0, 1)


def local(d, prog):
    # A tag only distinguishes particles in the audit. Never selects a contact.
    for (x, z, y), (op, _, _) in prog.items():
        c, i, *rest = op
        k = (x, z, y, i, 0)
        if c == 'b':
            l = (x, z, y, i, 1)
            a, b = d.pop(k, None), d.pop(l, None)
            if a:
                d[l] = a
            if b:
                d[k] = b
        elif k in d:
            t, q, p = d[k]
            if c == 'h':
                d[k] = t, p, q
            else:
                l = (x, z, y, rest[0], 0)
                if l in d:
                    u, r, w = d[l]
                    d[k], d[l] = (t, q, p ^ w), (u, r ^ q, w)


def wants(disp, q):
    return (1, q, q ^ 1, 0)[disp]


def rails(d, disp, forced=None):
    blocked = {(x, z, i, v) for (x, z, y, i, v), (_, q, _) in d.items()
               if not wants(disp, q)}
    turn = {(x, z, i, v) for x, z, y, i, v in d} - blocked
    if forced is not None:
        turn = forced
    out = {(x, z, y ^ ((x, z, i, v) in turn), i, v): a
           for (x, z, y, i, v), a in d.items()}
    assert len(out) == len(d)
    return out, turn


def move(d, prog, m, s=1):
    return ({(x+s, (z+s*v) % m, y, i, v): a for (x, z, y, i, v), a in d.items()},
            {(x, (z+s) % m, y): a for (x, z, y), a in prog.items()})


def run(d, prog, disp, m=16, stop=8, forced=None, back=False):
    start = d.copy(), prog.copy()
    trace, paths = {}, []
    for t in range(-8, stop):
        trace[t] = d.copy()
        local(d, prog)
        d, turn = rails(d, disp, None if forced is None else forced[t+8])
        paths.append(turn)
        d, prog = move(d, prog, m)
    trace[stop] = d.copy()
    if back:
        assert forced is None
        for _ in paths:
            d, prog = move(d, prog, m, -1)
            d, _ = rails(d, disp)
            local(d, prog)
        assert (d, prog) == start
    return trace, paths


def pulses(s, m=16, variant='base', opposite=False):
    out = {}

    def add(x, y, op):
        k = x, (-8-x) % m, y
        assert k not in out
        # Alternating sample marks. Program q,p have no effect on updates.
        out[k] = op, x % 2, (x+y) % 2

    for i in (B, D, L):
        add(-8+2*i, 0 if i == B else 1-s, ('b', i))
    add(0, 0, ('h', T))
    if variant == 'silent':
        add(2, 0, ('h', T))
        return out
    add(2, 0, ('c', T, B))
    for y in bits:
        add(3, y, ('c', T, B))
    add(4, 0, ('h', T))
    if variant != 'missing':
        add({'slip': 6, 'late': 9}.get(variant, 5), s ^ opposite, ('c', D, B))
    add(6, 1-s, ('c', B, L))
    for y in bits:
        add(1 if variant == 'early' else 7, y, ('b', T))
    return out


def stock(q, hidden, s, disp, m=16):
    out = {}
    for n, ps in enumerate(hidden):
        for i, p in enumerate(ps):
            y = int(i in (D, L)) * (1-s)
            y ^= (n*m % 2) * wants(disp, q[i])
            out[-8-n*m, (-2*i) % m, y, i, int(i != T)] = (n, i), q[i], p
    return out


def frame(tr, n, x, m=16):
    return {i: (z, y, v, q, p)
            for (a, z, y, i, v), (tag, q, p) in tr[x+n*m].items()
            if a == x and tag == (n, i)}


def test_frame(tr, n, a, ps, s, disp, m=16):
    h, r, d, l = ps
    b = int(h == s) if disp else s
    y = 1-s
    assert frame(tr, n, 0, m) == {
        T: (0, 0, 0, a, h), B: (0, 0, 0, 0, r),
        D: (0, y, 0, 1, d), L: (0, y, 0, 0, l)}
    assert frame(tr, n, 6, m) == {
        T: (0, 0, 0, a, h), B: (0, y if disp else 0, 0, b, r),
        D: (0, y, 0, 1, d ^ (b*r)), L: (0, y, 0, 0, l)}
    assert frame(tr, n, 8, m) == {
        T: (1, 0, 1, a, h), B: (0, y if disp else 0, 0, b, r ^ (b or disp)*l),
        D: (0, y, 0, 1, d ^ (b*r)), L: (0, y, 0, b, l)}


def local_tests():
    # Exhaust both occupied slots including vacancies and both transport laws.
    states = [None] + list(product(bits, repeat=2))
    ops = [('h', i) for i in range(4)] + [('b', i) for i in range(4)]
    ops += [('c', i, j) for i, j in product(range(4), repeat=2) if i != j]
    count = 0
    for a, b in product(states, repeat=2):
        for op in ops:
            c, i, *rest = op
            j = rest[0] if rest else i
            d = {k: (t, *u) for t, (k, u) in enumerate((
                ((0, 0, 0, i, 0), a), ((0, 0, 0, j, 1 if i == j else 0), b))) if u}
            init = d.copy()
            prog = {(0, 0, 0): (op, 0, 1)}
            local(d, prog)
            local(d, prog)
            assert d == init
            count += 1
        for disp in range(4):
            d = {(0, 0, y, 0, 0): (y, *u) for y, u in enumerate((a, b)) if u}
            assert rails(rails(d, disp)[0], disp)[0] == d
            count += 1
    print('local involution checks', count)


def single():
    counts = {}
    for disp, s, *row in product(bits, repeat=10):
        q, ps = row[:4], row[4:]
        a = q[T]
        tr, _ = run(stock(q, [ps], s, disp), pulses(s), disp, back=True)
        ans = frame(tr, 0, 8)
        success = (ans[T] == (1, 0, 1, a, ps[T]) and
                   ans[B][3] == ans[L][3] == int(ps[T] == s))
        spec = q[1:] == [0, 1, 0]
        if spec:
            test_frame(tr, 0, a, ps, s, disp)
        c = counts.setdefault((disp, s, spec), [0, 0])
        c[0] += success
        c[1] += 1
    print('joint bit and release checks by (D active, s, stock as specified)')
    for k, v in sorted(counts.items()):
        print(k, *v)


def repeated():
    count = 0
    for m in (16, 17):
        for s, a, *ps in product(bits, repeat=10):
            rows = [ps[:4], ps[4:]]
            tr, _ = run(stock([a, 0, 1, 0], rows, s, 1, m), pulses(s, m), 1, m, 8+m)
            for n in bits:
                test_frame(tr, n, a, rows[n], s, 1, m)
            count += 1
    print('two successive frames', count)


def controls():
    c = {}
    for s, a, r, d, l in product(bits, repeat=5):
        q = [a, 0, 1, 0]
        both = [stock(q, [[h, r, d, l]], s, 1) for h in bits]
        for mode in ('base', 'silent'):
            outs = [run(x.copy(), pulses(s, variant=mode), 1) for x in both]
            assert outs[0][1] != outs[1][1]
            if mode == 'silent':
                assert all(frame(tr, 0, 8)[T] == (0, 0, 0, a, h)
                           for h, (tr, _) in enumerate(outs))
            for branch, (tr, paths) in enumerate(outs):
                other, _ = run(both[1-branch].copy(), pulses(s, variant=mode), 1,
                               forced=paths)
                for i in (B, D, L):
                    assert frame(tr, 0, 8)[i] == frame(other, 0, 8)[i]
                c[mode+' forced replay collision'] = c.get(mode+' forced replay collision', 0)+1
        for h, x in enumerate(both):
            for v in ('early', 'missing', 'slip', 'late', 'block'):
                xi = x.copy()
                if v == 'block':
                    xi[-8, 14, 1, B, 1] = ('blocker', 0, 1-r)
                    # The assembly bend acts on rail zero only. Add the second bend.
                p = pulses(s, variant=v)
                if v == 'block':
                    p[-6, 14, 1] = ('b', B), 0, 0
                tr, _ = run(xi, p, 1, stop=10, back=True)
                y, z = frame(tr, 0, 8), frame(tr, 0, 10)
                if v == 'early':
                    assert y[T][3:] == (h, a)
                if v == 'block' and h:
                    assert y[T][3:] == (1-a, h)
                if v in ('missing', 'slip', 'late'):
                    assert y[B][3] == y[L][3] == 0
                    assert y[B][1] == h
                    assert (z[B][3] == int(h == s)) if v == 'late' else (z[B][3] == 0)
                c[v+' exact target at 8'] = c.get(v+' exact target at 8', 0) + (y[T][3:] == (a, h))
    print('controls, each out of 64', sorted(c.items()))


def prior():
    for a, h, r, d, l, s in product(bits, repeat=6):
        for k in ('reverse', 'fixed', 'extra', 'switch', 'erase', 'destructive'):
            reg = [(a,h), (0,r), (1,d), (0,l)]

            def H(i):
                reg[i] = reg[i][::-1]

            def C(i, j):
                q, p = reg[i]
                w, u = reg[j]
                reg[i], reg[j] = (q, p ^ u), (w ^ q, u)

            H(T)
            C(T, B)
            if k == 'destructive':
                assert reg[B][0] == h and reg[T] == (h, a ^ r)
                continue
            if k == 'fixed':
                H(T)
                assert reg[T] == (a ^ r, h) and reg[B][0] == h
                continue
            if k == 'extra':
                C(B, L)
            if k in ('switch', 'erase') and reg[B][0] == s:
                C(D, L)
                if k == 'erase':
                    C(D, L)
            C(T, B)
            H(T)
            assert reg[T] == (a ^ (l if k == 'extra' else 0), h)
            assert reg[B][0] == 0
            assert reg[L][0] == (h if k == 'extra' else int(k == 'switch' and h == s))
    print('reference controls', 64*6)


def other_requests():
    wins = [0, 0, 0, 0]
    for disp in (2, 3):
        for s, a, *ps in product(bits, repeat=6):
            init = stock([a, 0, 1, 0], [ps], s, disp)
            tr, _ = run(init, pulses(s, opposite=disp == 2), disp, back=True)
            y = frame(tr, 0, 8)
            wins[disp] += (y[T] == (1, 0, 1, a, ps[0])
                           and y[B][3] == y[L][3] == int(ps[0] == s))
            if disp == 2:
                test_frame(tr, 0, a, ps, s, 1)
    print('other requests, out of 64 each, complement and zero', *wins[2:])


def full_prog():
    out = {}
    for i in (B, D, L):
        for y in bits:
            out[-8+2*i, (-2*i) % 16, y] = ('b', i), y, 1-y
    for x in (0, 2, 4, 5, 6, 8, 9, 10, 12, 14, 16):
        if x in (0, 12):
            op = ('h', T)
        elif x in (6, 10):
            op = ('c', D, T)
        elif x == 14:
            op = ('c', B, L)
        elif x == 16:
            op = ('b', T)
        else:
            op = ('c', T, B)
        out[x, (-8-x) % 16, 0] = op, x % 2, (x+1) % 2
    return out


def full(disp, a, ps, missing=False, forced=None):
    front = stock([a, 0, 1, 0], [ps[:4]], 1, disp)
    for i, p in enumerate(ps[4:]):
        if i != B or not missing:
            front[-8, (-2*i) % 16, 1, i, int(i != T)] = (1, i), int(i == T), p
    return run(front, full_prog(), disp, stop=18, back=forced is None, forced=forced)


def dense():
    tally = {}
    for disp, missing in ((1, False), (0, False), (1, True)):
        successes = 0
        for a, *ps in product(bits, repeat=9):
            tr, paths = full(disp, a, ps, missing)
            h, r, e, l, w, b, f, g = ps
            y, z = frame(tr, 0, 14), frame(tr, 0, 18)
            successes += (y[T] == (0, 0, 0, a, h) and y[B][3] == h
                          and z[T] == (2, 0, 1, a, h) and z[B][3] == z[L][3] == h)
            if disp == 1 and not missing:
                alt, _ = full(disp, a, [1-h, *ps[1:]], forced=paths)
                for j in (14, 16, 18):
                    ext = lambda row: {k: v for k, v in row.items() if v[0] != (0, T)}
                    assert ext(tr[j]) == ext(alt[j])
                for j in range(17):
                    assert len(tr[j]) == 8
                    assert all((j, 0, rail, i, 0) in tr[j]
                               for i, rail in product(range(4), bits))
                assert y == {T: (0, 0, 0, a, h), B: (0, 0, 0, h, r),
                             D: (0, 0, 0, 1, e ^ ((1-h)*r)), L: (0, 0, 0, 0, l)}
                assert z == {T: (2, 0, 1, a, h), B: (0, 0, 0, h, r ^ l),
                             D: (0, 0, 0, 1, e ^ ((1-h)*r)), L: (0, 0, 0, h, l)}
                for j in (14, 16, 18):
                    for i, p in enumerate((w ^ r, b, f, g)):
                        assert tr[j][j, 0, 1, i, 0] == ((1, i), int(i == T), p)
        tally[disp, missing] = successes
    print('full working rails by (D active, missing blocker), out of 512', tally)


    print('full-rail forced replays with matching exterior', 512)


def twice():
    m = 80
    prog = {}

    def add(x, y, val):
        k = x, (-8-x) % m, y
        assert k not in prog
        prog[k] = val

    for (x, _, y), val in full_prog().items():
        if x < 0:
            add(x, y, val)
        for base in (0, 34):
            if 0 <= x < 16:
                add(base+x, y, val)
            if 0 <= x < 14:
                add(base+16+x, y, val)
    for base in (0, 34):
        add(base+30, 0, (('b', L), 0, 1))
        add(base+32, 0, (('b', T), 0, 1))

    count = 0
    for a, an, h, r, e, l, w, hn, ln in product(bits, repeat=9):
        d = stock([a, 0, 1, 0], [[h, r, e, l]], 1, 1, m)
        for i, p in enumerate((w, 0, 1, 0)):
            d[-8, (-2*i) % m, 1, i, int(i != T)] = (1, i), int(i == T), p
        d[-8, m-38, 0, L, 1] = (2, L), 0, ln
        d[-8, m-40, 0, T, 1] = (2, T), an, hn
        tr, _ = run(d, prog, 1, m, stop=68)
        for x, tag, aa, hh, ll in ((0, 0, a, h, l), (34, 2, an, hn, ln)):
            assert tr[x+14][x+14, 0, 0, B, 0][1] == hh
            r ^= ll
            e ^= (1-hh)*ll
            w ^= ll
            assert tr[x+34][x+34, 0, 0, B, 0] == ((0, B), 0, r)
            assert tr[x+34][x+34, 0, 0, D, 0] == ((0, D), 1, e)
            assert tr[x+34][x+34, 0, 1, T, 0] == ((1, T), 1, w)
            assert tr[68][68, 36-x, 0, T, 1] == ((tag, T), aa, hh)
            assert tr[68][68, 38-x, 0, L, 1] == ((tag, L), hh, ll)
        count += 1
    print('two rounds sharing B, E, R and blockers', count)


if __name__ == '__main__':
    local_tests()
    prior()
    single()
    repeated()
    controls()
    other_requests()
    dense()
    twice()
