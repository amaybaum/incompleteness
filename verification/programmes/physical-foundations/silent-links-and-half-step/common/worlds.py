"""One family of worlds. Every world has the same chance rule, the same fresh digit per contact, the same overwriting.
Only the list of relations / the acts / the mark change. Exact arithmetic. Directions in units of 1/5.
carrier content: ('d',v,c) or ('l',T,partner,c);  c = mark (hand, 0/1).  E(own a, partner b) = a.T b"""
import itertools, random
from fractions import Fraction as F
import numpy as np
AX=[tuple(s*5 if i==k else 0 for k in range(3)) for i in range(3) for s in (1,-1)]
TILT=sorted({tuple(a*b for a,b in zip(p,s)) for p in itertools.permutations((3,4,0)) for s in itertools.product((1,-1),repeat=3)})
D=AX+TILT                                                  # order of letters: x,y,z
OH=[tuple(tuple(s[i] if p[i]==j else 0 for j in range(3)) for i in range(3)) for p in itertools.permutations(range(3)) for s in itertools.product((1,-1),repeat=3)]
det=lambda m: round(float(np.linalg.det(np.array(m))))
mul=lambda a,b: tuple(tuple(sum(a[i][k]*b[k][j] for k in range(3)) for j in range(3)) for i in range(3))
tr=lambda a: tuple(zip(*a))
app=lambda a,v: tuple(sum(a[i][k]*v[k] for k in range(3)) for i in range(3))
dot=lambda a,b: sum(x*y for x,y in zip(a,b))
neg=lambda v: tuple(-x for x in v)
flat=lambda m: [x for r in m for x in r]
minus=lambda m: tuple(neg(r) for r in m)
I=((1,0,0),(0,1,0),(0,0,1)); mI=minus(I)
V=[I,((1,0,0),(0,-1,0),(0,0,-1)),((-1,0,0),(0,1,0),(0,0,-1)),((-1,0,0),(0,-1,0),(0,0,1))]
H=((0,0,-1),(0,1,0),(1,0,0))        # content turn x->z, z->-x, y->y (half-step)
M=((0,0,1),(0,1,0),(1,0,0))         # silent mirror x<->z, y->y
prodsign=lambda m: int(np.prod([x for r in m for x in r if x]))
O=[g for g in OH if det(g)==1]; TD=[g for g in OH if prodsign(g)==1]; ROT=[g for g in O if prodsign(g)==1]
class World:
    """rel0: relations for equal marks; marks: if True the relations for unequal marks are -rel0 and the pair test shows the relative mark"""
    def __init__(s,name,rel0,acts,marks=False,flip=lambda g:0,e=F(0)):
        s.name,s.rel0,s.acts,s.marks,s.flip,s.e=name,set(rel0),acts,marks,flip,e
        s.rels=[s.rel0]+([{minus(t) for t in rel0}] if marks else [])
        s.bases=[]
        for h in rel0:
            b=tuple(sorted(mul(h,v) for v in V))
            if b not in s.bases: s.bases.append(b)
    def bias(s,t): return t+4*s.e*t*(1-t)                  # uneven push: chance t of + becomes this; 0 and 1 stay
    def Q(s,w,i,n):
        c=w[i]; L=c[0]=='l'; t=s.bias(F(1,2) if L else (1+F(dot(c[1],n),25))/2); out=[]
        for o,p in ((1,t),(-1,1-t)):
            if not p: continue
            y=dict(w); nn=n if o>0 else neg(n)
            if L: y[c[2]]=('d',app(tr(c[1]),nn),w[c[2]][-1])
            y[i]=('d',nn,c[-1]); out.append((o,p,y))
        return out
    def C(s,w,i,j,b):
        c,e=w[i],w[j]; m=(c[-1]+e[-1])%2 if s.marks else 0; out=[]
        for v,t in enumerate(s.bases[b]):
            if m: t=minus(t)
            own=c[0]=='l' and c[2]==j
            if own: p=F(1+dot(flat(c[1]),flat(t)),4)
            elif c[0]=='d' and e[0]=='d': p=(1+F(dot(c[1],app(t,e[1])),25))/4
            else: p=F(1,4)
            assert p>=0, 'negative chance'
            if not p: continue
            y=dict(w)
            if not own:
                if c[0]=='l' and e[0]=='l':
                    r=mul(mul(tr(c[1]),t),e[1]); y[c[2]]=('l',r,e[2],w[c[2]][-1]); y[e[2]]=('l',tr(r),c[2],w[e[2]][-1])
                elif c[0]=='l': y[c[2]]=('d',app(tr(c[1]),app(t,e[1])),w[c[2]][-1])
                elif e[0]=='l': y[e[2]]=('d',app(tr(e[1]),app(tr(t),c[1])),w[e[2]][-1])
            y[i]=('l',t,j,c[-1]); y[j]=('l',tr(t),i,e[-1]); out.append(((m,v),p,y))
        return out
    def U(s,w,i,g):
        y=dict(w); c=w[i]; f=(c[-1]+s.flip(g))%2
        if c[0]=='d': y[i]=('d',app(g,c[1]),f)
        else:
            y[i]=('l',mul(g,c[1]),c[2],f); k=w[c[2]]; y[c[2]]=('l',tr(y[i][1]),i,k[-1])
        return [((),F(1),y)]
    def do(s,w,op): return {'q':s.Q,'c':s.C,'u':s.U}[op[0]](w,*op[1:])
    def tree(s,w,ops):
        d=[((),F(1),w)]
        for op in ops: d=[(r+(o,),p*q,y) for r,p,v in d for o,q,y in s.do(v,op)]
        return d
    def table(s,w,ops,final=False):
        t={}
        for r,p,y in s.tree(w,ops):
            k=(r,tuple(sorted(y.items()))) if final else r; t[k]=t.get(k,0)+p
        return t
    def linked(s,i,j,rng):
        m=rng.randrange(2) if s.marks else 0; ci=rng.randrange(2) if s.marks else 0
        t=rng.choice(sorted(s.rels[m])); return {i:('l',t,j,ci),j:('l',tr(t),i,(ci+m)%2)}
    def single(s,i,rng): return {i:('d',rng.choice(D),rng.randrange(2) if s.marks else 0)}
def swap_ok(W,w,p,q):
    a=W.table(w,[p,q],True); b=W.table(w,[q,p],True)
    return a=={((k[0][1],k[0][0]),k[1]):v for k,v in b.items()}
