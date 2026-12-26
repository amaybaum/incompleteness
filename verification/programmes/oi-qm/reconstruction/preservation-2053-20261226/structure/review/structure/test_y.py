"""One analytic alternate assignment of four free coordinates in the same matched control.
No dynamics, apparatus or horizon changes. Exhaust all 16 existing inputs.
"""
import io
from contextlib import redirect_stdout
with redirect_stdout(io.StringIO()):
    import local as L
    import cones as C
free={(-1,-1,-1),(-1,-1,1),(-1,0,-2),(0,-1,-2)}
# Each is at distance 5 from R and P, distance 4 from I.
print("At [6], fixed vs free for four coordinates.")
for p in sorted(free):
    w=C.trace([(p,6)])
    assert not C.covered(w,C.everything)
    assert not C.covered(w,C.trace(C.writes))
    assert C.covered(w,C.y)
    assert C.covered(w,C.ball([C.I,C.R,C.P,C.S],4,5))
    print(p,'outside 88,462 / within Y,584')
print("a b c d, Y before/after, new O[4] neighbours, outputs retained")
for a,b,c,d in L.dice(4):
    h=L.trial(a,b,c,d)
    k={6:h[6]|free,7:h[7]}
    for i in range(5,-2,-1): k[i]=L.nxt(k[i+2],k[i+1])
    for i in range(1,13):
        fromstart=L.nxt(k[i-2],k[i-1])
        if i<=7: assert k[i]==fromstart
        k[i]=fromstart
    assert (L.O in h[3],L.O in k[3])==(False,True)
    assert all((p in k[t])==(p in h[t]) for p,t in C.writes+C.reads)
    print(a,b,c,d,0,1,sorted(set(L.near(L.O)) & k[4]),"ok")
print("Forward readout fixed. Y free for each input, even on every ancestor fixed in the 462 slots.")
