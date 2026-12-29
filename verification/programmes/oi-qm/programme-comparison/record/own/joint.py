# From a start and drives: which flips are recognised, can their healthy halves be steered by ONE common code? Independent slow rule (sets of sites).
import sys, itertools
from functools import lru_cache
U=[0]*65536;V=[0]*65536
for m in range(65536):
    u=m&(m>>5)&0x777; v=(m>>1)&(m>>4)&0x777
    U[m]=u;V[m]=v
def fc(a,b):
    e=(U[a]&V[b])|(V[a]&U[b]); e^=e<<1; return e^(e<<4)
def rf(m,t):
    r=0
    for j in range(16):
        if m>>j&1:
            y,z=divmod(j,4)
            if t&1:y=3-y
            if t&2:z=3-z
            r|=1<<(4*y+z)
    return r
def out(a,b): return int(((U[a]&V[b])|(V[a]&U[b]))>>5&1)
