"""Writer's forward torus countercheck of the reviewer's alternate sensor arrangement."""
from itertools import product
import numpy as np

# Coordinates are (x,y,z), on a side 16 torus. Store absolute digits.
def advance(p,c):
    total = sum(np.roll(c, sign, axis) for sign in (-1,1) for axis in range(3))
    return c, ((total + 1)//3 - p) % 8

N = 0
for e,b in product(range(2), repeat=2):
    for word in product(range(2), repeat=6):
        p = np.full((16,)*3,3,dtype=np.int16)
        c = p.copy()
        p[-2,0,0] -= 1
        p[0,1,0] += 1  # second supply
        p[0,2,0] -= b
        c[0,1,0] -= e
        for site in ((0,1,-2),(1,1,-1),(1,2,0)):
            c[site] += 1
        for t in range(-3,8):
            if t == -2:
                assert c[0,2,0] == 3+b
                assert c[0,1,-1] == c[1,1,0] == 4-e
            if t == -1:
                assert c[0,1,0] == 4
            if t in (-1,4):
                i = 0 if t == -1 else 3
                c[1,0,0] -= word[i]
                c[-1,0,0] -= word[i+1]
                c %= 8
            if t in (1,6):
                c[1-2*word[i+2],0,0] += 4
                c %= 8
            if t in (2,7):
                assert c[0,0,0] == (4,2)[word[i+word[i+2]]]
            p,c = advance(p,c)
        N += 1
assert N == 256
print('Two exact replies in all',N,'cases. S=3+b. Two other sites read 4-e.')
