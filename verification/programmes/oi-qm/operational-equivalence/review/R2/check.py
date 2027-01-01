"""Independent checks for R2. Python 3 with assertions enabled. No packet code imported."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from functools import reduce
from operator import xor

def rank(rows):
    pivots = {}
    for r in rows:
        while r:
            top = r.bit_length()
            if top not in pivots:
                pivots[top] = r
                break
            r ^= pivots[top]
    return len(pivots)

def coded(rows, bit):
    return rank(rows + [bit]) == rank(rows)

def tick(q, p):
    return [q[i-1] ^ q[(i+1)%12] ^ p[i] for i in range(12)], q[:]

def steps(s):
    history = [s]
    for _ in range(12):
        history.append(tick(*history[-1]))
    assert history[-1] == s
    return history

X, Y, W = 1, 4, 8192
direct = ([X] + 10*[0] + [2], [1 << (2+i) for i in range(11)] + [0])
A = steps(direct)
V = steps(([X,W] + 9*[0] + [2], direct[1]))
for t, (q,p) in enumerate(A):
    assert [q[(i-t)%12] ^ p[(i-t-1)%12] for i in range(2)] == [X,Y]

def evals(x, rows):
    return tuple((x & r).bit_count() % 2 for r in rows)

q,p = A[2]
tag = [p[7],p[9],p[11]]
assert tag == [direct[1][7],direct[1][9],X]
a0 = q[9:]
a1 = a0 + [q[10]^p[9],q[11]^p[10]]
late = A[3][0][9]
assert late == q[8] ^ X == reduce(xor,tag)
assert not coded(a0 + p[9:],late)
assert coded(a1 + [q[8]],late)
hist = defaultdict(Counter)
for s in range(8192):
    t = evals(s,tag)
    hist[t][evals(s,a1)] += 1
assert len(hist) == 8 and all(sum(d.values()) == 1024 and set(d.values()) == {128} for d in hist.values())
assert hist[0,0,0] == hist[1,0,0] != hist[0,1,0]
assert {x[3] for x in hist[0,0,1]} == {1}
print('H partition: 8 x 1024, A1 cells 128, old sites fail, q8 sufficient')

def exterior(t):
    q,p = V[t]
    return q[1:] + p[1:]

e, f = exterior(2)+exterior(3), exterior(4)
p2 = V[0][1][2]
assert rank(e) == 13 and rank(f) == 14
for target, minimum in [(W,3),(Y,3),(p2,2)]:
    assert rank(e+[target]) == 14
    assert next(n for n in range(1,4) if any(reduce(xor,c)==target for c in combinations(f,n))) == minimum
assert rank([W,Y^W,p2]) == 3 and coded(e,Y^W)
assert V[6][1][8]^V[7][0][8] == W
for t in (6,7):
    assert rank([V[t][0][8],V[t][1][8],W]) == 3
print('V exterior: rank 13 -> 14, minima w/Y/p2 = 3/3/2, site 8 requires before and after')

traces = [[q[j] for q,p in A[:12]] for j in range(12)]
for j in range(1,12):
    assert not coded(traces[j],Y)
    assert coded(traces[j],X) == (j != 6)
    assert rank(traces[j]+traces[j-1]) == 13
assert rank(traces[11]+traces[0]) == 13
assert rank(traces[9]) == 8 and traces[9][3]^traces[9][9] == X
assert rank([A[3][0][9],A[3][1][9],A[4][0][9]]) == 3
# The blind overwrite lies outside the additive actuator model.
r = [v[:] for v in A[3]]
r[0][8] = 0
after = steps(tuple(r))
assert after[1][0][9] == Y
assert after[0][0][9]^after[6][0][9] == X
print('Reset q8(3) to 0: site 9 reads Y at 4 and X by XOR of 3,9')
q,p = A[6]
def flags(mask):
    rows = [row[i] for i in range(12) if (mask >> i)&1 for row in (q,p)]
    return coded(rows,X), coded(rows,Y)
profiles = [flags(mask) for mask in range(4096)]
pairs = Counter(zip(profiles,profiles[::-1]))
assert sorted(pairs.values()) == [60,126,1955,1955]
assert all(not (a[0] and b[1]) for a,b in pairs)
print('One port: site 9 rank 8, all exterior Y blind, adjacent rank 13. No simultaneous disjoint X,Y among 4096 masks')

# Optical rays are Gaussian integers stored in exact integer pairs.
def add(z,w): return z[0]+w[0], z[1]+w[1]
def scale(k,z): return k*z[0], k*z[1]
def phase(z,h):
    for _ in range(h%4):
        z = -z[1],z[0]
    return z
def sq(z): return z[0]*z[0] + z[1]*z[1]
def norm(v): return sq(v[0])+sq(v[1])
def read(v, axis):
    if axis == 'Z': return F(sq(v[0]))
    return F(sq(add(v[0],phase(v[1],0 if axis=='X' else -1))),2)
def contact(v, colsign):
    u,w = v
    return add(scale(3,u), scale(-4*colsign,w)), add(scale(4,u), scale(3*colsign,w))
def out(v,x,h=1,sg=1,col=1,a=1,b=1):
    return tuple(add(scale(5*a,u),scale(x*sg*b,phase(r,h))) for u,r in zip(v,contact(v,col)))
eta = F(4,5)
m = ((1,0),(0,0))
ports = (1,-1)
for x,h,sg,a,b in product(ports,range(4),ports,range(2),range(2)):
    assert out(m,x,h,sg,1,a,b) == out(m,x,h,sg,-1,a,b)
    assert norm(out(m,x,h,sg,1,a,b)) == 25*(a+b) + 30*x*sg*a*b*(1,0,-1,0)[h]
for col in ports:
    for v in (m, m[::-1]):
        r,s = contact(v,col)
        back = add(scale(3,r),scale(4,s)), add(scale(-4*col,r),scale(3*col,s))
        assert back == tuple(scale(25,z) for z in v)
assert [eta*norm(out(m,1,h=0,sg=sg))/100 for sg in ports] == [F(16,25),F(4,25)]
for sg, expected in zip(ports,[F(9,100),F(1,100)]):
    outputs = [out(m,x,sg=sg) for x in ports]
    assert (1-eta)*read(outputs[0],'Y')/100 == expected
    assert (1-eta)*sum(norm(v) for v in outputs)/100 == F(1,5)
    assert [(1-eta)*sum(read(v,axis) for v in outputs)/100 for axis in 'XYZ'] == [F(37,250), F(1,10), F(17,125)]
    for h, expected2 in [(0,F(16 if sg==1 else 4,125)),(1,F(2,25))]:
        assert (1-eta)*eta*sum(norm(out(v,1,h=h,sg=sg)) for v in outputs)/10000 == expected2
    assert eta**2*norm(out(outputs[0],1))/10000 == F(164 if sg==1 else 36,625)
for col, h, prob in [(1,1,F(41,50)),(1,-1,F(9,50)),(-1,1,F(1,2))]:
    equal = sum(norm(out(out(m,x,col=col),x,h=h,col=col)) for x in ports)
    assert F(equal,10000) == prob
assert eta**2*read(out(out(m,1),-1),'X')/10000 == F(882,15625)
print('H: incident timeout 1/5, XYZ+ = 37/250,1/10,17/125, hidden dump+ Y+ = 9/100 vs 1/100')
print('Equal ports given two clicks: i,i 41/50, i,-i 9/50. Reflected second column, all one-slot rays matched: i,i 1/2')
