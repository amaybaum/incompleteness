"""Contents that reading empties: two explicit worlds for the nine comparisons of three bodies, and a one-to-one contact.
World O (odd sign): contents = a line or column with three values of the right product; a reading inside repeats; a reading q outside keeps
the one value that fits q, shows a fresh digit for q, and fills in the third. World E (even sign): reciprocal bits, answers q1+q2, p1+p2, sum."""
from itertools import product, permutations
from fractions import Fraction as F
Q=[(i,j) for i in range(3) for j in range(3)]
fit=lambda p,q: p!=q and (p[0]==q[0] or p[1]==q[1])
ctx=[tuple((i,j) for j in range(3)) for i in range(3)]+[tuple((i,j) for i in range(3)) for j in range(3)]
def check(name,X,step,ds,signs):
    want=lambda c: signs[c] if c<3 else 0
    nx=lambda q,d,x: step(q,d,x)[1]; an=lambda q,d,x: step(q,d,x)[0]
    # Through: close each after-content under readings that fit
    bad=0
    for q in Q:
        for x in X:
            for d in ds:
                b,y=step(q,d,x); seen={y}; todo=[y]
                while todo:
                    z=todo.pop(); bad+=any(an(q,e,z)!=b for e in ds)
                    for r in Q:
                        if fit(q,r):
                            for e in ds:
                                w=nx(r,e,z)
                                if w not in seen: seen.add(w); todo.append(w)
    wrong=0
    for c,C in enumerate(ctx):
        for o in permutations(C):
            for x in X:
                for dd in product(ds,repeat=3):
                    y=x; s=0
                    for q,d in zip(o,dd): b,y=step(q,d,y); s^=b
                    wrong+= s!=want(c)
    A={q:{nx(q,d,x) for x in X for d in ds} for q in Q}
    lack=[sum(x not in A[q] for q in Q) for x in X]
    print(name,": contents",len(X),"; broken repeats",bad,"; wrong products",wrong,"; questions lacked per content: min",min(lack),"max",max(lack))
    # does any count of a later plan see that q was read on the even spread? smallest set of functionals closed under all acts
    n=len(X); ix={x:i for i,x in enumerate(X)}
    span=[]; 
    def red(v):
        for piv,b in span:
            if v[piv]: f=v[piv]; v=[a-f*c for a,c in zip(v,b)]
        return v
    def add(v):
        v=red(v); p=next((i for i,a in enumerate(v) if a),None)
        if p is None: return False
        f=v[p]; span.append((p,[a/f for a in v])); return True
    todo=[[F(1)]*n]; add(todo[0]); k=0
    while k<len(todo):
        v=todo[k]; k+=1
        for q in Q:
            for b in (0,1):
                w=[sum((v[ix[step(q,d,x)[1]]] for d in ds if step(q,d,x)[0]==b),F(0))/len(ds) for x in X]
                if add(w): todo.append(w)
    kept=seen=0
    for q in Q:
        m=[F(0)]*n
        for x in X:
            for d in ds: m[ix[nx(q,d,x)]]+=F(1,len(ds)*n)
        kept+= all(a==F(1,n) for a in m)
        seen+= any(sum(v[i]*(m[i]-F(1,n)) for i in range(n)) for v in todo)
    print("  plans of any length count",len(todo),"independent things; even spread of contents kept by",kept,"of 9 readings; change seen by some later plan for",seen,"of 9")
# odd world: column products +, line products -
XO=[(c,v) for c in range(6) for v in product((0,1),repeat=3) if sum(v)%2==(1 if c<3 else 0)]
def stepO(q,d,x):
    c,v=x; C=ctx[c]
    if q in C: return v[C.index(q)],x
    r=next(r for r in C if fit(r,q)); c2=next(k for k,D in enumerate(ctx) if r in D and q in D); D=ctx[c2]
    val={r:v[C.index(r)],q:d}; t=next(s for s in D if s not in val); val[t]=(val[r]+d+(1 if c2<3 else 0))%2
    return d,(c2,tuple(val[s] for s in D))
