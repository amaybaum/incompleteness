"""A longer-period paired control using the B collision on the lag graph.
Scatter the six output slots explicitly. This is not a full-space XOR proof.
"""
from pathlib import Path
from runpy import run_path
from itertools import product

if not __debug__:
    raise SystemExit("Assertions required")
collision = run_path(str(Path(__file__).parent / 'B' / 'check.py'))['collision']
L, Z = 30, 60
O = ()
sites = list(product(range(L),range(L),range(Z)))
size = len(sites)


def at(x,y,z):
    return (x%L*L+y%L)*Z+z%Z


dest = [(at(x+1,y,z), at(x-1,y,z), at(x,y+1,z), at(x,y-1,z), at(x,y,z+1))
        for x,y,z in sites]
strict = [[] for _ in range(14)]
for j,(x,y,z) in enumerate(sites):
    d = min(x,L-x) + min(abs(y-4),L-abs(y-4)) + min(z,Z-z)
    for t in range(14-d):
        strict[t].append(j)


def init(c):
    b = [0]*L
    for i in [2,4,8,12,20,24,26]:
        b[i] = 1
    b[18] = c
    # Never inspect outside this finite supply.
    hi = [(2*x+y+z*z+z+3)%4 << 1 for x,y,z in sites]
    for y,t,v in [(0,0,0),(2,0,0),(4,0,2),(0,6,2),(2,6,0),(2,22,0)]:
        hi[at(0,y,-t)] = v
    raw = ('raw',)
    X = [(raw if z==0 else O,O,O,O,hi[j]|b[(-x+y-z)%L],O)
         for j,(x,y,z) in enumerate(sites)]
    lag = [(O,raw if z==0 else O,O,O,X[at(x,y,z+1)][4],O) for x,y,z in sites]
    return lag,X


def scatter(X):
    a1,b1,p1,m1,q1,w1 = ([None]*size for _ in range(6))
    for v,(xp,xm,yp,ym,zp) in zip(X,dest):
        # Only blank-w forward instructions occur before the first wrap.
        if v[0]:
            assert not v[5]
            a,b,p,m,q,w = collision(v)
        else:
            a,b,p,m,q,w = v
        a1[xm] = b
        b1[xp] = a
        p1[yp] = p
        m1[ym] = m
        q1[zp] = q
        w1[zp] = w
    return list(zip(a1,b1,p1,m1,q1,w1))


def check(t,c,prev,X):
    y = lambda i: X[at(0,i,0)]
    sat = lambda i: X[at(1,i,0)]
    if t in (6,22,36):
        k = int(t==22)
        assert [y(i)[0] for i in (0,2,4)] == [('start','L',k,0),('start','M',k,k*c),('start','R',k,0)]
    if t == 4:
        assert y(4)[4]&1 == 1
    if t == 6:
        assert y(0)[4]&1 == 0
    if t == 8:
        assert y(2)[0][2] == 1
    if t == 12:
        assert y(4)[2][-1] == 0
    if t == 14:
        assert y(4)[4]&1 == c and y(4)[2][-1] == 1
        _,k,R,G,oldR,oldv = y(4)[0]
        assert k==0 and R!=oldR
    if t == 15:
        assert y(3)[3] == ('command',1^c) and sat(4)[1] == ('tail',)
    if t == 16:
        assert y(2)[3] == ('command',1^c) and y(2)[4]&1 == c
    if t == 17:
        assert sat(2)[1] == ('drain',1,c)
    if t == 18:
        assert y(2)[0] == ('drain',1,c) and y(0)[4]&1 == c
    if t == 20:
        assert y(2)[0] == ('guard','M',1,c)
        assert prev[at(1,0,0)][4]&1 == c
    if t == 29:
        assert y(3)[3] == ('command',c)
    if t == 30:
        assert y(2)[3] == ('command',c)
    if t == 31:
        assert sat(2)[1] == ('drain',0,0)
    if t == 32:
        assert y(2)[0] == ('drain',0,0)


def main():
    lag0,X0 = init(0)
    lag1,X1 = init(1)
    changed_now = {j for j in range(size) if X0[j]!=X1[j]}
    changed_lag = {j for j in range(size) if lag0[j]!=lag1[j]}
    for indices, residue in [(changed_now,18), (changed_lag,19)]:
        assert indices == {j for j,(x,y,z) in enumerate(sites) if (-x+y-z)%L == residue}
    assert len(changed_lag)==len(changed_now)==size//L==1800
    assert not changed_now & changed_lag
    assert len(changed_now | changed_lag)==3600
    units = [at(x,y,0) for x in (0,1) for y in (0,2,4)]
    for t in range(37):
        if t==1:
            assert sum(X0[at(x,y,0)][1]!=X1[at(x,y,0)][1]
                       for x,y in product(range(L),repeat=2)) == L
        if t<=13:
            for j in strict[t]+units:
                assert X0[j]==X1[j] and lag0[j]==lag1[j]
        if t==14:
            a,b = X0[at(0,4,0)],X1[at(0,4,0)]
            assert a[:4]+a[5:]==b[:4]+b[5:] and a[4]^b[4]==1
        check(t,0,lag0,X0)
        check(t,1,lag1,X1)
        if t<36:
            lag0,X0 = X0,scatter(X0)
            lag1,X1 = X1,scatter(X1)
    print("torus dimensions",L,L,Z,"updates per path",36*size)
    print("altered sites on current, lag, union and differing roles",
          len(changed_now),len(changed_lag),len(changed_now|changed_lag),L)
    print("paired spacetime sites in tick-13 R cone",sum(map(len,strict)))
    print("L first gas fixed 0. R at tick 14 differs only by c.")
    print("Verified both alpha and beta commands, satellite writes, guard lag at L and restart.")


if __name__=='__main__':
    main()
