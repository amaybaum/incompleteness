"""AX, second target (A1): noise and kicks by linear programme, real quantum theory and tables, the eight-content world, scope of 'no contact'."""
from fractions import Fraction as F
from itertools import product
import math,random,sys,io,contextlib
with contextlib.redirect_stdout(io.StringIO()): import own
lp=own.lp
def nullsp(rows,n):
    R=[list(map(F,r)) for r in rows]; piv=[]; r=0
    for c in range(n):
        p=next((i for i in range(r,len(R)) if R[i][c]),None)
        if p is None: continue
        R[r],R[p]=R[p],R[r]; R[r]=[v/R[r][c] for v in R[r]]
        for i in range(len(R)):
            if i!=r and R[i][c]: f=R[i][c]; R[i]=[u-f*v for u,v in zip(R[i],R[r])]
        piv.append(c); r+=1
    out=[]
    for c in range(n):
        if c not in piv:
            v=[F(0)]*n; v[c]=F(1)
            for i,p in enumerate(piv): v[p]=-R[i][c]
            out.append(v)
    return out
def best(pts,q,eps=None,joint=False):
    """contents pts (answers +1/-1), V = 1 and the single answers. Reading of question q: M[o][x][y] = chance (shows o, x -> y); each M[o] maps V into V.
    joint: largest p with: every content gives its own answer AND stays, in at least p of the runs (noise free).
    else: largest chance of staying, every content, when the shown answer is wrong in at most eps of the runs."""
    n=len(pts); V=[[1]*n]+[[x[j] for x in pts] for j in range(len(pts[0]))]; N=nullsp(V,n)
    ix=lambda o,x,y:(o*n+x)*n+y; nv=2*n*n+1+n+(0 if joint else n); P=2*n*n; A=[];b=[]
    def row(d,r):
        v=[0.0]*nv
        for k,w in d: v[k]+=float(w)
        A.append(v); b.append(float(r))
    for x in range(n): row([(ix(o,x,y),1) for o in (0,1) for y in range(n)],1)
    for o in (0,1):
        for d in N:
            for v in V: row([(ix(o,x,y),d[x]*v[y]) for x in range(n) for y in range(n) if d[x]*v[y]],0)
    for x in range(n):
        own_=0 if pts[x][q]==1 else 1
        row([(ix(own_,x,x),1)]+([] if joint else [(ix(1-own_,x,x),1)])+[(P,-1),(P+1+x,-1)],0)
        if not joint: row([(ix(1-own_,x,y),1) for y in range(n)]+[(P+1+n+x,1)],eps)
    c=[0.0]*nv; c[P]=-1.0
    return -lp(A,b,c,1e-9)
SQ=list(product((1,-1),repeat=2)); CU=list(product((1,-1),repeat=3)); ARC=[x for x in CU if not(x[0]==x[2]!=x[1])]
print("1. NOISE. Worlds with V = constant and the single answers (so the question stays protected); best device allowed by likeness (numerical)")
for name,p,es in (("square",SQ,(0,.01,.1,.25,.5)),("six arcs",ARC,(0,.1)),("cube",CU,(0,.1))):
    print(f"   {name}: most runs in which every content shows its own answer AND stays: {best(p,0,joint=True):.4f}; every content stays at most, with wrong answers in at most",{e:round(best(p,0,e),4) for e in es})
print("2. REAL QUANTUM THEORY: 400 pairs of real waves as own contents; joint counts = 10 symmetric tables")
random.seed(3); P=own.P
ws=[((1-t*t),(2*t)) for t in random.sample(range(2,10**6),20)]; L=[(u,v) for u in ws for v in ws]
S=[(i,j) for i in range(4) for j in range(i,4)]; vec=lambda u,v:[u[0]*v[0],u[0]*v[1],u[1]*v[0],u[1]*v[1]]
full=[[ (lambda z:z[i]*z[j])(vec(u,v)) for u,v in L] for i,j in S]
T=[[a*b for a,b in ((f(u),g(v)) for u,v in L)] for f in (lambda u:u[0]*u[0],lambda u:u[0]*u[1],lambda u:u[1]*u[1]) for g in (lambda u:u[0]*u[0],lambda u:u[0]*u[1],lambda u:u[1]*u[1])]
yy=[(lambda z:-2*z[0]*z[3]+2*z[1]*z[2])(vec(u,v)) for u,v in L]
print("   independent joint counts on unlinked contents:",own.rank(full),"; separate answers:",own.rank(T),"; both together:",own.rank(full+T),"; YY on every unlinked pair is 0:",not any(yy),"; on the pair (00+11)/sqrt2: -1")
print("3. EIGHT CONTENTS, rebuilt")
c=[[F(1),F(1,2),F(-1,2)],[F(1,2),F(1),F(1,2)],[F(-1,2),F(1,2),F(1)]]
def K(q,x,y):
    if x[q]!=y[q]: return F(0)
    r=F(1)
    for m in range(3):
        if m!=q: r*=(1+c[q][m]*x[q]*y[m])/2
    return r
