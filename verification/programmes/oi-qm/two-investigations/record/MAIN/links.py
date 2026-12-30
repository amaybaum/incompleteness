"""Coordinator: (1) is the reciprocal contact of #2117 round 8 one interaction? (2) their pair (two present values of two sites) under the additive law with one known digit per cell."""
import sys, itertools, random, io, contextlib
sys.path.insert(0,'MAIN')
with contextlib.redirect_stdout(io.StringIO()): import round8 as r
def data(bits,C,F,T=2):
    import numpy as np
    now=np.zeros((r.L,)*3,int); old=now.copy()
    for s,b in zip(r.D,bits): r.put(now,[s],b)
    r.put(now,F); r.put(old,C+r.R); h=[now]
    for _ in range(T): now,old=r.step(now,old); h.append(now)
    return r.rd(h[T],r.D)
left=lambda l:[s for s in l if s[0]<0]; right=lambda l:[s for s in l if s[0]>0]
full=lambda b:(1-b[0],b[1]^b[3],b[2]^b[0],1-b[3])
A=list(itertools.product((0,1),repeat=4))
print('all contact cells: right', all(data(b,r.C,r.F0)==full(b) for b in A))
print('only the cells near -2: X goes A->B as before', all((data(b,left(r.C),left(r.F0))[i]==full(b)[i]) for b in A for i in(0,2)),'; P transfer B->A still there', all(data(b,left(r.C),left(r.F0))[1]==full(b)[1] for b in A))
print('only the cells near +2: P goes B->A as before', all((data(b,right(r.C),right(r.F0))[i]==full(b)[i]) for b in A for i in(1,3)),'; X transfer still there', all(data(b,right(r.C),right(r.F0))[2]==full(b)[2] for b in A))
# (2)
random.seed(2); L=9; E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]; m=lambda s:tuple(a%L for a in s)
S=list(itertools.product(range(L),repeat=3)); nb=lambda s:[m(tuple(a+b for a,b in zip(s,e))) for e in E]
sites=[m((-2,0,0)),m((2,0,0))]; helper=[m((-3,0,0)),m((3,0,0))]
for q in(2,3,6):
    ok=0
    for _ in range(20):
        now={s:random.randrange(q) for s in S}; old={s:random.randrange(q) for s in S}
        x,p=random.randrange(q),random.randrange(q); now[sites[0]],now[sites[1]]=x,p
        k=[sum(now[n] for n in nb(h) if n not in sites)-old[h] for h in helper]  # uses "before" of the helper, "now" of its outer neighbours: one digit per cell
        new={s:(sum(now[n] for n in nb(s))-old[s])%q for s in sites+helper}
        ok+= tuple(now[s] for s in sites)==(x,p)==tuple((new[h]-c)%q for h,c in zip(helper,k))
    print('q',q,'pair of two present values is one fact after one step (two separate regions):',ok,'of 20')
