import random, itertools
q, al, d, L = 4, 2, 2, 6
sites = list(itertools.product(range(L), repeat=d))
def nb(x):
    for j in range(d):
        for s in (1, -1):
            y = list(x); y[j] = (y[j] + s) % L; yield tuple(y)
def step(c):
    return {x: (c[x][1], (al * sum(c[y][1] for y in nb(x)) - c[x][0]) % q) for x in sites}
def total(c):
    return sum((-1) ** c[x][0] + (-1) ** c[x][1] for x in sites)
random.seed(20261212)
bad = 0
for _ in range(500):
    c = {x: (random.randrange(q), random.randrange(q)) for x in sites}
    if total(step(c)) != total(c): bad += 1
z = {x: (0, 0) for x in sites}
o = dict(z); o[sites[0]] = (1, 0)
print("violations", bad, "total(0)", total(z), "total(delta0)", total(o))
# countercheck: alpha=1 (unit) must not conserve this density
al = 1
bad1 = sum(total(step(c)) != total(c) for c in [{x: (random.randrange(q), random.randrange(q)) for x in sites} for _ in range(200)])
print("alpha=1 violations", bad1)
ok = bad == 0 and total(z) == 72 and total(o) == 70 and bad1 > 0
print("PASS" if ok else "FAIL")
raise SystemExit(0 if ok else 1)
