"""the second device further away: height 250, cycles of 700 ticks (64 random histories of two cycles)"""
import numpy as np, chain
rng=np.random.default_rng(5); P,H=700,250
c=[[(int(r[0]),int(r[1]),int(r[2]),tuple(int(x) for x in r[3:])) for r in rng.integers(0,2,(2,7))] for _ in range(64)]
(F,G),_=chain.simulate(c,20+2*(P+4)+H,P,12,H,20); bad=0
for k in range(64):
    ef,eg=chain.expected(c[k],P,12,H,20); bad+=list(F[k])!=ef or list(G[k])!=eg
print('second device at height 250: bad',bad,'of 64')
