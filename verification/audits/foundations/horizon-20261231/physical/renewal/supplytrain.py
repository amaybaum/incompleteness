"""Direct bit-parallel q=2 evolution on cubes surrounded by zeros."""
from itertools import product


def update(old, now, width, mask):
    # The exterior stays zero since an exterior cell has at most one
    # neighbour in the cube. Drop row and layer wraparound explicitly.
    low = mid = high = 0
    for shift in (1, width, width**2):
        blocks = (1 << width**3) - 1
        start = ((blocks // ((1 << (width*shift))-1)) * ((1 << shift)-1))
        for v in ((now >> shift) & ~(start << (shift*(width-1))),
                  (now << shift) & ~start & mask):
            carry = low & v
            high ^= mid & carry
            mid ^= carry
            low ^= v
    # Neighbour counts two, three and four toggle the old bit.
    return old ^ ((mid & ~high) | (high & ~(mid | low)))


def trial(word, dense=False, omit=False):
    tmax = len(word) if dense else 5*len(word)
    radius = tmax+1
    w = radius*2+1
    mask = (1 << w**3)-1
    centre = w**3//2
    target, pointer = 1 << centre, 1 << (centre+w)
    ready = target | (0 if omit else target << 1)
    local = target
    for s in (1, w, w*w):
        local |= (target << s) | (target >> s)
    ones = {i+1 if dense else 5*i+2 for i, b in enumerate(word) if b}

    def frame(t):
        rows = {}
        for k in range(-2*radius, 2*radius+1):
            rows[k] = sum(1 << (i-k-t+radius) for i in ones if abs(i-k-t) <= radius)
        return ready ^ int(''.join(format(rows[y+z], f'0{w}b')
                                  for z in range(radius, -radius-1, -1)
                                  for y in range(radius, -radius-1, -1)), 2)

    a, b = frame(-1), frame(0)
    causal = 0
    for t in range(tmax):
        if not dense and t % 5 == 0:
            assert a & local == b & local == ready
        expected = (t+1) in ones
        assert bool(b & pointer) == expected
        c = update(a, b, w, mask)
        assert bool(c & target) != expected
        changed = update(a, b ^ pointer, w, mask)
        assert bool((changed ^ c) & target) != omit
        causal += int(bool((changed ^ c) & target))
        a, b = b, c
    if not dense:
        assert a & local == b & local == ready
    return causal


def check():
    count = dense = 0
    for n in range(1, 5):
        for word in product((0, 1), repeat=n):
            count += trial(word)
            assert trial(word, omit=True) == 0
    for word in product((0, 1), repeat=8):
        dense += trial(word, dense=True)
        assert trial(word, dense=True, omit=True) == 0
    assert count == 490 and dense == 2048
    print("30 spaced words,", count, "ticks, 256 dense words,", dense, "ticks")
    print("All pointer flips decisive with tag, none decisive in matched untagged controls")


if __name__ == "__main__":
    check()
