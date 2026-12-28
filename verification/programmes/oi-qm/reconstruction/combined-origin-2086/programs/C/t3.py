"""finite worlds, the linear rule, an irreversible variant"""
from cross import *
import random
random.seed(1); q=sites(D); B=list(product((0,1),repeat=3)); P=15
def torus(L,K,Tmax):
    runs=[random.choice(B) for _ in range(K)]
    mv,st,t=build(runs,P); s0=t
    # start after the mirror exists; put supply on a ring of circumference L
    mv={((x)%L,(y)%L,d) for x,y,d in mv}; st={(x%L,y%L) for x,y in st}
    init=(frozenset(mv),frozenset(st)); n=len(mv); rec=[];ret=None
    a=(0,(-2)%L);m=(0,0);v=(0,L-1);seen=None
    while t<Tmax:
        if t>=0:
            i,ph=divmod(t,P)
            if ph==0: ready=(st=={v})
            if ph==2*D+7: ja=int(a in st); ym=int(m in st)
            if ph==2*D+7 : rec.append((ready,ja,ym))
        mv,st=step(mv,st,size=L); t+=1
        if ret is None and mv==init[0] and st==init[1]: ret=t-s0; break
    want=[(True,j,r if j else h) for j,h,r in runs]
    good=0
    for u,w in zip(rec,want):
        if u!=w: break
        good+=1
    extra=0
    for u in rec[len(runs):]:
        if not u[0]: break
        extra+=1
    return n,good,extra,ret
for L,K in((40,1),(60,2),(90,4),(150,8)):
    n,g,e,ret=torus(L,K,1500); print("ring",L,"runs prepared",K,"movers",n,"correct",g,"further cycles starting ready",e)
# recurrence in a tiny world: any start returns
for L in (4,5):
  for tr in range(3):
    mv={(random.randrange(L),random.randrange(L),random.choice('EWNS')) for _ in range(4)}; st=set(); i0=(set(mv),set(st)); t=0
    while t<300000:
        mv,st=step(mv,st,size=L);t+=1
        if mv==i0[0] and st==i0[1]: break
    print("tiny ring",L,"movers",len(i0[0]),"returns after",t if t<300000 else ">300000")
# linear cubic XOR rule, side 5: second differences vanish; the nonlinear law's do not
n=5;S=list(product(range(n),repeat=3))
def xr(pc):
    p,c=pc; return c,{v:p[v]^c[(v[0]+1)%n,v[1],v[2]]^c[(v[0]-1)%n,v[1],v[2]]^c[v[0],(v[1]+1)%n,v[2]]^c[v[0],(v[1]-1)%n,v[2]]^c[v[0],v[1],(v[2]+1)%n]^c[v[0],v[1],(v[2]-1)%n] for v in S}
def rnd(): return tuple({v:random.getrandbits(1) for v in S} for _ in 'pc')
add=lambda a,b:tuple({v:x[v]^y[v] for v in S} for x,y in zip(a,b))
bad=0
for _ in range(5):
    s,a,b=rnd(),rnd(),rnd(); X=[s,add(s,a),add(s,b),add(add(s,a),b)]
    for t in range(12):
        X=[xr(x) for x in X]; z=add(add(X[0],X[1]),add(X[2],X[3])); bad+=any(z[0].values()) or any(z[1].values())
print("XOR rule: non-zero second differences",bad,"of 60")
def m_of(j,h,r): return int(q['m'] in play([(j,h,r)],P,2*D+7)[2*D+7][1])
print("cross rule: second difference of m in (j,h):",m_of(0,0,0)^m_of(1,0,0)^m_of(0,1,0)^m_of(1,1,0))
# traces of U^T for the lattice rule: number of monomials (gliders need exactly <=2)
def mul(a,b):
    o=set()
    for x in a:
        for y in b: o^={tuple(i+j for i,j in zip(x,y))}
    return o
for d in(1,2,3):
    p={tuple((s if i==k else 0) for i in range(d)) for k in range(d) for s in(1,-1)}
    A,Bn=set(),set(p);o=[]
    for T in range(1,17 if d<3 else 10): o.append(len(Bn)); A,Bn=Bn,mul(p,Bn)^A
    print("dimension",d,"terms in tr U^T, T=1..:",o)
# irreversible variant: a clock crossing alone wipes s; count merging
def irr(c):
    E,W,N,S,s=c
    if (E^W)&(N^S): return (E,W,N,S,1)      # write 1
    if (E^W): return (E,W,N,S,s)            # horizontal single: read is lost here
    if (N^S): return (E,W,N,S,0)            # wipe
    return c
print("irreversible local map image:",len({irr(c) for c in product((0,1),repeat=5)}),"of 32")
