"""Finite exact checks for C. Stationary data spectators suppressed."""
from itertools import permutations, product

T, D, B, L, R = range(5)
A = range(5)
drift = "drift"
idle = "idle"


def bits(n):
    return product((0, 1), repeat=n)


def h(i):
    return ("h", i)


def c(i, j):
    return ("c", i, j)


def fan(i):
    return ("fan", i)


def tick(s, gate, law):
    # Frame follows the common longitudinal translation.
    if gate == idle:
        return
    if gate == drift:
        if law == "R":
            return
        a, b = s[L], s[R]
        if a is None or b is None:
            if (a or b) and (a or b)[0]:
                s[L], s[R] = b, a
        elif law == "E":
            if a[0] == b[0] == 1:
                s[L], s[R] = b, a
            elif a[0] != b[0]:
                s[L] = (b[0], a[1], a[2])
                s[R] = (a[0], b[1], b[2])
        return
    op, i, *rest = gate
    if s[i] is None:
        return
    if op == "fan":
        tick(s, c(i, L), law)
        tick(s, c(i, R), law)
        return
    a, u, name = s[i]
    if op == "h":
        s[i] = (u, a, name)
    else:
        j, = rest
        if s[j] is not None:
            b, v, tag = s[j]
            s[i], s[j] = (a, u ^ v, name), (a ^ b, v, tag)


def run(s, word, law="E"):
    out = s.copy()
    for gate in word:
        tick(out, gate, law)
    return out


def frame(q, p):
    return [None if a is None else (a, b, i)
            for i, (a, b) in enumerate(zip(q, p))]


def xor_q(s, i, x):
    out = s.copy()
    a, u, name = s[i]
    out[i] = (a ^ x, u, name)
    return out


def reversible():
    alphabet = [None] + list(bits(2))
    gates = [idle] + [h(i) for i in A] + [c(*ij) for ij in permutations(A, 2)]
    gates += [fan(i) for i in (T, D, B)]
    count = 0
    for row in product(alphabet, repeat=5):
        s = [None if a is None else (*a, i) for i, a in enumerate(row)]
        for gate, law in [(g, "R") for g in gates] + [(drift, m) for m in "RJE"]:
            assert run(s, [gate, gate], law) == s
            count += 1
    print("local involutions, including emptiness", count)


def controls():
    start = [h(T), c(T, L)]
    finish = start[::-1]
    for a, u, d, b, v, r in bits(6):
        s = frame([a, 1, 0, 0, 0], [u, d, b, v, r])
        m = run(s, start)
        assert m[T][:2] == (u, a ^ v) and m[L][:2] == (u, v)
        assert run(m, [h(T)])[T][:2] == (a ^ v, u)
        assert run(m, finish) == s
        copy = run(m, [c(L, B)] + finish)
        assert copy[T][:2] == (a ^ b, u) and copy[B][0] == u
        for f in (0, 1, m[L][0], 1 ^ m[L][0]):
            forced = run(m, [c(D, B) if f else idle] + finish)
            assert forced[T] == s[T] and forced[B][0] == f
    print("temporary, reverse, surviving copy, two fixed and two adaptive choices", 64)


def vacancy():
    total = 0
    for a, u, d, b, v, side, q, detector in bits(8):
        qv = [a, 0, 0, None, None]
        qv[L + side] = q
        s = frame(qv, [u, d, b, v, v])
        for law in "RJE":
            for delay in range(4):
                word = [h(T), fan(T)] + [drift] * delay + [fan(T), h(T)]
                x = run(s, word, law)
                pos = side ^ (int(law != "R") * (delay % 2) * (q ^ u))
                assert x[T] == s[T] and x[L + pos] == s[L + side]
                y = run(x, [idle] * 5 + [c(L + detector, B), c(B, D)], law)
                assert y[T] == s[T] and y[B][0] == y[D][0] == q * (pos == detector)
                total += 1
    for a, u, d, b in bits(4):
        s = frame([a, 0, 0, None, None], [u, d, b, 0, 0])
        w = [h(T), fan(T), drift, fan(T), h(T), c(L, B), c(B, D)]
        assert run(s, w) == frame([a, 0, 0, None, None], [u, d, b ^ d, 0, 0])
    print("lone meter cases", total, "missing meter", 16)


def add(i, j):
    return [c(i, L), drift, c(R, j), drift, c(R, j), c(i, L)]


def full():
    short = [h(T), c(T, L), drift, c(T, L), h(T)]
    long = [h(T)] + add(T, B) + [h(T)]
    clean = long + add(B, D) + add(D, B)
    assert len(clean) == 20
    n = 0
    for q in bits(5):
        for p in bits(5):
            s = frame(q, p)
            if q[R] == 0:
                u = p[T]
                x = run(s, short)
                assert x == xor_q(xor_q(s, L, q[L] ^ u), R, q[L] ^ u)
                if q[L] == 0:
                    y = run(x, [c(R, L)])
                    assert all(y[i] == s[i] for i in A if i != R)
                    assert y[R] == (u, p[R] ^ p[L], R)
                    for i, j in permutations([T, D, B], 2):
                        assert run(s, add(i, j)) == xor_q(s, j, q[i])
                    assert run(s, long) == xor_q(s, B, u)
                    assert run(s, long * 2) == s
                    for law in ("R", "J"):
                        assert run(s, short, law) == s
                        assert run(s, long, law) == s
                    if q[B] == q[D] == 0:
                        assert run(s, clean) == xor_q(s, D, u)
                    n += 1
    print("short with qR zero", 512, "both zero", n, "clean 20-tick resets", 64)


