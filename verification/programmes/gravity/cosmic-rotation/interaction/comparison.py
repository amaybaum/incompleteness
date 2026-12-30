"""One physical comparison. All evolution and table tests use integers."""
from itertools import product
import json
import numpy as np


def check(ok):
    if not np.all(ok):
        raise ArithmeticError("comparison failed")


X, Y = (6, -6, -3, 1), (-5, 6, 3, -1)
devices = {
    "compare": (-18, 18, (-9, -2, 11), (-7, -1, 8), (1, 5, -6)),
    "scramble": (0, 5, (-14, 17, -3), (-20, -1, 21), (9, -19, 10)),
    "gate_off": (0, 0, (-9, -2, 11), (-7, -1, 8), (1, 5, -6)),
}


def formula(device):
    g, h, a, b, c = devices[device]
    check([sum(w) == 0 for w in (a, b, c)])
    def wraps(v, w):
        return sum((24+v+i)//48 for i in w)
    def event(x, y):
        u = wraps(g+y, b)
        v = wraps(g+x-16*u, a)
        w = wraps(h+y-16*u, c)
        return (24+x+h-b[0]-16*(2*u+v+w)) % 48
    return np.array([[event(x, y) for y in Y+(0,)] for x in X+(0,)])


def replay(device, distance, direction, mirror):
    g, h, a, b, c = devices[device]
    x, y, s = np.ogrid[:12, :12, -48:48]
    z = (direction*s-x-y) % 4
    v = (mirror*y) % 4
    cos = np.array([1, 0, -1, 0], dtype=np.int16)
    template = ((1-2*(v % 2))*((x+v) % 2)*cos[z]
                + (1-2*(z % 2))*((v+z) % 4 == 1)*cos[x % 4]
                + (1-2*(x % 2))*((z+x) % 4 == 3)*cos[v])
    factor = 8 if mirror else 1
    template = template if mirror else 0
    clock = sum((s == k)*np.array(w)[(x-y) % 3]
                for k, w in enumerate((a, b, c), 1))
    def balance(code, i):
        if i == 4:
            return [0]*4
        return [code[i], *code[:i], *code[i+1:]]
    train = np.zeros((25, 96), dtype=np.int16)
    for k, (i, j) in enumerate(product(range(5), repeat=2)):
        train[k, 48-4*np.arange(4)] = balance(X, i)
        train[k, 50-4*np.arange(4)] = balance(Y, j)
    check((train**2).sum(axis=1).reshape(5, 5)[:4, :4] == 153)
    def lift(t):
        raw = (24+np.roll(train, t, axis=1)[:, None, None, :]
               + g*(s+t == 2)+h*(s+t == 4)+clock*cos[(t-s % 2) % 4])
        return (factor*raw+(3 if mirror else 0)
                + (1 if t % 4 < 2 else -1)*template).astype(np.int16)
    q = 48*factor
    prev, raw = lift(-distance), lift(1-distance)
    for initial in (prev, raw):
        check((initial >= 0) & (initial < q))
    for t in range(2-distance, 3):
        total = np.zeros_like(raw)
        for k in (-1, 1):
            layer = np.roll(raw, k*direction, axis=3)
            total += layer+np.roll(layer, k, axis=1)+np.roll(layer, k, axis=2)
        prev, raw = raw, ((total+1)//3-prev) % q
        if t in (-1, 0):
            check(raw == lift(t) % q)
    result = raw[:, 0, 0, 50].reshape(5, 5)
    check(result//factor == formula(device))
    check((result < 32*factor) == (formula(device) < 32))
    return result.size


if __name__ == "__main__":
    table = {k: formula(k) for k in devices}
    check(table["compare"][:4, :4] == [[7, 23, 39, 39], [43, 43, 11, 27],
                                        [46, 30, 46, 30], [2, 34, 2, 34]])
    for i, (r, s) in enumerate(((1, 1), (-1, -1), (-1, 1), (1, -1))):
        for name, first in (("compare", r), ("scramble", -r)):
            check(2*(table[name][i, :4] < 32)-1 == [first, s, -s, -first])
        check(table["gate_off"][i] == 31+X[i])
    count = sum(replay(*args) for args in
                product(devices, (12, 19), (-1, 1), (-1, 0, 1)))
    print(json.dumps({"raw_events": count, "values": {k: v.tolist() for k, v in table.items()}},
                     sort_keys=True, indent=2))
