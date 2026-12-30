"""A revised analyzer. Disjoint sector words with no boundary ambiguity."""
from itertools import product
from collections import Counter
import numpy as np

PATTERN = (2, 0, 1, 1, 0, 1, 1, 2,
           1, 2, 0, 1, 1, 0, 2, 1,
           0, 1, 2, 1, 0, 1, 1, 2)
OLD = (2, 1, 1, 0)


def value(t, s, mask=PATTERN):
    return (8*(t//8+mask[t % len(mask)]-s)+4*((t % 8)//4)) % 48


def codes(mask):
    return [[sum(int(value(t, s, mask) < 24) << (11-j)
                 for j, t in enumerate(range(r, 24, 2)))
             for s in range(6)] for r in range(2)]


BOOK = codes(PATTERN)
assert BOOK == [[4074, 3579, 2239, 21, 516, 1856],
                [3952, 2046, 479, 143, 2049, 3616]]


def read(clicks):
    # Start from idle. A register of 12 bits, updated once per two ticks.
    reg = 4095
    for j, bit in enumerate(clicks):
        reg = (reg*2 + int(bit)) % 4096
        if reg in BOOK[0]:
            yield j, int(((reg >> 2) ^ reg) & 1)


def service():
    count = 0
    for s, b, j in product(range(6), repeat=3):
        def hist(mask):
            return Counter(value(8*j+r, s-b, mask) for r in range(8))
        assert hist(PATTERN) == hist(OLD)
        count += 1
    for t, s in product(range(24), range(6)):
        assert value(t+24, s) == (value(t, s)+24) % 48
    # The full fixed-slot click law agrees, the full raw record changes.
    for s in range(6):
        def table(mask, clicks):
            def read(j,r):
                x = value(8*j+r, s, mask)
                return int(x < 24) if clicks else x
            return Counter(tuple(read(j,r) for j in range(6)) for r in range(8))
        assert table(PATTERN, True) == table(OLD, True)
        assert table(PATTERN, False) != table(OLD, False)
    return count


def overlap(book):
    valid = set(book[0]+book[1])
    cases = hits = 0
    for sector in book:
        for a,b,k in product(sector+[4095], sector+[4095], range(1,12)):
            cases += 1
            hits += ((4096*a+b) >> k) % 4096 in valid
    return cases, hits


def verify():
    words = np.array(list(product(range(6), repeat=3)), dtype=np.int64)
    l = np.arange(-200,200)[None,:]
    def seed(t):
        u, v = t-l, t+l
        labels = words[:, (u[0]//48)%3]
        left = (-u-8*labels)*((u>=0) & (u<144))
        right = (2*v-v%4+8*np.array(PATTERN)[v%24])*((v>=0) & (v<144))
        return (left+right) % 48
    a,b = seed(-2),seed(-1)
    out = []
    for t in range(144):
        a,b = b,(np.roll(b,1,1)+np.roll(b,-1,1)-a)%48
        assert np.array_equal(b[:,200], value(t, words[:,t//48]))
        out.append(b[:,200]<24)
    for seq, trace in zip(words, np.asarray(out).T):
        aim = [(12*j+11, int(seq[j//2] % 3 == 1)) for j in range(6)]
        for r in range(2):
            assert list(read(list(trace[r::2])+[True]*12)) == (aim if r==0 else [])
    return len(words)*2


def run():
    assert overlap(BOOK) == (1078,0)
    assert len(set(BOOK[0]+BOOK[1])) == 12
    failed = overlap(codes(OLD))[1]
    assert failed > 0
    return dict(histograms=service(), sector_runs=verify(), windows=1078,
                false_locks=0, misaligned_matches_original=failed, codes=BOOK)


if __name__ == '__main__':
    import json
    print(json.dumps(run(), sort_keys=True))
