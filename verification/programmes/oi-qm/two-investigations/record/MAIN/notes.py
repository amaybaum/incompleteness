"""Additive law, slice start (all 'now' outside the record known, all 'before' random). Two observers with separate cells who write down what they see OUTSIDE the law (steps 0, 1, 2). Every q, two steps."""
import random, itertools
random.seed(6); L=9; m=lambda *s:tuple(a%L for a in s)
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
S=list(itertools.product(range(L),repeat=3)); N={s:[m(*(a+b for a,b in zip(s,e))) for e in E] for s in S}; o=(0,0,0)
obs=[(m(1,0,0),m(0,1,0)),(m(-1,0,0),m(0,-1,0))]
cells=[{e}|{f}|{n for n in N[f] if n!=o} for e,f in obs]; assert not cells[0]&cells[1] and o not in cells[0]|cells[1]
for q in(2,3,4,7):
    good=noted=0
    for _ in range(12):
        now={s:random.randrange(q) for s in S}; v={s:random.randrange(q) for s in S}; k=dict(now); k[o]=0
        x,p=now[o],v[o]; h=[(now,v)]
        for _ in range(2): a,b=h[-1]; h.append(({s:(sum(a[n] for n in N[s])-b[s])%q for s in S},a))
        for e,f in obs:
            xa=(h[1][0][e]-sum(k[n] for n in N[e])+h[0][1][e])%q                                    # needs the note 'before of e at step 0'
            pa=(sum(k[n] for n in N[o])-(h[2][0][f]-sum(h[2][1][n] for n in N[f] if n!=o))-k[f])%q    # last moment only
            good+=(xa,pa)==(x,p); noted+=1
    print('q',q,'observer has the pair from own notes:',good,'of',noted)
