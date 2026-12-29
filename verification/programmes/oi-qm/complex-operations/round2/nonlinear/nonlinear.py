"""Exact replay for nonlinear.md. Standard Python 3.10+, run without -O."""
from itertools import product
from collections import Counter
from functools import lru_cache

ZERO = (0, 0, 0)
N = (1, 0, -2)
DIGITS = range(-2, 3)


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def scatter(n, reflect, v):
    # Momentum tangent to the reflecting plane is unchanged in normalized units.
    d = dot(n, n)
    t = 2*dot(n, v) if reflect else 0
    return tuple(d*x - t*k for x, k in zip(v, n))


def program(word):
    for letter in word:
        mirror = (N, letter == 'B')
        yield mirror
        yield {'I': (1, 2, 3), 'A': (2, -1, 3), 'B': (-2, 1, 3)}[letter]
        yield mirror


@lru_cache(maxsize=8192)
def transition(gate, packet):
    v, c = packet[:3], packet[3:]
    if len(gate) == 3:
        return tuple((1 if k > 0 else -1)*v[abs(k)-1] for k in gate) + c
    if len(gate) == 1:  # detector, coin digit in c[1], carry in c[0]
        t = (c[0] + v[gate[0]] - 2*c[1])//5
        return (int(t >= 0), 0, 0, t, 0, 0)
    raw = tuple(a+b for a, b in zip(scatter(*gate, v), c))
    carry = tuple((x+2)//5 for x in raw)
    return tuple(x-5*y for x, y in zip(raw, carry)) + carry


def collision(gate, p, spare, reverse=False):
    # XOR on signed six-bit fields. All live values fit.
    if reverse:
        p, spare = spare, p
    out = tuple((a ^ b) for a, b in zip(transition(gate, p), spare))
    return (p, out) if reverse else (out, p)


def row(word, start, detector=None, undo=False):
    # Time slices of active row. The northbound input is always blank.
    gates = list(program(word))
    width = 2*len(word)+1
    tape = [start]+[ZERO]*(width-1)
    state = [ZERO]*len(gates)
    if detector is not None:
        axis, bit, coins = detector
        gates.append((axis,))
        state.append((bit-1, 0, 0))
    result = []
    active = {}
    for tick in range(width+len(gates)):
        if tick < width:
            active[0] = tape[tick]
        following = {}
        for i, msg in active.items():
            if i == len(gates):
                result.append(msg)
                continue
            if detector is not None and i == len(gates)-1:
                state[i] = (state[i][0], coins[tick-i], 0)
            p = msg + state[i]
            if undo:
                out, waste = collision(gates[i], p, ZERO+ZERO)
                assert collision(gates[i], out, waste, True) == (p, ZERO+ZERO)
            else:
                out = transition(gates[i], p)
            following[i+1], state[i] = out[:3], out[3:]
        active = following
    assert len(result) == width
    assert all(c == ZERO for c in (state if detector is None else state[:-1]))
    return result


def ref(word, xyz):
    # Independent target from U, W, with numerator scaling by 25 per slot.
    for letter in word:
        x, y, z = xyz
        if letter == 'I':
            xyz = (25*x, 25*y, 25*z)
        elif letter == 'A':
            xyz = (25*y, -25*x, 25*z)
        else:
            u, w = 3*x+4*z, -4*x+3*z
            xyz = (-15*y-4*w, 5*u, -20*y+3*w)
    return xyz


def probabilities(tape, axis):
    # Count coin strings exactly by reachable detector carry.
    length = (len(tape)-1)//2
    skip = 2*(length//2)
    assert all(v == ZERO for v in tape[:skip])
    counts = {-1: 1, 0: 1}
    for i, v in enumerate(tape):
        following = Counter()
        for c, multiplicity in counts.items():
            for coin in (DIGITS if skip <= i < len(tape)-1 else (0,)):
                out = transition((axis,), v+(c, coin, 0))
                following[out[3]] += multiplicity
        counts = following
    assert set(counts) <= {-1, 0}
    return counts[0], sum(counts.values())


def check(word, start):
    tape = row(word, start, undo=len(word) <= 5)
    xyz = tuple(sum(v*5**i for i, v in enumerate(column)) for column in zip(*tape))
    assert xyz == ref(word, start)
    den = 25**len(word)
    assert dot(xyz, xyz) == den*den
    for axis, x in enumerate(xyz):
        num, total = probabilities(tape, axis)
        assert total == 2 * 25**((len(word)+1)//2)
        assert num*2*den == total*(den+x)
    return xyz


north = (0, 0, 1)
if __name__ == '__main__':
    assert __debug__
    trials = 0
    for gate in ((N, False), (N, True)):
        for p in product(DIGITS, DIGITS, DIGITS, *([range(-4, 5)]*3)):
            out, waste = collision(gate, p, (1, -1, 2, -2, 3, -3))
            assert collision(gate, out, waste, True) == (p, (1, -1, 2, -2, 3, -3))
            assert all(x in DIGITS for x in transition(gate, p)[:3])
            assert max(map(abs, transition(gate, p)[3:])) <= 4
            trials += 1
    print('Local mixer inputs with inverse and range checks', trials)
    trials = 0
    for length in range(6):
        for w in product('IAB', repeat=length):
            for axis in range(3):
                for sign in (-1, 1):
                    check(w, tuple(sign*int(i == axis) for i in range(3)))
                    trials += 1
    print('Axis preparations x all words through length 5', trials)
    for axis in range(3):
        for k in (0, 1):
            word = 'AB'
            hits = sum(row(word, north, (axis, k, coins+(0,)), True)[-1][0]
                       for coins in product(DIGITS, repeat=4))
            target = ref(word, north)[axis]
            assert hits == (625+target+k)//2
    print('Direct detector paths for AB, all axes and coins', 3*2*625)
    for bits in product((0, 1), repeat=5):
        for j in range(5):
            word = ''.join((('AA' if b else 'II') + ('BB' if i == j else 'II'))*2
                           for i, b in enumerate(bits))
            z = check(word, north)[2]
            den = 25**len(word)
            assert (den+z)*625 == 2*den*(49 if bits[j] else 625)
    print('Five-block cases 160, P(+|0) = 1, P(+|1) = 49/625')
    check('AABB'*32, north)
    print('Repeated half-turn pair 32 times, all three readouts exact')

    for length in range(1, 129):
        word = ('BA'*64)[:length]
        runs = (length+1)//2
        z = ref(word, north)[2]
        divisor = 25**(length-runs)
        assert z%divisor == 0 and (z//divisor)%5 == pow(4, runs, 5)
    print('Alternating words attain the coin denominator bound at lengths 1 to 128')
