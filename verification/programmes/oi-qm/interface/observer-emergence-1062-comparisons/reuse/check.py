"""One fixed cube, two independent message times. No external dependencies."""
from selector import *
from functools import cache
if not __debug__:raise RuntimeError('Enable assertions')
def sym(v):return tuple(v)+right(v)
def core(v):
    n=len(v)//2
    return v[n-2:n+2]
def hx(v):return ' '.join('%04X'%x for x in v)
def advance(s):
    t,hit=geometric(s)
    assert (t,hit)==(step(s),action(s))
    return t
def drive(s,l,r):
    return advance((l,)+s+(mirror(r),))[1:-1]
def original():
    for kind in ('W','tag','late'):
        stats=Counter()
        for (a,b),(i,j) in product(product(bits,repeat=2),sides):
            s=advance(setup(kind,a,b,i,j))
            if kind=='late':s=load(s,a,b)
            s=advance(advance(s))
            l,x,y,r=core(s)
            h=action(s)
            assert h==(b if i else a if j else a&b)
            if h==0:assert x==0 or y==0
            else:assert (i or l==0) and (j or r==0)
            stats[h]+=1
        print(kind,'tick 3: central cut after 0',stats[0],'all healthy entrances cut after 1',stats[1])
        assert stats=={0:67,1:65}

# Independent reconstruction of the finite reachability calculation.
# An external mask can be reduced to the union of one witnessing diagonal
# for each firing square. Removing the other vertices cannot enable a cube.
@cache
def possibilities(x):
    pool={0}
    for y,z in product(range(3),repeat=2):
        a,b=33<<(4*y+z),18<<(4*y+z)
        opts=[v for u,v in ((a,b),(b,a)) if x&u==u]
        pool |= {m|v for m in pool for v in opts}
    return {face(x,w) for w in pool}
@cache
def rev(x):return mirror(x)
def closure(symmetric):
    seed={(i,i) for i,j in sides[:17]} if symmetric else set(sides)
    init={core(advance(setup('late',0,0,i,j))) for i,j in seed}
    queue=list(init)
    seen=set(init)
    dark=delayed=0
    for state in queue:
        a,b,c,d=state
        p,x,y,q=step(state)
        if not action(state):
            dark+=1
            assert not action((p,x,y,q))
            delayed+=bool(x and y)
        if not x or not y:continue
        for g in possibilities(a):
            for h in ((rev(g),) if symmetric else possibilities(d)):
                v=(p^g,x,y,q^h)
                if v not in seen:
                    seen.add(v)
                    queue.append(v)
    result=len(init),len(seen),dark,delayed
    assert result==((9,10048,5862,1366) if symmetric else (17,53226,29856,0))
    print('mirrored' if symmetric else 'independent','closure',result)

H=0xb66b
base=sym((D,M))
ready=sym((0xcc33,0x35ac,0x33cc))
words=((0x4a52,0xc421,0x8640,0x6df6,0x4e61),(0x4812,)*5)
def boot(i=0,j=0):
    s=(H^i,)+base+right((H^j,))
    for m in (0x2184,0x4812):s=drive(s,m,m)
    return s
def relay(s,a,b,record=False):
    for t,(x,y) in enumerate(zip(words[a],words[b]),1):
        s=drive(s,x,y)
        if record:print('  tick',t,hx(s),action(s))
        if t==4:out=action(s)
        if a==b and record:assert all(s)
    return s,out
def relays():
    assert (C^H).bit_count()==2 and boot()==ready
    print('relay ready',hx(ready))
    for a,b in product(bits,repeat=2):
        print('arms',a,b)
        s,out=relay(ready,a,b,True)
        if a==b:assert out==a and s==ready
        else:assert s!=ready and 0 in core(s)[1:3]
    for seq in product(bits,repeat=2):
        s=boot()
        for a in seq:
            s,y=relay(s,a,a)
            assert (s,y)==(ready,a)
        print('two bit replay',*seq,'exact return')
    # Causal control. Suppress both relay trajectories by fixing them
    # at their pre-message masks each tick, leaving the four slices free.
    s=core(ready)
    for t in range(5):
        s=drive(s,ready[0],mirror(ready[-1]))
        assert s==core(ready) and action(s)==1
    count=Counter()
    for i,j in sides[1:]:
        start=boot(i,j)
        good=True
        for a in bits:
            s,out=relay(start,a,a)
            good &= out==a and s==ready
        count[bool(good)]+=1
    print('relay header flips passing both bits and exact return',count[True],'/ 32')

# Two independent alternatives to the passive-relay protocol.
# Each header can independently carry one flipped bit. Neither message
# supplier ever sees the faults. All starts synchronize at the second tick.
def synchronize(i,j):
    s=drive(base,0xd00b^i,0xd00b^j)
    s=drive(s,0x420,0x420)
    assert s==sym((0x35ac,0x35ac))
    return s
def launch(seq):
    s=synchronize(0,0)
    for x in seq:s=drive(s,x,x)
    return s
pulse=((0x0a02,0x6ff6,0xe5a7,0x9669,0xa4b1),
       (0x0a42,0x6ff6,0xe5a7,0x9669,0xa4b1))
packet=((0x69d2,0xb677,0xf669,0x6bf7),(0x0160,0x4396,0xa7ef,0x6fb5))
def alternatives():
    faults=[i for i,j in sides[:17]]
    for i,j in product(faults,repeat=2):synchronize(i,j)
    print('synchronized all',len(faults)**2,'header pairs by tick 2')
    # At this startup only, drive both exterior layers on its last tick.
    s=launch((0x125a,0x2184,0xb6fb))
    assert s==sym((0xa5a5,0x33cc))
    outer=(0x4812,0xac35)
    assert advance(outer+s+right(outer))[1:-1]==ready
    print('robust start reaches six-slice relay state by tick 6')
    s=launch((0x125a,0x0124,0x0001))
    assert s==sym((0x35ac,0x33cc))
    assert sum((l^r).bit_count() for l,r in zip(*pulse))==1
    for a,b in product(bits,repeat=2):
        u=s
        for t,(x,y) in enumerate(zip(pulse[a],pulse[b]),1):
            u=drive(u,x,y)
            if t==4:out=action(u)
        assert out==a&b and (u==s)==(a==b)
        print('one-site input',a,b,'out',out,'return',u==s)
    s=launch((0x5a48,0x420,0x521,0x25a,0x1200,0x5250))
    assert s==sym((0x5353,0x0cf3))
    print('packet ready',hx(s))
    for a,b in product(bits,repeat=2):
        u=packet[a]+s+right(packet[b])
        for t in range(1,5):
            u=advance(u)
            if t==3:out=action(u)
            if a==b:assert all(core(u))
        assert out==a&b and (core(u)==s)==(a==b)
        print('packet',a,b,'out',out,'return',core(u)==s)
    # Literal two launches, replacing only exterior packet regions.
    for a,b in product(bits,repeat=2):
        u=(0,)*4+s+(0,)*4
        for bit in (a,b):
            u=packet[bit]+core(u)+right(packet[bit])
            for t in range(1,5):
                u=advance(u)
                if t==3:assert action(u)==bit
            assert core(u)==s
    print('all four two-packet histories passed')
if __name__=='__main__':
    original()
    closure(False)
    closure(True)
    relays()
    alternatives()
