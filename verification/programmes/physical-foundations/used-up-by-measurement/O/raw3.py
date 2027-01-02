"""both hands, raw rule in space, random start values outside the rod"""
import numpy as np
from raw import world, watch
from chain import starts, expected
from hands import handtimes
rng=np.random.default_rng(8); n=0
for k in range(4):
    c=[(int(r[0]),int(r[1]),int(r[2]),tuple(int(v) for v in r[3:])) for r in rng.integers(0,2,(2,7))]
    q,m=handtimes(c); hand={}
    for t in q: hand.setdefault(t-10,[]).append((-2,1,-10))
    for t in m: hand.setdefault(t-50,[]).append((-3,0,110))
    X,z0=world(530,60,[],starts(c)[1],[],True,rng,(-7,3,-1,3)); f,g=watch(X,z0,530,[(-1,1,0),(-3,1,60)],hand); n+=(f,g)!=tuple(expected(c))
print('two hands, raw rule, random outside the rod: bad',n,'of 4')
