"""chain on the raw rule with random start values outside the rod -7<=x<=3, -1<=y<=3"""
import numpy as np
from raw import world, watch
from chain import starts, expected
rng=np.random.default_rng(21); bad=0
for k in range(3):
    cyc=[(int(r[0]),int(r[1]),int(r[2]),tuple(int(v) for v in r[3:])) for r in rng.integers(0,2,(2,7))]
    X,z0=world(530,60,*starts(cyc),True,rng,(-7,3,-1,3)); f,g=watch(X,z0,530,[(-1,1,0),(-3,1,60)]); bad+=(f,g)!=tuple(expected(cyc))
print('chain, random outside the rod of 11x5 columns: bad',bad,'of 3')