def calibrate():
    one = [h(L), drift, h(T), c(T, L), h(T), c(L, B), c(R, D)]
    two = [h(L), drift, c(D, R), drift, h(T), c(T, R), h(T), c(R, B)]
    scores = [0] * 5
    for a, u, d, b, v, w in bits(6):
        s = frame([a, 1, 1, 0, 1], [u, d, b, v, w])
        x = run(s, one)
        assert x[B][0] == u and x[D][0] == 1 ^ v
        assert x[T][:2] == (a ^ (v & w), u)
        scores[0] += x[D][0]
        scores[1] += x[T] == s[T]
        y = run(s, two)
        assert y[B][0] == u and y[T] == s[T]
        scores[2] += 1
        z = run(xor_q(s, D, 1), two)
        assert z[B][0] == u and z[T][:2] == (a ^ w, u)
        scores[3] += z[T] == s[T]
        z = run(y, two)
        scores[4] += z[T] == s[T] and z[B][0] == u
    print("calibration /64: herald, one success, two success, bad donor, direct rerun", *scores)


def times(k):
    count = [0, 0, 0, 0]
    for u, *v in bits(k + 1):
        aux = list(range(3, 3 + k))
        s = frame([0, 1, 1] + [0] * k, [u, 0, 0] + v)
        guess = None
        for x in bits(k):
            word = [c(i, T) for i, z in zip(aux, x) if z] + [h(i) for i in aux]
            y = run(s, word, "R")
            assert y[T] == s[T]
            assert [y[i][0] for i in aux] == [r ^ (u & z) for r, z in zip(v, x)]
            if all(y[i][0] == 0 for i in aux):
                count[0] += 1
                count[1] += u
                if guess is None:
                    guess = y[B][0]
            assert run(y, word[::-1], "R") == s
        if guess is None:
            guess = run(s, [c(D, B)], "R")[B][0]
        count[2] += guess == u
        count[3] += 1
    assert count == [2 << k, 1 << k, (2 << k) - 1, 2 << k]
    print("k", k, "all hits, correct hits, correct first with fallback, starts", *count)


def nested(k):
    # Follow only the R letters on one target, one one, and k auxiliary lanes.
    first_error = hits = correct = 0
    for u, d, *v in bits(k + 2):
        s = frame([0, 1] + [0] * k, [u, d] + v)
        seen = False
        for j in range(k + 1):
            i = j + 1
            word = [] if j == 0 else [c(i, T), h(i), c(D, i)]
            rest = range(i + 1, k + 2)
            word += [h(x) for x in rest]
            y = run(s, word, "R")
            assert y[T] == s[T] and run(y, word[::-1], "R") == s
            if all(y[x][0] == 0 for x in rest):
                hits += 1
                correct += int(y[i][0] == u)
                if not seen:
                    first_error += y[i][0] != u
                    seen = True
        assert seen
    assert first_error == 2 and 2 * correct == hits
    print("nested opportunities", k + 1, "hits, correct, first errors, starts",
          hits, correct, first_error, 1 << (k + 2))


def adverse():
    # Wrong initial velocity, missing second particle, early release and reset.
    for a, u, d, b, v, w in bits(6):
        s = frame([a, 0, 0, 0, 1], [u, d, b, v, w])
        word = [h(T), c(T, L), drift, c(T, L), h(T)]
        z = run(s, word)
        assert z[T][:2] == (a ^ (u & (v ^ w)), u) and z[R][0] == u
        s[R] = None
        z = run(s, word + [c(R, B)])
        assert z[T][:2] == (a ^ (u & v), u) and z[B][0] == u
        s[R] = (0, w, R)
        assert run(s, word[:-1])[T][:2] == (u, a)
        assert run(s, word + [idle] * 9)[T] == s[T]
        assert run(s, word * 2) == s
        assert run(s, word[:3] + [drift] + word[3:]) == s
    print("wrong q, absent particle, early and late cuts, inverse, extra drift", 64)


def saved():
    for u, d, b, v, r in bits(5):
        s = frame([0, 1, 1, 0, 0], [u, d, b, v, r])
        w = [h(L), c(L, R), h(L), c(L, T), h(L)]
        x = run(s, w, "R")
        assert x[R][0] == v and x[L][0] == u ^ v
        assert x[T][:2] == (r, u)
    print("earlier flag retained by material copy", 32)


if __name__ == "__main__":
    assert __debug__
    reversible()
    controls()
    vacancy()
    full()
    calibrate()
    for width in range(1, 8):
        times(width)
    for width in range(8):
        nested(width)
    adverse()
    saved()
