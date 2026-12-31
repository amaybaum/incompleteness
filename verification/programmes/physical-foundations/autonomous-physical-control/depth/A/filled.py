"""All slots occupied, each longitudinal frame at a fixed distance from the others."""
from itertools import product
from collections import deque

assert __debug__
T, B, E, L, R = range(5)
TE, ET, TB, LB, BE, BL = (T, E), (E, T), (T, B), (L, B), (B, E), (B, L)
PROGRAM = ('H', TE, ET, TB, ET, TE, LB, ET, TB, ET, 'H', LB)


def crossing(row, law):
    # The two complete occupants exchange or neither moves.
    for i in range(4):
        if law == 1 or (law == 2 and row[i][1] and row[i+4][1]):
            row[i], row[i+4] = row[i+4], row[i]


def contact(row, i, j):
    it, q, p = row[i]
    jt, y, z = row[j]
    row[i], row[j] = (it, q, p ^ z), (jt, q ^ y, z)


def site(work, flying, inst, law):
    if isinstance(inst, int):
        work[inst], flying[inst] = flying[inst], work[inst]
    elif inst == 'H':
        it, q, p = work[T]
        work[T] = it, p, q
    elif inst is not None:
        contact(work, *inst)
    contact(work, B+4, E+4)
    crossing(work, law)
    crossing(flying, law)


def front(x, m, go):
    c = (x+4) % (m+4) - 4
    if c < 0 or c >= m-4:
        return (c+4) % m
    if c < 12:
        return PROGRAM[c]
    if go and c < 14:
        return (BL, BE)[c-12]
    return BE


def expected(a, ps, go, j):
    h, r, e, l = ps
    e ^= h*r
    row = [(a, h), (h, r), (1, e), (0, l)]
    if go:
        row[B] = h, r ^ l ^ e
        row[E] = 1 ^ h, e
        row[L] = h, l
    return [(('job', j, i), q, p) for i, (q, p) in enumerate(row)]


def trial(m, go, jobs, bg, *, full=False, overrun=False, late=False):
    # Active z=0 station. Inactive z sections can be retained or factored out.
    k = len(jobs)
    assert m >= 16+2*go and m % 2 == 0 and 4*k <= m
    assert len(bg) == 8

    def other(z, v):
        return [((v, z, i), 0, (v+z+i) % 2) for i in range(8)]

    field = [other(z, 0) for z in range(m)]
    field[0] = [((0, 0, i), int(i == R), p) for i, p in enumerate(bg)]
    flying = deque(other(z, 1) for z in range(m))
    for j, (a, h, r, e, l) in enumerate(jobs):
        for i, (q, p) in enumerate(((a, h), (0, r), (1, e), (0, l))):
            flying[(-4*j-i) % m][i] = ('job', j, i), q, p
    field0, fly0 = [u[:] for u in field], [u[:] for u in flying]
    want = [u[:] for u in fly0]
    n = k + int(overrun)
    for j in range(n):
        for c in range(-4, m):
            x = c + j*(m+4)
            inst = front(x, m, go)
            # Program at x, supplied on the other z's as C(B,E).
            z0 = (-4-x) % m
            opening = (z0 + (x+4) + int(late)) % m
            if full:
                for z in range(m):
                    site(field[z], flying[z], inst if z == opening else BE, 2)
            else:
                assert not late
                site(field[0], flying[0], inst, 2)
            flying.rotate(1)
        if late:
            continue
        assert field == field0
        if j < k:
            a, *ps = jobs[j]
            for i, p in enumerate(expected(a, ps, go, j)):
                want[(-4*j-i) % m][i] = p
        else:
            # In this one control no receiver is enabled. Round five sees
            # the first physical output again and toggles the note away.
            assert not go and k == 4 and m == 16
            for i in range(4):
                want[(-i) % m][i] = fly0[(-i) % m][i]
        for z, old in enumerate(want):
            assert flying[(z+4*(j+1)) % m] == old
    if late:
        # No bend intercepts these rays at the intended times. Off-axis
        # travellers can still meet a misplaced pulse, so inspect all tags.
        return field, list(flying)
    return field, list(flying)


