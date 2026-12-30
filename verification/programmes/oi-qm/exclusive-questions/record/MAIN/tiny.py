"""Coordinator's independent check of the three-cell world: ring of 3 inside a 3x1x1 periodic cube, q=3, rounded rule."""
import itertools, sys
q=3; L=3
def step(s):
    n,b=s
    return (tuple(((4*n[i]+n[(i+1)%L]+n[(i-1)%L]+1)//3-b[i])%q for i in range(L)),n)
rec=[(v,w) for v in range(q) for w in range(q)]
regs=[(A,B) for k in (1,2) for A in itertools.combinations(range(L),k) for j in (1,2) for B in itertools.combinations(range(L),j) if not set(A)&set(B)]
def gives(states,A,val):  # is val a function of region A?
    d={}
    for s,v in zip(states,val):
        k=tuple((s[0][i],s[1][i]) for i in A)
        if d.setdefault(k,v)!=v: return False
    return True
X=[v for v,w in rec]; P=[w for v,w in rec]; XP=rec
xs=set();ps=set();both=set();long=0
for o in itertools.product(range(q),repeat=4):
    st=[((v,o[0],o[1]),(w,o[2],o[3])) for v,w in rec]; s0=list(st); t=0
    while True:
        g={}
        for A in {a for r in regs for a in r}:
            g[A]=(gives(st,A,X),gives(st,A,P))
        if any(g[A][0] and g[B][0] for A,B in regs): xs.add(o)
        if any(g[A][1] and g[B][1] for A,B in regs): ps.add(o)
        if any(all(g[A]) and all(g[B]) for A,B in regs): both.add(o)
        st=[step(s) for s in st]; t+=1
        if st==s0: break
    long=max(long,t)
print('starts',q**4,'longest return',long,'x fact',len(xs),'p fact',len(ps),'joint',len(both),'both somewhere',len(xs&ps))
print(sorted(xs)); print(sorted(ps))
