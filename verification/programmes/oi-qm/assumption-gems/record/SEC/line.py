# which K have a RESTING medium with a straight line along which a flip runs off as single pulses (free line)? torus 4x4 (x,y), period 2 or 4 in z.
from q3 import *
def go(mask,per):
    s=S.__new__(S);s.K=[k for k in range(7) if mask>>k&1];s.on=pat(s.K);s.off=pat([k for k in range(7) if k not in s.K]);s.n=1;s.cl=[[1]]
    A={c:s.nv() for c in itertools.product(range(4),range(4),range(per))};a=lambda c:A[c[0]%4,c[1]%4,c[2]%per]
    for p in A: s.eqF(-1,[a(addv(p,e)) for e in N6])
    for z in range(per):
        for h in ((0,0,z),):
            for e in N6:
                p=addv(h,e);s.eqF(1 if e[2] else -1,[-a(c) if c==h else a(c) for c in (addv(p,g) for g in N6)])
    with Cadical153(bootstrap_with=s.cl) as so: return so.solve()
for m in range(128):
    if m<=sum(1<<(6-k) for k in range(7) if m>>k&1):
        r=(go(m,2),go(m,4))
        if any(r): print(m,[k for k in range(7) if m>>k&1],r)
