"""Crosschecks of additional counts and scope on the named windows and sectors."""
import io
from contextlib import redirect_stdout
with redirect_stdout(io.StringIO()):
    import cones as C
    import local as L
from itertools import product
from collections import Counter
from fractions import Fraction as F
full=C.trace(list(product((L.I,L.R,L.P,L.S),range(6,13))))
small=C.everything
joint=C.union(small,C.union(C.x,C.y))
print("Explicit dependencies via parity slices at [6],[7], total")
for name,A in (("all",full),("kept",small),("kept+X,Y",joint),("kept+archive",C.union(small,C.trace(C.archive)))):
    print(name,C.counts(A))
assert C.covered(small,full) and C.covered(C.y,full)
assert C.counts(full)==[220,364,584] and C.counts(joint)==[211,292,503]
assert C.covered(C.trace(C.writes),small)
assert C.covered(C.trace(C.controls),small)
assert not C.covered(C.x,full)
for pos in [L.I,L.R,L.P,L.S]:
    for t in [6,7]:
        assert C.covered(C.trace([(pos,t)]),small)
# Matched square. Real later uses, no lookup by a recipient.
for a,c in L.dice(2):
    reach=set()
    for b,d in L.dice(2):
        h=L.trial(a,b,c,d)
        pair=tuple(int(L.I in h[t]) for t in (9,10))
        assert pair==tuple(int(L.S in h[t]) for t in (9,10))
        assert (L.I in h[11],L.I in h[12])==(a*b,False)
        assert (L.S in h[11],L.S in h[12])==(a*b,False)
        reach.add(pair)
    assert len(reach)==2**(a+c)
    print('R record',a,c,'possible words',sorted(reach))
# Additional event rates by analytic binomial multiplicity, no raw loops.
from math import comb
for env in ("all","blank","quiet"):
    n=[Counter(),Counter()]
    for r,q,m in L.dice(3):
        if env!="all" and q: continue
        for i in range(6):
            for j in range(5):
                if env=="quiet" and i+j: continue
                weight=comb(5,i)*comb(4,j)
                h=r^L.pulse(q+i)
                z=q^L.pulse(h+j+m)
                n[r].update(dict(n=weight,fresh=weight*z*(1-q),passed=weight*(z==m),
                                 highpayload=weight*z*m))
    for event in ('fresh','passed','highpayload'):
        p,q=[F(k[event],k['n']) for k in n]
        print(env,event,p,q,"paired U,V",(p*p+q*q)/2,p*q)
