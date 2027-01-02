"""One body, its device, a second body. Quantum numbers (the wave is used only to compute them), exact.
Body b: yes along 0. Contact along 60 with blank device d; NOBODY copies. Then b and d never meet again.
Side b: read along 0 or 120.  Side d: (Z) look at the pointer, or (H) let d meet a second body c, prepared yes along 0, along 60, then read c along 0."""
import sys; sys.path.insert(0,'../B2')
from pilot import N,vec,I,O
from fractions import Fraction as F
from itertools import product
def proj(t): u,v=vec(t); return [[u*u,u*v],[u*v,v*v]]
idx=lambda b,d,c:4*b+2*d+c
def on(w,M,q):            # 2x2 matrix on carrier q (0 b,1 d,2 c)
    r=[O]*8
    for s in product((0,1),repeat=3):
        for x in(0,1):
            t=list(s); t[q]=x; r[idx(*s)]=r[idx(*s)]+M[s[q]][x]*w[idx(*t)]
    return r
def add(a,b): return [x+y for x,y in zip(a,b)]
def neg(M): return [[I-M[0][0],O-M[0][1]],[O-M[1][0],I-M[1][1]]]
Xm=[[O,I],[I,O]]
def meet(w,q,t): return add(on(w,proj(t),q),on(on(w,neg(proj(t)),q),Xm,1))
def sq(w):
    s=O
    for x in w: s=s+x*x
    assert s.b==0; return s.a
z=vec(0); w=[O]*8
for b in(0,1):
    for c in(0,1): w[idx(b,0,c)]=z[b]*z[c]
w=meet(w,0,1)
Z=[[I,O],[O,O]]
def E(a,side):
    v=w; M=(Z,1)
    if side=='H': v=meet(w,2,1); M=(proj(0),2)
    r=F(0)
    for sa,A in((1,proj(a)),(-1,neg(proj(a)))):
        for sb,B in((1,M[0]),(-1,neg(M[0]))): r+=sa*sb*sq(on(on(v,A,0),B,M[1]))
    return r
if __name__=="__main__":
    e={(a*60,s):E(a,s) for a in(0,2) for s in'ZH'}
    print({k:str(v) for k,v in e.items()})
    print("E(0,Z)+E(120,Z)+|E(0,H)-E(120,H)| =",e[0,'Z']+e[120,'Z']+abs(e[0,'H']-e[120,'H']),"; own contents allow at most 2")
