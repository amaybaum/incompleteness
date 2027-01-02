"""Likeness and order in the two strongest even worlds of the last round, "fresh links" and "careful links".  Exact.
usage: order.py FOLDER   (FOLDER = hidden-disturbance/C1 of the last round, which holds worlds.py and careful.py)"""
import sys, itertools as I
from fractions import Fraction as F
sys.path.insert(0,sys.argv[1]); sys.dont_write_bytecode=True
import worlds as M, careful as C
AX='XYZ'; PM=(1,-1); PR=((0,1),(1,2))
fresh=lambda k,w:M.f_cmp(w,PR[k],k)
def table(w):
    """all chances of three single answers together with the notes, unnormalised"""
    t={}
    for q in I.product(AX,repeat=3):
        for o,v in M.f_single(w,q).items():
            if v: t[q,o]=v
    return t
def ask1(w,b,A):
    """single question A to body b; runs sorted by the answer. A linked partner then has an arrow"""
    i='XYZ'.index(A); R={1:{},-1:{}}
    for (ar,lk,n,m),v in w:
        a=dict(ar)
        for s in PM:
            e=tuple(s*(h==i) for h in range(3)); c=dict(a)
            if b in a: ch=F(1+s*a[b][i],2); l=lk
            else:
                x,y,N=lk; o=y if b==x else x; c[o]=M.mv(M.tr(N),e) if b==x else M.mv(N,e); ch=F(1,2); l=None
            c[b]=e; M.add(R[s],(tuple(sorted(c.items())),l,n,m),v*ch)
    return {s:frozenset(R[s].items()) for s in R}
def reach(starts,read):
    seen=[C.begin(x) for x in starts]
    for w in seen:
        for v in (M.f_turn(w,0),read(0,w),read(1,w)):
            if v not in seen: seen.append(v)
    return seen
def order_shows(S,read):
    """P1: read the outside body before or after the comparison of the other two"""
    n=bad=0
    for w in S:
        for k,b in ((0,2),(1,0)):
            for A in AX:
                x=ask1(read(k,w),b,A); y=ask1(w,b,A)
                for s in PM:
                    n+=1; bad+=table(x[s])!=table(read(k,y[s]))
    return n,bad
def classes(S,read):
    """P3: alike before (same table), alike after the comparison?"""
    g={}
    for w in S: g.setdefault(frozenset(table(w).items()),[]).append(w)
    n=bad=0
    for c in g.values():
        for w in c[1:]:
            for k in (0,1): n+=1; bad+=table(read(k,c[0]))!=table(read(k,w))
    return n,bad
def linear(S):
    """after-table of a fresh-links comparison as a linear function of the table before: chance and far arrow for each D"""
    L=['1']+list(AX)
    def av(w):
        T={}
        for (ar,lk,n,m),v in w:
            a=dict(ar); vec=lambda i:(1,)+tuple(a[i])
            for h in I.product(range(4),repeat=3):
                if lk is None: x=vec(0)[h[0]]*vec(1)[h[1]]*vec(2)[h[2]]
                else:
                    i,j,N=lk; k=3-i-j; x=vec(k)[h[k]]*((1 if h[i]==h[j]==0 else 0) if 0 in (h[i],h[j]) else N[h[i]-1][h[j]-1])
                T[h,n,m]=T.get((h,n,m),0)+v*x
        return T
    ok=True
    for w in S:
        T=av(w)
        for k,(p,out) in enumerate((((0,1),2),((1,2),0))):
            new={}
            for (h,n,m),x in T.items():
                i,j=h[p[0]],h[p[1]]
                if i!=j: continue
                for D in M.DS:
                    d=(1,D[0][0],D[1][1],D[2][2]); nm=(d[3],m) if k==0 else (n,d[3])
                    for c in range(4):
                        g=[0]*3; g[out]=h[out]; g[p[0]]=g[p[1]]=c; key=(tuple(g),)+nm
                        new[key]=new.get(key,0)+x*d[i]*d[c]*F(1,4)
            A={k_:v for k_,v in av(fresh(k,w)).items() if v}; B={k_:v for k_,v in new.items() if v}; ok&=A==B
    return ok
ST=['XXX','ZXX','XZX','XXZ','XZZ']
for name,read in (('fresh links',fresh),('careful links',C.read)):
    S=reach(ST,read); a,b=order_shows(S,read); c,d=classes(S,read)
    print(f'{name}: {len(S)} preparations; outside body read before or after: {b} of {a} comparisons of tables differ; alike before, different after the comparison: {d} of {c}')
print('fresh links: the table after is one linear function of the table before, for all preparations:',linear(reach(ST,fresh)))
# the witness: two spreads of bodies 1,2 with equal tables, body 3 sure in X
half=F(1,2); q=F(1,4)
Zs=frozenset({(((0,(0,0,a)),(1,(0,0,a)),(2,(1,0,0))),None,1,1):half for a in PM}.items())
Ls=frozenset({(((2,(1,0,0)),),(0,1,D),1,1):half for D in M.DS if D[2][2]==1}.items())
Ob=frozenset({(((2,(1,0,0)),),(0,1,((x,0,0),(0,-x,0),(0,0,1))),1,1):half for x in PM}.items())
def zz(w): return sum(o[0]*o[1]*v for o,v in M.f_single(w,'ZZZ').items())
print('equal tables (settled Z,Z / two even links / two odd links):',table(Zs)==table(Ls)==table(Ob))
print('ZZ of bodies 1,2 before; after the comparison of 2,3 in careful links:',zz(Zs),zz(Ls),';',zz(C.read(1,Zs)),zz(C.read(1,Ls)))
w=C.begin('XZX'); print('fresh links, body 2 sure in Z: average of Z2 before and after the comparison of 2,3:',*(sum(o[1]*v for o,v in M.f_single(x,'ZZZ').items()) for x in (w,fresh(1,w))))
