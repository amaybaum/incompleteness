"""A. Coefficient rows of the native binary update, site order q then p."""
N = 12
ALL = (1 << (2 * N)) - 1
I = tuple(1 << j for j in range(2 * N))
C = tuple(range(1, 11)) + (23,)
FREE = ALL ^ sum(I[i] for i in C)
X, Y = I[0], I[12]


def step(r):
    return tuple(r[(i-1) % N] ^ r[(i+1) % N] ^ r[i+N] for i in range(N)) + r[:N]


def advance(r, n):
    for _ in range(n):
        r = step(r)
    return r


def ray(r, j):
    return r[j % N] ^ r[N + (j-1) % N]


def swap(r):
    return ((r & ((1 << N) - 1)) << N) | (r >> N)


def pair(r, s):
    return (swap(r) & s).bit_count() % 2


def load(r, j, val):
    return r[:j] + (val,) + r[j+1:]


def label(r):
    return '+'.join(('q' if j < N else 'p') + str(j % N) for j in range(24) if r & I[j]) or '0'


def basis(rows):
    piv = {}
    for r in rows:
        while r:
            j = r.bit_length() - 1
            if j in piv:
                r ^= piv[j]
            else:
                piv[j] = r
                break
    return piv


def contains(piv, r):
    while r:
        j = r.bit_length() - 1
        if j not in piv:
            return False
        r ^= piv[j]
    return True


def direct():
    s = I
    for t in range(1, 49):
        s = step(s)
        print('t', t, 'q exact', [i for i in range(N) if s[i] & FREE in (X, Y)],
              'single block X,Y', [(i, label(k)) for i in range(N) for k in (X,Y)
                                    if contains(basis([s[i] & FREE, s[N+i] & FREE]), k)])
        if t <= 7:
            print('    ' + ' '.join(str(i)+'='+label(s[i] & FREE) for i in range(N)))
        if s == I:
            break
    assert s == I


if __name__ == '__main__':
    direct()
