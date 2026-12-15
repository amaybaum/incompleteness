"""F5 controls only. The flight exclusion and duration replay are on paper."""

from time import monotonic

START = monotonic()

import sys
from resource import RUSAGE_SELF, getrusage

O = (0, 0, 0)
E, W = (1, 0, 0), (-1, 0, 0)
N, S = (0, 1, 0), (0, -1, 0)
U, D = (0, 0, 1), (0, 0, -1)
FACES = (E, W, N, S, U, D)


def require(ok, message):
    if not ok:
        raise AssertionError(message)


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def G(s):
    return (s + 1) // 3


def step(memory, current):
    sites = set(memory) | set(current)
    for p in current:
        sites.update(add(p, d) for d in FACES)
    result = {}
    for p in sites:
        s = sum(current.get(add(p, d), 0) for d in FACES)
        z = (G(s) - memory.get(p, 0) + 32768) % 65536 - 32768
        if z:
            result[p] = z
    return result


def check_window(slices):
    for m, y, z in zip(slices, slices[1:], slices[2:]):
        require(step(m, y) == z, "forward window")
        require(step(z, y) == m, "reverse window")


def stock_controls():
    for sign in (1, -1):
        require(step({}, {O: 2 * sign}) == dict.fromkeys(FACES, sign), "spread")
    wrap = step({}, dict.fromkeys(FACES, -32768))
    require(G(-6 * 32768) == -65536 and O not in wrap, "central wrap")
    print("spread +2 and -2 to six signed units each, wrap at origin 0")

    left = {E: 1, W: 1, N: 1}
    right = {U: 1, D: 1, S: 1}
    past = {O: -1, add(N, E): 1, add(N, W): 1}
    future = {O: -1, add(S, U): 1, add(S, D): 1}
    check_window([past, left, {O: 2}, right, future])
    for m, y in ((past, left), (future, right)):
        require(m[O] == -1 and all(G(v) == 0 for v in y.values()), "input heights")
        require(step({}, y).get(O, 0) == 1, "omit memory")
        require(step(m, {}).get(O, 0) == 1, "omit triple")
        for p in y:
            reduced = y.copy()
            del reduced[p]
            require(step(m, reduced).get(O, 0) == 2, "omit one unit")
    print("transient forward and reverse gains 2, omit memory/triple/one unit 1/1/2")

    a, b = {O: 1, add(E, N): 1}, {E: 1, N: 1}
    window = [a, {}, dict.fromkeys(a, -1), dict.fromkeys(b, -1), {}, b, a, {}]
    check_window(window)
    seed, third, sixth = window[:2], window[3:5], window[6:8]
    shift = [{add(p, E): v for p, v in slot.items()} for slot in seed]
    require(sixth == seed, "K2 return")
    require(third[1] == shift[1] == {} and third[0] != shift[0], "K2 shift")
    print("K2 return at 6, unit shift at 3 rejected by older slot")


def first_root(profile):
    for j in range(4):
        for k in range(4):
            value = profile.get((0, j, k), 0)
            if value:
                return (j, k, 1 if value > 0 else -1)
    return None


def toy(upper, deletions, witness):
    """Check endpoints and a terminal claim for |v - 3u| <= 1, u = 1."""
    lo, hi = 0, upper
    for v in deletions:
        require(lo <= hi and v in (lo, hi), "invalid endpoint")
        if abs(v - 3) <= 1:
            raise ValueError(v)
        if v == lo:
            lo += 1
        else:
            hi -= 1
    if witness is None:
        require(lo > hi, "incomplete exclusion")
    else:
        require(lo <= witness <= hi and abs(witness - 3) <= 1, "bad witness")


def evidence_controls():
    require(first_root({}) is None, "blank profile")
    print("blank profile rejected")
    try:
        toy(4, (4, 3, 2, 1, 0), None)
    except ValueError as exc:
        require(exc.args == (4,), "wrong deletion rejected")
    else:
        raise AssertionError("accepted false deletion")
    toy(4, (), 2)
    toy(1, (0, 1), None)
    print("toy false deletion 4 rejected, witness 2 on [0,4], excluded [0,1]")


if __name__ == "__main__":
    try:
        stock_controls()
        evidence_controls()
    finally:
        usage = getrusage(RUSAGE_SELF)
        print(f"python={sys.version.split()[0]} elapsed_s={monotonic() - START:.6f} "
              f"cpu_s={usage.ru_utime + usage.ru_stime:.6f} "
              f"linux_maxrss_KiB={usage.ru_maxrss}", file=sys.stderr)
