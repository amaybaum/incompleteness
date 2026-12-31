"""Physical states for the tetrahedral rule. No injection or controller at run time."""
from functools import lru_cache
from itertools import product
import sys
if not __debug__:
    sys.exit('Keep assertions enabled.')
bits=(0,1)
W=((0xca53,0x33cc,0x9669,0x6ff6),(0x35ac,0xcc33,0x9669,0x6ff6))

def cat(seq):
    return sum((W[b] for b in seq),())

@lru_cache(None)
def face(x,y):
    """Return the physical vertex toggles due to all cubes at one interface."""
    r=0
    for n in (0,1,2,4,5,6,8,9,10):
        a,b=33<<n,18<<n
        if (x&a==a and y&b==b) or (x&b==b and y&a==a):
            r^=a|b
    return r

def tick(s):
    """Keep the interior only. Each surviving site's complete cone is present."""
    u=[face(a,b) for a,b in zip(s,s[1:])]
    return tuple(a^b for a,b in zip(u,u[1:]))

def closed(s):
    return tick((0,)+s+(0,))

def opened(s):
    """Right boundary blank, discard one left slice. Offset x increases by one."""
    return tick(s+(0,))

def flip(s,index,j):
    return tuple(x^(1<<j) if i==index%len(s) else x for i,x in enumerate(s))

def opposite(r):
    return cat(1-W.index(r[i:i+4]) for i in range(0,len(r),4))

for a,b in product(bits,repeat=2):
    assert tick(W[a]+W[b])==(W[1-a]+W[1-b])[:6]