print("   later chances depend on the answer only:",all(sum(K(q,x,y)*y[m] for y in CU)==c[q][m]*x[q] for q in range(3) for m in range(3) for x in CU),
  "; spread moved by",sum(abs(sum(F(1,8)*K(0,x,y) for x in CU)-F(1,8)) for y in CU)/2,"; changes",[str(sum(F(1,8)*K(q,x,y) for x in CU for y in CU if y[m]!=x[q])) for q,m in ((0,1),(1,2),(0,2))],
  "; some content moves in",max(1-K(0,x,x) for x in CU),"of the runs")
print("4. KICK NEEDED BY THE QUANTUM NUMBERS: content 'yes along q, no along m', after a reading of q; m then says yes in cos^2(t/2), so it has moved at least so often:",
  {t:round(math.cos(math.radians(t/2))**2,3) for t in (60,45,22.5)})
print("5. SCOPE OF 'NO CONTACT', with A1's own counting procedure on further bodies")
src=open('../A1/contacts.py').read(); src=src[:src.index("e = lambda i, s")]; g={}; exec(src,g)
G3=[(i,j) for i in (0,1) for j in (0,1)]
for name,p in (("square, each corner held by two twins",[x for x in G3 for _ in (0,1)]),("square corners and middles of two opposite sides",[(-1,-1),(-1,1),(1,-1),(1,1),(0,-1),(0,1)])):
    pr,d=g['proj'](p); one=g['order'](pr); two=g['order'](g['kron'](pr)); print(f"   {name}: {len(p)} contents; contacts respecting likeness {two}; turns and exchange {2*one*one}")
print("6. SMALL NOISE, SMALL KICK, STILL PROTECTED: contents x+,x-,y+,y-; question a: x no, y yes; t = 1/100")
t=F(1,100); N0=[[0]*4 for _ in range(4)]; N1=[[0]*4 for _ in range(4)]       # N0: shows no, N1: shows yes
m=(1-t)/(1+t)
for i in (0,1): N0[i][i]=m; N0[i][2+i]=m*t; N1[i][3-i]=t                      # x: 'no' and stays; 'no' -> y same sign; 'yes' (wrong) -> y other sign
for i in (2,3): N1[i][i]=F(1)
assert all(sum(N0[i])+sum(N1[i])==1 for i in range(4))
gy=[F(1,2)-t/2,F(1,2)+t/2,F(1),F(0)]                                          # question g, then new contents y+ (yes) or y- (no)
maps=[lambda v:[sum(a*b for a,b in zip(r,v)) for r in N0],lambda v:[sum(a*b for a,b in zip(r,v)) for r in N1],lambda v:[p*v[2] for p in gy],lambda v:[(1-p)*v[3] for p in gy]]
def rk(vs): return 4-len(nullsp(vs,4))
V=[[F(1)]*4]; grow=True
while grow:
    grow=False
    for v in list(V):
        for f in maps:
            w=f(v)
            if rk(V+[w])>rk(V): V.append(w); grow=True
d=nullsp(V,4); lumps=len({tuple(v[i] for v in V) for i in range(4)})
print("   accessible numbers",rk(V),"of 4, contents told apart",lumps,": genuine likeness",rk(V)<lumps,"; unseen difference",[str(a) for a in d[0]])
print("   wrong answers",str(t),"at most; kick",str(1-m),"at most; fact a ordinary:",rk(V+[[0,0,v[2],v[3]] for v in V])==rk(V))
