"""Small finite reconstructions for DEPTH.md. Python 3.10+, standard library."""
from collections import Counter
from functools import cache
from itertools import combinations, permutations, product
from math import factorial as fac, prod


# A profile and a hidden pair each take one of four values.
# Local test: no inverse-and-observe cell can fix either input sign.
def ambiguous(f):
    for t in set(f):
        inputs = [i for i,r in enumerate(f) if r == t]
        if any(len({(i >> b) & 1 for i in inputs}) < 2 for b in (0,1)):
            return False
    return True


rows = [f for f in product(range(4),repeat=4) if ambiguous(f)]
assert len(rows) == 16
assert all(a == d and b == c for a,b,c,d in rows)
accepted = Counter()
for table in product(rows,repeat=4):
    if any(sum(r.count(i) for r in table) != 4 for i in range(4)):
        continue
    split = {q for q,r in enumerate(table) if len(set(r)) > 1}
    if split and not split & {1,2}:
        assert split == {0,3}
        # For each sign in profile 00, some same-visible partner reaches a 1.
        for h in (0,1):
            assert any(table[0][2*h+k] in (1,2,3) for k in (0,1))
    accepted[len(split)] += 1
assert accepted[0] == fac(4)
assert sum(accepted.values()) * 8**4 == fac(8)*2**8
print('Visible signatures among 16^4 candidates, by number of split rows', sorted(accepted.items()))


# Ordered gate pairs on two carriers, both orientations. The dead set of
# profiles is stable under the input swap, which interchanges profiles 1,2.
V = frozenset(range(4))
stable = [frozenset(k for k,s in enumerate(mask) if s)
          for mask in product(range(2),repeat=4) if mask[1] == mask[2]]


def counts(by_row):
    # Optional restriction that the first visible bit must be preserved.
    def sizes(s):
        return ([sum(q//2 == a for q in s) for a in range(2)] if by_row else [len(s)])

    def autonomous(s): return prod(fac(n)*24**n for n in sizes(s))
    def equivariant(s): return prod(fac(2*n)*2**(2*n) for n in sizes(s))
    def both(s): return prod(fac(n)*8**n for n in sizes(s))

    @cache
    def all_active(s):
        return equivariant(s)**2 - sum(both(d)**2*all_active(s-d)
                                         for d in stable if d and d <= s)

    by_dead = {tuple(sorted(d)): autonomous(d)**2 * all_active(V-d) for d in stable}
    two = sum(by_dead.values())
    three = autonomous(V)**2 + equivariant(V)**2 - both(V)**2
    all_pairs = (fac(8)**2 if by_row else fac(16))**2
    print('First visible fixed?', by_row)
    print('Exact dead-profile set and count on two slots', sorted(by_dead.items()))
    print('Minimum working slots and table-pair counts', {2:all_pairs-two,3:two-three,'never':three})

    # Independent count by the 255 terms of an inclusion-exclusion formula.
    def intersection(ds):
        patterns = {i:tuple(i in d for d in ds) for i in V}
        single_gate = 1
        for m in set(patterns.values()):
            cells = {i for i in V if patterns[i] == m}
            single_gate *= (autonomous if all(m) else both if any(m) else equivariant)(cells)
        return single_gate**2

    terms = [sum(map(intersection, combinations(stable,k))) for k in range(1,9)]
    check = sum((-1)**j * t for j,t in enumerate(terms))
    assert two == check
    print('Inclusion-exclusion by intersection order', terms)
    return two, three


assert counts(False) == (172435420741632,169935749775360)
counts(True)


# Records and a sharp example. Letter (q,p) occupies 2*q+p.
def w0(a,b):
    return a, b ^ (2 if a < 2 else 0)


def j0(a,b):
    if a < 2:
        return a, b ^ (((a^b)&1)<<1)
    if b >= 2:
        return a, b ^ (a&1)
    return a,b


def act(x,g,i,j):
    z = list(x)
    z[i],z[j] = g(z[i],z[j])
    return tuple(z)


def obs(x):
    return tuple(t >> 1 for t in x)


states = tuple(product(range(4), repeat=2))
for g in (w0,j0):
    assert all(g(*g(*x)) == x and g(*x)[0] == x[0] for x in states)


def partition(n):
    # Distinguishability by words of increasing length until stable.
    xs = tuple(product(range(4), repeat=n))
    adj = {x:tuple(act(x,g,i,j) for i,j in permutations(range(n),2) for g in (w0,j0))
           for x in xs}
    classes = {x:obs(x) for x in xs}
    while True:
        names = {}
        refined = {}
        for x in xs:
            key = classes[x],tuple(classes[y] for y in adj[x])
            refined[x] = names.setdefault(key,len(names))
        if len(names) == len(set(classes.values())):
            break
        classes = refined
    blocks = [[x for x in xs if refined[x] == i] for i in range(len(names))]
    known = sum(any(len(set(axis)) == 1 for axis in zip(*batch)) for batch in blocks)
    return sorted(Counter(map(len,blocks)).items()),known


for n in (2,3):
    result = partition(n)
    assert (result[1] == 0) == (n == 2)
    print('Sharp example, slots, (size, classes), classes with known letter', n, *result)


# Fixed visible C. Each q input permits only hidden permutations conserving Q.
# q=2*a+b, p=2*u+v in both directions.
def charge(q,p): return (q&p).bit_count() % 2
def write(q): return q^(q>>1)


def permitted(q):
    return [f for f in permutations(range(4))
            if all(charge(q,p) == charge(write(q),f[p]) for p in range(4))]


z = Counter()
for g in product(*(permitted(q) for q in range(4))):
    z['conserving'] += 1
    z['lane separated'] += len(set(g)) == 1
    if all(g[write(q)][g[q][p]] == p for q,p in states):
        z['involutions'] += 1
        z['involutions fixing second p'] += all((g[q][p]^p)&1 == 0 for q,p in states)
assert z == {'conserving':1536,'involutions':160,'lane separated':1,'involutions fixing second p':16}
print('Conservation for fixed visible C', sorted(z.items()))


# Fixed exterior meter only. The target is slot 0 throughout.
def h(a,b): return (a&1)*2+(a>>1), b
def c(a,b): return a^(b&1),b^(a&2)


def taps(word,qa,qb):
    classes = {}
    for u,v in product(range(2),repeat=2):
        x = (2*qa+u,2*qb+v)
        log = ()
        for g,i in word:
            x = act(x,g,i,1-i)
            log += (x[1]>>1,)
        classes.setdefault(log,set()).add(x[0])
    return any(len(a) == 1 for a in classes.values())


actions = tuple(product((h,c),range(2)))
for k in range(4):
    trials = [taps(w,a,b) for w in product(actions,repeat=k)
              for a,b in product(range(2),repeat=2)]
    assert any(trials) == (k == 3)
    print('Exterior tap length, successful word/visible pairs, total', k,sum(trials),len(trials))
print('All exact checks passed.')
