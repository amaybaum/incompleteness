"""Independent controls for the E checkpoint. Python standard library only.

Exact integer Pauli strings and Gram orthogonalization, rational inertia and
probability checks. Floating point only for log budgets and sample bounds.
Stop on any failed assertion. No use of the E program or other data files.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd, log, sqrt

def require(condition, why):
    if not condition:
        raise ArithmeticError(why)

def plus(*rows):
    out = {}
    for row in rows:
        for x, v in row.items():
            out[x] = out.get(x, 0) + v
    return {x: v for x, v in out.items() if v}

def times(a, row):
    return {x: a*v for x, v in row.items() if a*v}

def dot(a, b):
    return sum(v*b.get(x, 0) for x, v in a.items())

def insert(basis, vec):
    # Fraction-free Gram-Schmidt with integer content removed.
    for old in basis:
        overlap = dot(vec, old)
        if not overlap:
            continue
        vec = plus(times(dot(old, old), vec), times(-overlap, old))
        div = gcd(*vec.values()) if vec else 1
        vec = {k: v//div for k, v in vec.items()}
    if vec:
        require(all(dot(old, vec) == 0 for old in basis), "orthogonality")
        basis.append(vec)

def atom(s, t):
    if s == "I": return (0, t)
    if t == "I": return (0, s)
    if s == t: return (0, "I")
    return (1 if s+t in ("XY", "YZ", "ZX") else -1, next(a for a in "XYZ" if a not in (s, t)))

def paired(a, b, parity):
    # Return (AB+BA)/2 for parity 0, (AB-BA)/(2i) for parity 1.
    out = {}
    for p, m in a.items():
        for q, n in b.items():
            es, chars = zip(*(atom(x, y) for x, y in zip(p, q)))
            phase = sum(es) % 4
            if phase % 2 == parity:
                r = "".join(chars)
                out[r] = out.get(r, 0) + (1 if phase < 2 else -1)*m*n
    return {k: v for k, v in out.items() if v}

def jordan(a, b): return paired(a, b, 0)
def cross(a, b): return paired(a, b, 1)
def triple(a, b): return plus(times(2, jordan(a, jordan(a, b))), times(-1, jordan(jordan(a, a), b)))

strings = [{"".join(s): 1} for s in product("IXYZ", repeat=2)]
unit = {"II": 1}
spin = [{a+"I": 1, "I"+a: 1} for a in "XYZ"]  # 2 J
S4 = {"II": 1, "XX": -1, "YY": -1, "ZZ": -1}
T4 = plus(times(4, unit), times(-1, S4))
G = [{"II": 9, a+"I": 3, "I"+a: 3, a+a: 1} for a in "XYZ"]  # 36 gamma
require(cross(spin[0], spin[1]) == spin[2], "spin orientation")
require(plus(*(jordan(a, a) for a in spin)) == times(2, T4), "Casimir")
for j, rho in zip(spin, G):
    require(times(2, rho) == plus(times(16, unit), times(6, j), jordan(j, j)), "factorized Gibbs")
    require(not cross(S4, j) and not cross(T4, j), "invariance")
    require((dot(S4, rho), dot(T4, rho)) == (8, 28), "thermal weights")
    require(dot(j, rho) == 6, "triplet expectation 3/7")
    require(plus(triple(S4, rho), triple(T4, rho)) == times(16, rho), "two sectors")
    require(jordan(S4, S4) == times(4, S4) and not jordan(S4, T4), "pointer projectors")

def image(gens, v):
    return {(i, x): y for i, a in enumerate(gens) for x, y in cross(a, v).items()}

def dims(gens):
    images, algebra = [], []
    for v in strings:
        insert(images, image(gens, v))
    for a in [unit]+gens:
        insert(algebra, a)
    while True:
        initial = list(algebra)
        for k, a in enumerate(initial):
            for b in initial[:k+1]:
                insert(algebra, jordan(a, b))
        if len(initial) == len(algebra):
            return len(strings)-len(images), len(algebra)

for mask, expected in [([2], (6,3)), ([0,2], (2,7)), ([0,1,2], (2,10))]:
    ds = dims([spin[k] for k in mask])
    dg = dims([G[k] for k in mask])
    require(ds == dg == expected, "spin and Gibbs dimensions")
    print("Spin and Gibbs", "".join("xyz"[k] for k in mask), "commutant and Jordan", ds)

for words, expected in [("ZI IZ", (4,4)), ("XX ZI", (4,3)), ("XX ZI ZZ", (2,6)), ("XX ZI ZZ YX", (2,8))]:
    result = dims([{s: 1} for s in words.split()])
    require(result == expected, "parity dimensions")
    print("Parity", words, "commutant and Jordan", result)

for sign in (1, -1):
    sector = {"II": 1, "ZZ": sign}
    direct = triple(sector, {"II":1, "XI":1, "IX":1, "XX":1})
    fine = {p:v for p,v in direct.items() if set(p) <= set("IZ")}
    phase = triple({"ZI": 1}, direct)
    require(all(y["II"] == 2 for y in (direct, fine, phase)), "parity rates")
    scores = [F(y["II"]+y.get("XX",0), 2*y["II"]) for y in (direct, fine, phase)]
    require(scores == [1,F(1,2),0], "conditional XX")
    print("Parity sign", sign, "conditional XX plus", *scores)

def inertia(A, x):
    # Count strictly negative and zero eigenvalues of A - x I by congruence.
    M = [[F(t)-x*(i==j) for j,t in enumerate(row)] for i,row in enumerate(A)]
    negative = 0
    while M:
        k = next((i for i in range(len(M)) if M[i][i]), None)
        if k is None:
            pair = next(((i,j) for i,row in enumerate(M) for j,t in enumerate(row) if t), None)
            if pair is None:
                return negative, len(M)
            k, j = pair
            M[k] = [a+b for a,b in zip(M[k], M[j])]
            for row in M:
                row[k] += row[j]
        pivot = M[k][k]
        negative += pivot < 0
        rest = [j for j in range(len(M)) if j != k]
        M = [[M[i][j]-M[i][k]*M[k][j]/pivot for j in rest] for i in rest]
    return negative, 0

images = [image([G[0], G[2]], v) for v in strings]
L = [[4*dot(p,q) for q in images] for p in images]  # 36^2 times the Gibbs commutator Gram matrix
require(inertia(L, F(0)) == (0,2), "kernel and positivity")
lo, hi, scale = 0, 10**12, 10**12
while hi-lo > 1:
    mid = (hi+lo)//2
    below, equal = inertia(L, F(mid*36**2, scale))
    if below <= 2 and not equal:
        lo = mid
    else:
        hi = mid
gap = F(lo, scale)
require(inertia(L, gap*36**2)==(2,0), "strict lower gap")
require(inertia(L, F(hi*36**2,scale))[0] >= 3, "strict upper gap")
print("Strict Gibbs gap bracket", lo, hi, "divided by", scale)

def vdot(a,b): return sum(x*y for x,y in zip(a,b))
def mulv(a,b): return tuple(x*y for x,y in zip(a,b))
def minus(a,b): return tuple(x-y for x,y in zip(a,b))
def normsq(a): return vdot(a,a)
def scalev(c,a): return tuple(c*x for x in a)

# Exact tester of (3) for nonunital amplitude damping. The two Kraus
# matrices are diag(1,3/5) and (4/5)|0><1|. Evaluate each commutator norm
# from its entries, and the RHS from the affine Bloch action.
a = F(1,4)
c = (0,0,F(16,25))
vertices = [w for w in product((-1,1), repeat=3) if w[0]*w[1]*w[2] == 1]
for sy in (1,-1):
    M = (F(3,5),sy*F(3,5),F(9,25))  # sy=-1 is transpose after damping
    losses, costs = [], []
    for v in vertices:
        r = scalev(a,v)
        losses.append(vdot(v,minus(minus(r,mulv(M,r)), c)))
        t, s = vdot(c,v), mulv(M,v)
        squared = 2*(t*t+normsq(minus(v,s)))
        defect = 2*(normsq(v)-t*t-normsq(s))
        require(defect>=0 and defect**2>=16*t*t*normsq(s), "positive square defect")
        costs.append(a*(squared+defect)/4)
    loss = sum(losses)/4
    require(loss == sum(costs)/4 == a*(3-sum(M)), "charge only tetrahedral identity")
    for p,q in product(range(-4,5), repeat=2):
        x = scalev(F(1,1+p*p+q*q), (2*p,2*q,1-p*p-q*q))
        out = minus(mulv(M,x), scalev(-1,c))
        deficit = 1-vdot(x,out)
        require(normsq(x) == 1 and normsq(out) <= 1, "Bloch ball")
        require(normsq(minus(x,out))/4 <= deficit/2 <= loss/a, "tetrahedron error")
        if sy > 0:
            xx, yy, zz = x
            lhs = 2*F(2,5)**2*(xx*xx+yy*yy)+F(16,25)*(2*(xx*xx+yy*yy)+4*zz*zz)
            for h in (F(1,7),F(-3),F(0)):
                rhs = 4*h*vdot(x,c)+4*vdot(x,minus(minus(x,mulv(M,x)),scalev(h,c)))
                require(lhs == rhs, "nonunital commutator identity")
    print("Tetrahedron unnormalized directions, sign y", sy, "loss", loss, "equals squared cost")


# Exact test of the prefix lift on a two-step causal channel whose first
# step is nonunital. Store the first input Z bit i, emit b with conditional
# probabilities (1,0) for i=0 and (9/25,16/25) for i=1. Emit i next and
# retain the second input bit z. Kraus terms are a |out><in|.
K1 = [(0,0,F(1)), (0,1,F(3,5)), (1,1,F(4,5))]
K2 = [(2*b+i,2*i+z,a) for b,i,a in K1 for z in (0,1)]
I2 = [[F(1),F(0)], [F(0),F(1)]]
def tensor(A,B):
    return [[A[i//2][j//2]*B[i%2][j%2] for j in range(4)] for i in range(4)]
def commcost(K,X):
    d = len(X)
    square = sum(a*a*(X[i][r]*(s==j)-(i==r)*X[s][j])**2
                 for r,s,a in K for i,j in product(range(d),repeat=2))
    unital = sum((sum(a*a for r,s,a in K if r==i)-1)*sum(z*z for z in X[i]) for i in range(d))
    trace = sum(sum(z*z for z in row) for row in X)-sum(a*a*X[r][r]*X[s][s] for r,s,a in K)
    require(square == unital+2*trace, "prefix nonunital identity")
    return square
for t in range(13):
    # Rational rotation of a 3/4,1/4 spectrum.
    u, v = F(1-t*t,1+t*t), F(2*t,1+t*t)
    Y = [[(2+u)/4,v/4],[v/4,(2-u)/4]]
    prefix = commcost(K2,tensor(Y,I2))
    require(prefix == 2*commcost(K1,Y), "prefix lift")
    a = commcost(K2,tensor(Y,Y))
    b = F(9,16)*prefix
    left = F(1,16)*commcost(K2,tensor(I2,Y))-a-b
    require(left <= 0 or left*left <= 4*a*b, "prefix to local bound")
print("Nonunital prefix lift and local commutator bound passed for 13 probe orientations")

# Countercheck with an open channel preserving total Z exactly on each jump.
initial = [F(1,3),F(1,6),F(1,3),F(1,6)]  # weight on 00,01,10,11
transition = [{0:1},{2:1},{1:F(1,2),2:F(1,2)},{3:1}]
charges = [2,0,0,-2]
final = [0]*4
for src, col in enumerate(transition):
    require(sum(col.values()) == 1, "stochastic")
    for dst, prob in col.items():
        require(charges[src] == charges[dst], "conservation with mixed memory")
        final[dst] += prob*initial[src]
require(final == initial, "uniform product fixed with wrong labels")
wrong = [sum(2*initial[src]*prob for src, col in enumerate(transition) for dst,prob in col.items()
             if src//2 == x and dst//2 != x) for x in (0,1)]
require(wrong == [F(1,3)]*2, "open channel errors")
print("Open mixed memory flip probabilities", *wrong)

# Delayed-copy control. The first bit is copied into two registers having
# charges +Z and -Z. Thereafter each input swaps with the first register.
N = 5
for x in (F(1,4),F(3,4)):
    rates = [0]*N
    for inp in product((0,1), repeat=N):
        p = x**sum(inp)*(1-x)**(N-sum(inp))
        out = (inp[0],) + inp[:-1]
        for t,b in enumerate(out):
            rates[t] += p*b
            require(sum(inp[:t+1])-sum(out[:t+1]) == inp[t]-inp[0], "battery telescope")
    require(rates == [x]*N, "all homogeneous marginals")
    print("Delayed-copy five-slot rates", *rates)

# History-sensitive closed two-use example. A private Bernoulli(p) flag
# enables storing label 1 and swapping slot two with a mixed reservoir.
p = F(1,10**20)
max_b = 0
for x in (F(1,4), F(1,2)):
    ydist = {}
    for first, second, flag, battery in product((0,1),repeat=4):
        weight = (x if first else 1-x)*(x if second else 1-x)*(p if flag else 1-p)/2
        trigger = bool(flag and first)
        y, saved = (battery, second) if trigger else (second, battery)
        require(y+saved == battery+second, "rare controlled swap")
        key = (first,y)
        ydist[key] = ydist.get(key,0)+weight
    variation = sum(abs(v-(x if u else 1-x)*(x if w else 1-x)) for (u,w),v in ydist.items())/2
    require(variation == p*x*abs(F(1,2)-x), "history weight")
    cond = abs(ydist[1,1]/x-x)
    require(cond*x == variation, "conditional extraction")
    hx = -x*log(x)-(1-x)*log(1-x)
    b = float(p)*(hx+x*(hx-log(2)) + x*(F(1,2)-x)*log((1-x)/x))
    require(abs(b-float(p)*(hx-x*log(4*x*(1-x))/2)) < 1e-33, "entropy budget")
    max_b = max(max_b,b)
    print("History probe", x, "joint TV", variation, "conditional TV", cond, "b", b)
alpha = sqrt(max_b/2)
e1 = sqrt(20*alpha)
e2 = min(1,e1+sqrt(80*(e1+alpha)))
require(float(p/2)<e2<1, "finite two-use recursion")
print("History example E1 E2 and targeted TV",e1,e2,float(p/2))

# Numerical illustrations of conditioning in the spin example. Compare
# with the alternative commutator lift derived in the accompanying note.
for beta in (1e-10,1e-20):
    old = 0
    for n in range(1,6):
        r = min(1,(old+beta)/(2/9)**(n-1))
        old = min(1,old+sqrt(2*(4+(76/27)/gap)*r))
        cost, prior = 0, 0
        for k in range(1,n+1):
            width = 4**k*((4/9)**(2*k)-(1/9)**(2*k))+2*((4/9)**k-(1/9)**k)
            now = sqrt(4**(n-k)*width*beta)
            cost += 2*(9**(k-1)*(now+(4/9)*prior))**2/float(gap)
            prior = now
        direct = min(1,2**(n-1)*sqrt(2*cost))
        print("Spin beta n E_ladder E_direct",beta,n,"%.7g" % old,"%.7g" % direct)
# The two even Bell states give different parity diagnostics.
# Within the even sector, X product exchanges the basis states.
for sign in [1,-1]:
    rho = ((F(1,2), F(sign,2)),(F(sign,2), F(1,2)))
    p = [sum(rho[i][j]*(1 if i==j else retain)
             for i,j in product(range(2),repeat=2))/2
         for retain in [1,0,-1]]
    require(p==([1,F(1,2),0] if sign==1 else [0,F(1,2),1]),"Bell sign")
    print("Even Bell relative sign", sign, "XX positive", *p)
print("All independent checks passed.")
