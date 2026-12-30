"""Coordinator: additive law, all present values known. p is one fact after two steps; with ONE neighbour also known before, the pair is. Every q."""
import random, itertools
random.seed(5); L=9
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
nb=lambda s:[tuple((a+b)%L for a,b in zip(s,e)) for e in E]
S=list(itertools.product(range(L),repeat=3)); N={s:nb(s) for s in S}; o=(0,0,0); m=lambda *s:tuple(a%L for a in s)
def star(c,skip): return [c]+[n for n in N[c] if n!=skip]
Bp,Bm=star(m(0,1,0),o),star(m(0,-1,0),o); C=star(m(2,0,0),m(1,0,0)); e1=m(1,0,0)
assert not set([e1]+Bp)&set(C+Bm) and not set(Bp)&set(Bm)
for q in (2,3,4,6,7,10):
    now={s:random.randrange(q) for s in S}; b1=random.randrange(q); ok=bad=0
    kp={e:sum(now[n] for n in N[o])-now[e] for e in(m(0,1,0),m(0,-1,0))}
    for t in range(4):
        for cell in (True,False):
            x,p=random.randrange(q),random.randrange(q)
            u=dict(now); v={s:random.randrange(q) for s in S}
            u[o]=x; v[o]=p
            if cell: v[e1]=b1
            a,b=u,v
            for _ in range(2): a,b={s:(sum(a[n] for n in N[s])-b[s])%q for s in S},a
            rd=lambda R:a[R[0]]-sum(b[n] for n in R[1:])
            for R in(Bp,Bm): assert (kp[R[0]]-rd(R))%q==p     # p from the slice alone
            k1=sum(now[n] for n in N[e1] if n!=o)-b1
            xa=(b[e1]-k1)%q; xb=(rd(C)+now[m(2,0,0)]-k1)%q
            if cell: assert xa==xb==x; ok+=1
            else: bad+= xa!=x
    print('q',q,'pair read twice in',ok,'of 4; control without that cell: x wrong in',bad,'of 4')
