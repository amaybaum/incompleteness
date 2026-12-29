import itertools, collections
from t3 import *
for r in range(3):
    for c in range(3):
        D = collections.Counter(); n = ncoins(r, c)
        for co in itertools.product((0, 1), repeat=n):
            a, b = play(r, c, co); D[tuple(a), tuple(b)] += 1
        print(r, c, n, dict(D))