check("odd world O",XO,stepO,(0,1),[1,1,1])
# even world: three reciprocal bits (q,p); letters: q, p, q+p; couples 12,23,13; the kick turns the other quantity of both bodies by a common fair digit
XE=list(product((0,1),repeat=6)); cp=[(0,1),(1,2),(0,2)]
def stepE(q,d,x):
    (i,j)=cp[q[0]]; x=list(x); g=lambda k:(x[2*k],x[2*k+1],x[2*k]^x[2*k+1])[q[1]]
    b=g(i)^g(j)
    for k in (i,j):
        if q[1]==0: x[2*k+1]^=d
        elif q[1]==1: x[2*k]^=d
        else: x[2*k]^=d; x[2*k+1]^=d
    return b,tuple(x)
check("even world E",XE,stepE,(0,1),[0,0,0])
# a one-to-one contact that settles an open body, using a ready device. body (f: 1 = settled, b), device (F: 1 = ready, d), record R
def contact(s):
    f,b,Fl,d,R=s
    if f==0 and Fl==1: b^=d; return (1,b,0,d,R^b)
    if f==1 and Fl==0: return (0,b^d,1,d,R^b)
    if f==1: return (1,b,1,d,R^b)
    return s
S=list(product((0,1),repeat=5)); im=[contact(s) for s in S]
print("contact: one-to-one",len(set(im))==32,end="; ")
from collections import Counter
for name,sel in (("device in its even spread",lambda s:True),("device ready",lambda s:s[2]==1)):
    c=Counter(contact(s)[:2] for s in S if sel(s)); print(name+": body contents afterwards",sorted(c.items()),end="; ")
print()
rep=lambda sel:sum(1 for s in S if sel(s) for d in (0,1) if s[4]==0 and contact((*contact(s)[:2],1,d,0))[4]!=contact(s)[4])
print("second reading (ready device) differs from first: first device ready",rep(lambda s:s[2]==1),"of 16; first device not ready",rep(lambda s:s[2]==0),"of 16")
# a silent far law with S = 4 and repeatable answers: each side fresh (None) or read (letter, answer)
sides=[None]+list(product((0,1),repeat=2)); XZ=list(product(sides,repeat=2))
def stepZ(q,d,x):
    s,l=q; me,ot=x[s],x[1-s]
    if me is not None: return me[1],x
    b=d if ot is None else ot[1]^(l&ot[0])
    y=list(x); y[s]=(l,b); return b,tuple(y)
QZ=list(product((0,1),repeat=2)); ok=True
for q in QZ:
    for x in XZ:
        for d in (0,1):
            b,y=stepZ(q,d,x); todo=[y]; seen={y}
            while todo:
                z=todo.pop(); ok&=all(stepZ(q,e,z)[0]==b for e in (0,1))
                for r in QZ:
                    if r[0]!=q[0]:
                        for e in (0,1):
                            w=stepZ(r,e,z)[1]
                            if w not in seen: seen.add(w); todo.append(w)
x0=(None,None); S4=sum((-1)**(x&y)*F(sum((-1)**(stepZ((0,x),d,x0)[0]^stepZ((1,y),e,stepZ((0,x),d,x0)[1])[0]) for d in (0,1) for e in (0,1)),4) for x in (0,1) for y in (0,1))
aft={q:{stepZ(q,d,x)[1] for x in XZ for d in (0,1)} for q in QZ}
print("silent far law: answers repeat beside far readings",ok,"; S =",S4,"; fresh contents can follow a near reading:",any(x0 in aft[(1,y)] for y in (0,1)),"; least share required (S-2)/2 =",(S4-2)/2)
# one body, readings that keep one spread and repeat with error e (answers recorded before serve as list; each costs e once)
from math import sin,pi
D=lambda deg:sin(deg*pi/360)**2
print("one body: differ 0-90 %.3f, 0-45-90 %.3f; repeats must fail at least: three contacts 0, 45, 90: %.3f ; N steps of 180/N, opposite = same contact renamed: %.3f (N=%d); opposite = contact of its own: %.3f (N=%d)"
  %((D(90),2*D(45),(D(90)-2*D(45))/3)+max((1/N-D(180/N),N) for N in range(2,20))+max(((1-N*D(180/N))/(N+1),N) for N in range(2,20))))
