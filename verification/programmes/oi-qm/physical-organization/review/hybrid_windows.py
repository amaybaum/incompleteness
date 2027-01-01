"""Correct the local reset check in independent/B/hybrid.py. Test both sender and mirror."""
from itertools import product
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "independent/B"))
from extended import OUT, add, dev, mirror, pulse, step, valid

error = {}
passed = 0
for T,m,n in product(range(4),range(2),range(2)):
    lags = OUT[2*(T//2)+m][:2] + OUT[2*(T//2)+n][2:]
    def init(t):
        return add(dev(t), mirror(t,4,2), *(pulse(t-T,c,0,-1) for c in lags))
    p,c = init(740),init(741)
    assert valid(p) and valid(c)
    for t in range(742,2002):
        p,c = c,step(p,c)
        assert valid(c)
    for t,row in [(2000,p),(2001,c)]:
        assert all(row.get(-300-u,0)==mirror(t,4,2).get(-300-u,0) for u in range(-12,41))
        diff = {w:row.get(w,0)-dev(t).get(w,0) for w in range(-12,41)
                if row.get(w,0)!=dev(t).get(w,0)}
        if diff:
            error[T,m,n,t] = diff
    passed += 1
assert passed==16
assert error=={(0,1,0,2000):{-12:-1,-10:1}, (0,1,0,2001):{-11:-2},
               (1,1,0,2000):{-11:2}, (1,1,0,2001):{-12:-1,-10:1}}
print("16/16 mirror, 14/16 joint. Sender differences",error)
