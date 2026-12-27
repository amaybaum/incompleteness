"""Independent finite equations for the nine terminal fibres, after summing
each triple over its two prescribed readings. No conditional scaling."""
from collections import Counter
from itertools import product
states = list(product(range(3), repeat=2))
w = dict(zip(states, [5,1,0,0,2,0,0,0,1]))
v = {p: -2 if p == (2,1) else 1 for p in states}
seed = Counter()
for a,b,c in product(states,repeat=3):
    if any((a[i]+b[i]+c[i])%3 for i in (0,1)):
        continue
    seed[(a[0]-b[0])%3,(b[1]-a[1])%3] += w[a]*w[b]*w[c]
print("T", [seed[p] for p in states])
joined = Counter()
for a,b in product(states,repeat=2):
    if a[0] == b[0]:
        joined[a[0], (a[1]+b[1])%3] += seed[a]*seed[b]
print("X", [joined[p] for p in states])
branch, offsets = Counter(), Counter()
for a,b,c,d in product(states,repeat=4):
    if a[0] != b[0] or c[0] != d[0] or (a[1]+b[1]-c[1]-d[1])%3:
        continue
    x,y = (a[0]+c[0])%3, (a[1]+b[1])%3
    mass = seed[a]*seed[b]*seed[c]*seed[d]
    branch[x,y] += mass
    for i,j in states:
        offsets[(i-x)%3,(j+y)%3] += mass*v[i,j]
print("Y", [branch[p] for p in states])
print("end", [offsets[p] for p in states], "over", 6*9**12)
assert offsets[2,1] == -662681250 and 6*9**12 == 1694577218886