def checks():
    rows = 0
    for go in (False, True):
        for u in product((0, 1), repeat=13):
            trial(16+2*go, go, [u[:5]], u[5:])
            rows += 1
    print('single cycles, every a and twelve participating p, two modes', rows)

    total = 0
    for k in (1, 2, 5, 9):
        for go in (False, True):
            for extra in (0, 2):
                m = max(16+2*go, 4*k) + extra
                jobs = [tuple((j >> i) % 2 for i in range(5)) for j in range(1, k+1)]
                bg = tuple(i % 2 for i in range(8))
                assert trial(m, go, jobs, bg, full=True) == trial(m, go, jobs, bg)
                total += 1
    print('full z histories matching factored runs', total)
    for row in product((0, 1), repeat=5):
        trial(16, False, [row]*4, (1,)*8, full=True, overrun=True)
    print('fifth-round erasures verified', 32)


def after_release():
    for k in (1, 5):
        m = max(16, 4*k)
        for a, h, r, e, l in product((0, 1), repeat=5):
            jobs = [(a, h ^ (j % 2), r, e, l) for j in range(k)]
            station, flight = trial(m, False, jobs, (1,)*8)
            for j, (_, bit, *_) in enumerate(jobs):
                f = deque([x[:] for x in flight])
                s = station[0][:]
                for _ in range((1-4*(k-j)) % m):
                    site(s, f[0], BE, 2)
                    f.rotate(1)
                site(s, f[0], B, 2)
                f.rotate(1)
                site(s, f[0], BL, 2)
                assert s[B][:2] == (('job', j, B), bit)
                assert s[L][1] == bit
    print('separate continuations reading a nominated released note', (1+5)*32)


def longer():
    # First prospective sequence. It allows absent front pulses on idle ticks.
    for a, h, r, e, l, w, x, y, z in product((0, 1), repeat=9):
        row = [(i, q, p) for i, (q, p) in enumerate(zip(
            (a, 0, 1, 0, 1, 0, 0, 0), (h, r, e, l, w, x, y, z)))]
        expected_row = row[:]
        expected_row[B] = B, h, r
        expected_row[E] = E, 1, e ^ (h*r)
        bookends = [ET, None] if a else []
        ops = ['H', None, TB, None, TB, TB, ET, None, TB, TB, ET, None,
               (B, T), ET, TB, (B, T), (E, B), 'H']
        for op in bookends + ops + bookends:
            site(row, [(i, 0, 0) for i in range(8)], op, 2)
        assert row == expected_row
    print('initial longer sequence', 512)


def failures():
    counts = {}
    late = 0
    for u in product((0, 1), repeat=9):
        a, h, r, e, l, w, x, y, z = u
        original = [(i, q, p) for i, (q, p) in enumerate(zip(
            (a, 0, 1, 0, 1, 0, 0, 0), (h, r, e, l, w, x, y, z)))]
        for name in ('D', 'still', 'always', 'R zero', 'rear B one', 'L one', 'substitute'):
            row = original[:]
            if name in ('R zero', 'rear B one', 'L one'):
                i = {'R zero': R, 'rear B one': B+4, 'L one': L}[name]
                row[i] = i, 1 ^ row[i][1], row[i][2]
            for t, op in enumerate(PROGRAM):
                if t == 3 and name == 'substitute':
                    op = BE
                before = row[T][0]
                site(row, [(i, 0, 0) for i in range(8)], op,
                     {'still': 0, 'always': 1}.get(name, 2))
                if name == 'D':
                    mask = (h, h, 1, 1, h, h, h, 1-h, 1-h, h, a, a)
                    assert (row[T][0] != before) == mask[t]
            if name == 'still':
                assert row[T] == (T, a ^ r, h) and row[B] == (B, h, r)
            counts[name] = counts.get(name, 0) + int(row[T] == original[T]
                                                     and row[B][0:2] == (B, h))
        _, flight = trial(16, False, [u[:5]], (0,)*4 + (w, x, y, z), full=True, late=True)
        late += (flight[4][T] == (('job', 0, T), a, h)
                 and flight[3][B][:2] == (('job', 0, B), h))
    print('T restored and tagged B note, of 512', counts)
    print('one-site phase error, of 512 at nominated exits', late)


if __name__ == '__main__':
    checks()
    failures()
    longer()
    after_release()
