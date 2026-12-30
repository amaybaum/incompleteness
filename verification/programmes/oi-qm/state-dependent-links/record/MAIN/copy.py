"""Can a cell of the lattice laws copy a single digit without changing it? Both laws, two-valued, cubic lattice, own code."""
import itertools
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def step(now,old,g):
    c={}
    for s in now:
        for e in E:
            t=tuple(a+b for a,b in zip(s,e)); c[t]=c.get(t,0)+1
    return {s for s in set(c)|old if (g(c.get(s,0))+(s in old))%2}, now
laws={'additive':lambda n:n%2,'rounded':lambda n:((n+1)//3)%2}
o=(0,0,0)
for name,g in laws.items():
    for help_ in (False,True):
        res={}
        for lam,p in itertools.product((0,1),repeat=2):
            now={o} if lam else set(); old={o} if p else set()
            if help_: now=now|{(2,0,0),(-2,0,0)}          # two further known ones
            n1,o1=step(now,old,g); res[lam,p]=(n1,o1)
        cells=set().union(*[r[0] for r in res.values()])
        copies=[c for c in cells if c!=o and all((c in res[l,p][0])==bool(l) for l,p in res)]
        kept=all((o in res[l,p][1])==bool(l) for l,p in res); partner=all((o in res[l,p][0])==bool(p) for l,p in res)
        print(f'{name:9} known surroundings {"with two ones" if help_ else "blank"}: exact copies of the digit after one tick: {len(copies)}; the digit itself still in its site: {kept}; its partner unchanged: {partner}')
