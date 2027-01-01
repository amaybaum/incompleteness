"""R1 independent finite opposition. Python 3.12, no imports from the packet.
Each wire is a 16,384-bit truth table. Bit n corresponds to launch assignment n.
Raw linear readouts determine a linear target iff no invisible difference flips it.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product

if not __debug__:
    raise SystemExit("Run with assertions enabled")

V = (1 << 16384) - 1
direct = (1 << 8192) - 1
def variable(i):
    half = 1 << i
    return V // ((1 << half) + 1) << half

X, Y, Q11, *other = map(variable, range(14))
w = other.pop()
assert V ^ w == direct
p0 = [Y] + other + [0]
q0 = [X,w] + [0]*9 + [Q11]
sites = range(12)

def net(q, i):
    return q[i-1] ^ q[(i+1)%12]

def step(q,p):
    return [net(q,j) ^ p[j] for j in sites]

def frames(q,p,n=15):
    out = [(q,p)]
    for _ in range(n):
        q,p = step(q,p),q
        out.append((q,p))
    return out

def invisible(readings, domain=V):
    for row in readings:
        domain &= ~row
    return domain

def count(readings, domain=V):
    return domain.bit_count() // invisible(readings,domain).bit_count()

def blocks(readings, domain=direct):
    cells = {'':domain}
    for row in readings:
        cells = {k+str(v): m & b for k,m in cells.items()
                 for v,b in enumerate((~row,row)) if m & b}
    return cells

def hist(readings,domain=direct):
    return {k:m.bit_count() for k,m in blocks(readings,domain).items()}

def slots(frame,indices):
    return [r[j] for r in frame for j in indices]

def ray(frame,i):
    return frame[0][i%12] ^ frame[1][(i-1)%12]

f = frames(q0,p0)
q,p = zip(*f)
minus = p0,step(p0,q0)
assert frames(*minus,1)[1] == f[0]
assert minus[0][11] == 0 and all(minus[1][j]==net(minus[0],j) for j in range(2,11))
assert count(minus[0][:11]+[minus[1][j] for j in (0,1,11)]) == 16384
assert f[12]==f[0] and f[0] not in f[1:12]
D = [[ray(r,-t), ray(r,1-t)] for t,r in enumerate(f)]
assert all(row==[X,w^Y] for row in D) and p[1][1]==w
traces = [list(h[:12]) for h in zip(*q)]
for j,T in enumerate(traces):
    k = invisible(T,direct)
    assert bool(k & Y) == (j != 0) and bool(k & X) == (j == 6)
    assert count(T + traces[j-1],direct) == 8192
    pair = [q[3][j],p[3][j]]
    mirror = pair + [r[j-a]^r[(j+a)%12] for a in range(1,6) for r in f[3]]
    assert k == invisible(mirror,direct)
    if j:
        delta = 2 if j == 6 else 2 | (1 << ((2*j)%12 + 2))
        assert k >> delta & 1
        for t in range(12):
            assert (net(q[t],j) >> delta) & 1 == 0
assert q[3][9]^q[9][9]==X and net(q[3],9)==w^Y^p0[6]
F = [q[3][9],p[3][9]]
assert count(F,direct)==4 and count(F+[q[4][9]],direct)==8
assert count(traces[9],direct)==256
assert [count(F+[q[t][9] for t in range(3,e+1)],direct) for e in range(3,15)] == [
    4,8,16,32,32,32,64,128,256,256,256,256]
for t in range(12):
    s = slots(f[t],[9])
    assert count(s+[X,Y],direct)==4*count(s,direct)
print("One-site class counts", [count(T,direct) for T in traces], "adjacent 8192")

for dom,bits in ((direct,[X,Y]), (V,[X,Y,w])):
    for bit in bits:
        best=0
        for j in range(1,12):
            pooled=Counter()
            for t in range(12):
                pair = slots(f[t],[j])
                pooled.update(hist(pair+[bit],dom))
                sees = not (bit & invisible(pair,dom))
                assert sees == ((bit==X and j==11 and t in (1,2)) or
                                (bit==w and j==1 and t in (0,1)))
            hits = sum(max(pooled[k+'0'],pooled[k+'1']) for k in ('00','01','10','11'))
            best = max(best,Fraction(hits,12*dom.bit_count()))
        assert best == (Fraction(1,2) if bit==Y else Fraction(13,24))
print("Single unannounced phase optimum over exterior addresses, X and w 13/24, Y 1/2")

e = [slots(r,range(1,12)) for r in f]
delta = (1<<13) | 4 | 2 | (1<<4) | (1<<12)
assert invisible(e[2]) == invisible(e[2]+e[3]) == invisible(e[3]) == (1<<delta)|1
assert count(e[4])==16384 and count(e[2],direct)==8192
assert count(e[2]+[w]) == count(e[2]+[p[2][0]]) == 16384
assert q[4][1]^q[4][5]^q[4][9]==w and q[4][1]^q[4][5]^p[4][8]==Y
assert q[4][11]^p[4][10]==p0[2]==w^p[2][2]
assert w^q[4][1]==q[2][11]^p[2][2]^p[2][4]
assert invisible([q[2][11],p[2][2],p[2][4],w]).bit_count()==1024
for bit,n in ((w,3),(Y,3),(p0[2],2)):
    assert bit >> delta & 1
    assert all(invisible(r) & bit for r in combinations(e[4],n-1))
    assert any(not (invisible(r) & bit) for r in combinations(e[4],n))
assert hist([w,D[2][1]],p0[2])==hist([w,D[2][1]],V^p0[2])==dict.fromkeys(
    ('00','01','10','11'),2048)
assert [(w&D[2][1]&m).bit_count() for m in (V^Y,Y)]==[4096,0]
print("V hidden shift",delta,"at 2 and 3, exterior 4 distances 3,3,2")

H=blocks([p[2][j] for j in (7,9,11)])
assert len(H)==8 and {mask.bit_count() for mask in H.values()}=={1024}
A0=q[2][9:12]
A1=A0+D[2]
A2=A1+[q[2][8]]
for r in (A0,A1,D[2]):
    assert hist(r,H['000'])==hist(r,H['100'])
assert hist(A0,H['010'])!=hist(A0,H['000'])
assert hist(D[2],H['010'])==hist(D[2],H['000'])!=hist(D[2],H['001'])
for key,m in H.items():
    a,b,x=map(int,key)
    assert hist(D[2],m)=={f'{x}0':512,f'{x}1':512}
    assert (q[3][9]&m).bit_count()==1024*(a^b^x)
    assert set(hist(A1,m).values())=={128}
    # A diagnostic tree. Query Y, end after zero, else wait to 6 and query both.
    assert hist([D[3][0]],m & ~D[2][1]) == {str(x):512}
    assert hist(D[6],m & D[2][1]) == {f'{x}1':512}
    assert not (m & D[2][1] & ~D[3][1])
assert q[3][9] == q[2][8]^D[2][0] == net(q[2],9)^q[2][10]^D[2][0]
assert invisible(A1+slots(f[2],(9,10,11)),direct) & q[3][9]
assert invisible(A2,direct) & q[3][11]
assert [count(A1+[u for r in q[3:t+1] for u in r[9:12]],direct)
        for t in (2,7,10)]==[32,4096,8192]
print("H diagnostic tree each positive branch 512, 0 on inconsistent repeat")

# First nominal enlargement. Compare restricted timed readout and continuous log.
assert q[8][8]^q[4][8]==X and q[7][8]^p[6][8]==w
assert q[4][9]^q[3][8]==w^Y
M = D[2]+slots(f[6],[8])+slots(f[7],[8])
for a,b in product('01',repeat=2):
    assert hist(M,H[a+b+'0'])==hist(M,H['000'])
assert hist([p[3][8]],H['000'])=={'0':1024}
assert hist([p[3][8]],H['100'])=={'1':1024}
assert count(e[2]+[p[6][8]])==8192 and count(e[2]+[q[7][8]])==16384
assert hist(D[2]+[p[6][8]],direct)==hist(D[2]+[p[6][8]],w)
assert not direct & (p[6][8]^q[7][8])
assert w & (p[6][8]^q[7][8]) == w
print("Timed site 8 pairs retain H000/H100 match, earlier p8(3) breaks it")

# All complementary simultaneous site allocations. No row reduction.
sigma=[]
for mask in range(4096):
    obs = slots(f[6],[j for j in sites if (mask>>j)&1])
    null=invisible(obs,direct)
    sigma.append(('' if null & X else 'X')+('' if null & Y else 'Y') or '-')
c=Counter(zip(sigma,reversed(sigma)))
assert c=={('XY','-'):1955,('-','XY'):1955,('X','X'):126,('Y','Y'):60}
assert sigma[3<<6]=='Y' and net(q[6],5)==X
print("Complement allocations",sorted(c.items()))

# Independent perturbations at tick 3 and bypass. These are experimental grants.
def fault(q,p,indices,n):
    a,b=q[:],p[:]
    for l,j in indices:
        (a,b)[l][j]^=V
    return frames(a,b,n)[-1]
for k,j in product((0,1),sites):
    v=fault(*f[3],[(k,j)],3)
    change = [ray(v,i)!=ray(f[6],i) for i in (6,7)]
    assert change==[j+k==9,j+k==10]
def influence(frame,idx):
    return [(k,j) for k,r in enumerate(frame) for j,a in enumerate(r) if a>>idx & 1]
b3=[(k,j) for k,j in influence(f[3],1) if j in (8,9,10)]
assert b3==[(0,9),(1,10)]
zero=[0]*12
assert influence(fault(zero,zero,b3,3),0)==[(0,6),(1,7)]
assert influence(fault(zero,zero,[(0,9)],3),0).count((1,9))==1
for j,b in [(5,X),(7,X),(8,w)]:
    assert net(q[6],j)==b and p[6][j]^q[7][j]==b
    for t in (6,7):
        assert count(slots(f[t],[j])+[b])==8
assert q[7][5]==other[0]^other[2]^other[4]^other[6]^other[8]
early = slots(f[6],(8,9,10))
assert count(early,direct)==32 and count(early+[X,Y],direct)==128
assert count(slots(f[6],(5,6,7)),direct)==64
for h,k in product((0,V),repeat=2):
    r = frames([h]+q[2][1:],[k]+p[2][1:],12)
    for t,region in ((3,(8,9,10)),(6,(5,6,7))):
        assert slots(r[t-2],region)==slots(f[t],region)
    assert net(r[4][0],5)==net(r[4][0],7)==other[0]^h
    assert net(r[4][0],8)==Q11^Y^k
    assert all((a >> delta & 1)==(a & 1) for state in r for pair in state for a in pair)
    if h==k==0:
        assert influence(r[4],1)==[(1,5),(1,7)]
held=invisible([other[6]^other[8],other[0]^other[4]],direct)
assert held.bit_count()==2048
assert all(not held & (X^f[t][(t+1)%2][9]) for t in range(3,9))
for a,b in product(slots(f[3],(8,9,10)),early):
    if (a>>1)&1 and (b>>1)&1:
        assert invisible([X^a,X^b],direct).bit_count()==2048
assert max(sum((c^a*x^b*y^d*r)==(y if r else x)
               for x,y,r in product(range(2),repeat=3))
           for a,b,c,d in product(range(2),repeat=4))==6
print("24 loading faults, bypass, 4 absolute clamps, literal hold cost and affine selector pass")

# The earlier p8 is already encoded in E at 2. Test the shortest raw formula.
assert p[6][8]==q[2][5]^q[2][11]^p[2][8]
assert all(invisible(r)&p[6][8] for r in combinations(e[2],2))

# Challenge a loose reading of "common intervention". A constant ABSOLUTE
# previous-slot overwrite is allowed in this fault test only. A controller
# restricted to common additive kicks cannot assume this operation.
assert q[2][9]^q[10][9]==Q11 and p[2][0]==Q11^w^Y
for k in (0,V):
    after=frames(q[2],[k]+p[2][1:],12)
    log=[r[0][9] for r in after]  # log[0] is tick 2
    assert log[1]^log[7]==X
    assert log[0]^log[8]^k==Y^w
    assert not direct & (log[0]^log[8]^k^Y)
    bump=p[2][0]^k
    a,b=q0[:],p0[:]
    for j in (1,11):
        a[j]^=bump
    for j in (0,2,10):
        b[j]^=bump
    assert frames(a,b,14)[2:]==after
    # On the two paired direct starts, applying common XOR to p0 would
    # keep their Y difference invisible instead.
    assert bump & 1 == k & 1
    assert (bump >> 258) & 1 != k & 1
print("Absolute p0 overwrite unmasked X,Y at site 9 on direct for both constants")

# Additional timing attack. A net tap changes the observation family.
for t in range(3,11):
    for j in sites:
        kernel=invisible(slots(f[t],[j]),direct)
        assert kernel & X and kernel & Y
        if j:
            with_net=kernel & ~net(q[t],j)
            assert with_net & Y
            assert (not with_net & X) == (t==6 and j in (5,7))
for commands in product((0,V),repeat=8):
    current,previous=f[2]
    for t in range(2,6):
        a,b=commands[2*t-4:2*t-2]
        current,previous=[a]+current[1:],[b]+previous[1:]
        current,previous=step(current,previous),current
        if t==2:
            assert slots((current,previous),(8,9,10))==slots(f[3],(8,9,10))
    assert slots((current,previous),(5,6,7))==slots(f[6],(5,6,7))
    assert net(current,5)==net(current,7)==X^q[2][0]^commands[0]
    assert net(current,8)==w^q[3][0]^commands[2]
print("All 256 repeated source settings preserved both early blocks")
