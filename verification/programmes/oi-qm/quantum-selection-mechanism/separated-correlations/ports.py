if not __debug__:
    raise RuntimeError("Checks require assertions")

"""Exact integer bins for the listed projected coordinates only."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import sqrt

U = tuple(range(-15, 16, 2))
signs = (-1, 1)

def sign(v):
    assert v != 0
    return 1 if v > 0 else -1

def mean(values):
    values = tuple(values)
    return F(sum(values), len(values))

def B(t, u):
    return -sign(t+u)

def test(t):
    out = [(s, B(s*t, u)) for s, u in product(signs, U)]
    assert mean(s for s, b in out) == mean(b for s, b in out) == 0
    return mean(s*b for s, b in out)

# a_0=b_0=z, a_1=(sqrt(7)/4,0,3/4), b_1=(-3/(4 sqrt(7)),sqrt(5/14),3/4).
# Check both squared lengths and the oblique product.
assert F(7,16)+F(9,16) == F(9,112)+F(5,14)+F(9,16) == 1
assert F(-3,16)+F(9,16) == F(3,8)
T = (16,12,12,6)
E = tuple(test(t) for t in T)
C = abs(sum(E[:3])-E[3])
assert E == (-1,F(-3,4),F(-3,4),F(-3,8)) and C == F(17,8)
print('marginal means 0, E', *(str(e) for e in E), 'CHSH', C)
flips = [mean(B(s*t, u) != B(s*w, u) for s,u in product(signs,U))
         for t, w in zip(T[:2],T[2:])]
assert flips == [F(1,8),F(3,16)]
print('switch fractions', *flips)

# At radius 1/2 the whole support has constant sign on each bisector.
assert 1/sqrt(2) > 1/2
foil = tuple(-sign(t) for t in (1,1,1,-1))
assert abs(sum(foil[:3])-foil[3]) == 4
trine = (16,-8,-8)
assert mean(B(t,u) for t,u in product(trine,U)) == 0
leak = mean(B(2*t,u) for t,u in product(trine,U))
assert leak == F(1,3)
print('foil E', *foil, 'trine mean', leak)

for t, prediction in [(0,(-1,0,F(-1,2),0)), (16,(0,1,F(-1,4),-1))]:
    measured = (mean(B(s*t,u)*sign(u) for s,u in product(signs,U)),
                mean(B(s*t,u)*B(s*t,v) for s,u,v in product(signs,U,U)),
                mean(B(s*t+8,u) for s,u in product(signs,U)), test(t))
    assert measured == prediction
    print('impact, copies, bias, sector at projection', F(t,16), *measured)

# Commands D, S and R. At fixed receiver orientation z, record only the
# sign in diagnostic mode and the sector index at the sender.
D = ('D',-1,())
def commands(i):
    yield D
    for j in range(3):
        if j == i:
            continue
        yield ('R',j,())
        for sectors in ((0,0), (16,-16), (12,-12), (6,-6), trine):
            yield ('S',j,sectors)

def law(commands):
    support = [range(len(sectors)) if kind=='S' else U for kind,_,sectors in commands]
    counts = Counter()
    for raw in product(*support):
        out = []
        for i,(kind,j,sectors) in enumerate(commands):
            if kind == 'D':
                out.append(sign(raw[i]))
            if kind == 'S':
                out.append(raw[i])
            if kind == 'R':
                role, k, src = commands[j]
                hit = (role == 'S' and k == i)
                out.append(B(src[raw[j]] if hit else 0, raw[i]))
        counts[tuple(out)] += 1
    n = sum(counts.values())
    return {w: F(m,n) for w,m in counts.items()}

def projected(law, subset):
    ans = Counter()
    for out, prob in law.items():
        ans[tuple(out[i] for i in subset)] += prob
    return ans

seen = {}
cases = 0
for commands3 in product(*(list(commands(i)) for i in range(3))):
    joint = law(commands3)
    for mask in range(1,7):
        sub = tuple(i for i in range(3) if (mask >> i)&1)
        key = sub,tuple(commands3[i] for i in sub)
        marginal = projected(joint,sub)
        assert seen.setdefault(key,marginal) == marginal
    cases += 1
print('three-site profiles', cases, 'proper nonempty subsets 6 each')

def two_ticks(x):
    result = Counter()
    for (a,b),p in law((('S',1,((16,-16),(12,-12))[x]),('R',0,()))).items():
        sender = ('S',1,trine) if a==x else D
        receiver = ('R',0,()) if b>0 else D
        for (_,c),q in law((sender,receiver)).items():
            result[b,c] += p*q
    return result
assert two_ticks(0) == two_ticks(1) == {s:F(1,4) for s in product(signs,repeat=2)}
print('adaptive Bob record uniform on 4 outcomes')

def source48(j, angles):
    return angles[len(angles)*j//48]
def impact48(j):
    return 2*(j%16)-15
for projection in ((16,-8,-8),(12,-6,-6)):
    for contour in (projection, tuple(-t for t in projection[::-1])):
        assert mean(B(source48(j,contour),impact48(k))
                    for j,k in product(range(48),repeat=2)) == 0
for t in T:
    assert mean((1 if j<24 else -1)*B(source48(j,(t,-t)),impact48(k))
                for j,k in product(range(48),repeat=2)) == test(t)
for digit in range(48):
    assert len({(suffix+digit)%(48**2) for suffix in range(48**2)}) == 48**2
print('48-symbol source, impact and conditional renewal passed')

def coupled(u):
    return 1 if abs(u)<8 else -1
assert mean(coupled(u) for u in U) == 0
attacked = tuple(mean(B(coupled(u)*t,u) for u in U) for t in (8,0))
assert attacked == (F(-1,2),0)
print('correlated live variables', *attacked)
