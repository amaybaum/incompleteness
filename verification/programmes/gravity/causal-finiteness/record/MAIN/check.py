"""Controls for the growth of cells. Pure Python, a few seconds.
1. every locally refining map on small rings, q=2: count of images against q^N (exhaustive over a rule class).
2. toy expansion: each doubling inserts blank cells, then r reversible mixing steps (speed one).  Rank over GF(2)
   of the map from old cells to a patch of V cells: falls to a number that depends on r, not on V.
3. same rule on a ring that keeps its cells: full rank, nothing lost (control)."""
import itertools, sys
ok=True
def say(c,t,*a):
    global ok; ok&=bool(c); print("ok  " if c else "FAIL",t,*a)
# 1: new pair of cells = any function of (x_i, x_{i+1}); ring of N cells -> 2N cells
best=0
N=4
for tab in itertools.product(range(4),repeat=4):
    im={tuple(tab[2*x[i]+x[(i+1)%N]] for i in range(N)) for x in itertools.product((0,1),repeat=N)}
    best=max(best,len(im))
say(best==2**N,"ring of 4 -> 8 cells, all 256 local refinements: most contents reached",best,"of",4**N)
# 2: linear second-order mixing p,c -> c, p + left + right + c (reversible)
def rank(v):
    piv={}
    for x in v:
        while x:
            h=x.bit_length()
            if h in piv: x^=piv[h]
            else: piv[h]=x; break
    return len(piv)
def mix(p,c,r):
    n=len(c)
    for _ in range(r):
        p,c=c,[p[i]^c[i-1]^c[(i+1)%n]^c[i] for i in range(n)]
    return p,c
def run(V,r,D,insert=True):
    M=96                       # old cells on a ring, two slices
    p=[1<<i for i in range(M)]; c=[1<<(M+i) for i in range(M)]
    out=[]
    for d in range(D+1):
        n=len(c); a=n//2-V//2
        out.append(rank(p[a:a+V]+c[a:a+V]))
        if insert:
            # keep the middle in view, drop far cells so that the lists stay short
            a=n//2-M//2; p,c=p[a:a+M],c[a:a+M]
            p=[y for x in p for y in (x,0)]; c=[y for x in c for y in (x,0)]
        p,c=mix(p,c,r)
        if insert:             # cut the cells touched by the artificial cut
            p,c=p[r:len(p)-r],c[r:len(c)-r]
    return out
for r in (1,2,4):
    res={V:run(V,r,7) for V in (16,32,48)}
    lim=[v[-1] for v in res.values()]
    say(len(set(lim))==1 and lim[0]<=8*r+8,f"doubling with {r} mixing steps: rank of the patch after 0..7 doublings",res)
res=run(32,2,7,insert=False)
say(set(res)=={64},"control, no new cells: rank stays full",res)
print("all as expected" if ok else "NOT as expected"); sys.exit(not ok)
