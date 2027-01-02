# Two exact checks for item 4 (ranks over the rationals, integer elimination).
from fractions import Fraction
from itertools import combinations, permutations, product
def rank(rows):
    rows=[[Fraction(x) for x in r] for r in rows]; r=0
    for c in range(len(rows[0])):
        p=next((i for i in range(r,len(rows)) if rows[i][c]),None)
        if p is None: continue
        rows[r],rows[p]=rows[p],rows[r]
        for i in range(r+1,len(rows)):
            if rows[i][c]:
                f=rows[i][c]/rows[r][c]; rows[i]=[a-f*b for a,b in zip(rows[i],rows[r])]
        r+=1
    return r
def closure(vec,gens):
    seen={vec}; todo=[vec]
    while todo:
        v=todo.pop()
        for g in gens:
            w=tuple(v[g[i]] for i in range(len(v)))
            if w not in seen: seen.add(w); todo.append(w)
    return list(seen)
def pairs_orbit(n,gens):
    seen={(0,1)}; todo=[(0,1)]
    while todo:
        a,b=todo.pop()
        for g in gens:
            w=(g[a],g[b])
            if w not in seen: seen.add(w); todo.append(w)
    return len(seen)
# (a) two toy bits: 16 contents, affine symplectic moves
V=list(product((0,1),repeat=4)); ix={v:i for i,v in enumerate(V)}
om=lambda a,b:(a[0]*b[1]+a[1]*b[0]+a[2]*b[3]+a[3]*b[2])%2
add=lambda a,b:tuple((x+y)%2 for x,y in zip(a,b))
G=[[ix[add(v,u) if om(v,u) else v] for v in V] for u in V if any(u)]+[[ix[add(v,u)] for v in V] for u in V if any(u)]
f=tuple(v[0] for v in V)
print("toy pair: ordered pairs reached",pairs_orbit(16,G),"of",16*15,"; rank of moved readings",rank(closure(f,G)),"of 16")
# (b) ten contents = pairs out of five; moves = renaming the five; reading "contains 0"
T=list(combinations(range(5),2)); it={t:i for i,t in enumerate(T)}
H=[[it[tuple(sorted((s[a],s[b])))] for a,b in T] for s in permutations(range(5))]
f=tuple(1 if 0 in t else 0 for t in T)
print("pairs of five: ordered pairs reached",pairs_orbit(10,H),"of",90,"; rank",rank(closure(f,H)),"of 10")
