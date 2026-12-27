"""Exact checks independent of Lean. Python 3.10+ with standard library only."""
import json
from fractions import Fraction as F
from itertools import product, combinations, permutations

out = {}
sign = (-1, 1)
I = range(5)
Z = (0,)*5
R = F(5,11)
def check(c):
    if not c:
        raise RuntimeError("failed identity")
def grid(n, fn):
    return tuple(tuple(fn(i,j) for j in range(n)) for i in range(n))
def ray(t):
    return grid(5, lambda i,j: -t if i==j else t)
def dot(l,c):
    return sum(a*b for x,y in zip(l,c) for a,b in zip(x,y))
def outer(a,b):
    return tuple(tuple(i*j for j in b) for i in a)
def lists(n):
    return list(product(sign,repeat=n))
def maxdet(l):
    ab = lists(len(l))
    return max(dot(l,outer(a,b)) for a in ab for b in ab)
def chsh(c):
    return max(abs(c[i][k]+c[i][l]+c[j][k]-c[j][l]) for i,j in permutations(I,2)
               for k,l in permutations(I,2))
def loss(l):
    n=len(l)
    vals=list(product((-1,0,1),repeat=n))
    best=[999]*(n+1)
    # All pairs, precalculating each column for its three possible values.
    for a in vals:
        k=sum(map(abs,a))
        costs=[[sum(abs(w*a[i]-abs(w)*b) for i,w in enumerate(col)) for b in (0,1,-1)]
               for col in zip(*l)]
        if n==5:
            p,q,r,s,u=costs
            lo=min(p[b]+q[c]+r[d]+s[e]+u[f] for b,c,d,e,f in vals)
        else:
            p,q,r,s=costs
            lo=min(p[b]+q[c]+r[d]+s[e] for b,c,d,e in vals)
        best[k]=min(best[k],lo)
    return best

L=grid(5,lambda i,j:5-13*(i==j))
W=grid(5,lambda i,j:2-5*(i==j))
V=((-1,1,1,1),(0,-2,1,1),(0,0,-1,1),(1,1,1,1))
V2=grid(4,lambda i,j:6 if 3 in (i,j) else 3-11*(i==j))
V3=grid(4,lambda i,j:1-2*(i==j))
for a in lists(5):
    check(any(len({a[i]*ray(1)[i][j] for i in I})==2 for j in I))
    for b in lists(5):
        c=outer(a,b)
        check(dot(L,c)<=60 and 5*dot(W,c)<=120+sum(c[i][i] for i in I))
out["mixed_columns_and_pairs"]=[32,1024]
out["local_L_W_differing_two_scores_matching"]=[maxdet(m) for m in (L,W,V,V2,V3)]
check(out["local_L_W_differing_two_scores_matching"]==[60,25,6,36,8])
costs=[loss(m) for m in (L,V2,V3)]
out["ternary_minima_59049_6561_6561"]=costs
check(costs[0]==[0,28,56,76,80,80])
check(costs[1]==[0,20,36,48,48] and all(v>=2*k for k,v in enumerate(costs[2])))

def valid(a,b,c):
    return all(abs(a[i]-b[j])<=1-c[i][j] and abs(a[i]+b[j])<=1+c[i][j]
               for i in I for j in I)
def parts(A):
    return tuple(A[0])+tuple(A[1])+sum(A[2],())
def cells(A):
    a,b,c=A
    return [(1+i1*a[i]+j1*b[j]+i1*j1*c[i][j])*F(1,4) for i,j,i1,j1 in product(I,I,sign,sign)]
def verify(name,rows,t,p,ek=None,g=None):
    check(sum(w for w,*_ in rows)==1)
    mass=[F(0)]*100
    full=avg=bias=0
    for w,a,b,c in rows:
        check(w>0 and valid(a,b,c))
        k=sum(abs(x)==1 for x in a)
        full+=w*(k==5)
        avg+=w*k
        bias+=w*sum(map(abs,a))
        for i,j in enumerate(cells((a,b,c))):
            mass[i]+=w*j
    check(mass==cells((Z,Z,ray(t))) and full==p)
    guess=(5+bias)*F(1,10)
    if ek is not None: check(avg==ek)
    if g is not None: check(guess==g)
    out[name]=dict(full=str(full),EK=str(avg),guess=str(guess),cells=100)
def constants(w):
    return [(w*F(1,2),(s,)*5,(s,)*5,outer((s,)*5,(s,)*5)) for s in sign]
def neg(a):
    return tuple(-x for x in a)
def local(w):
    return [(w*F(1,20),a,neg(a),outer(a,neg(a))) for a in lists(5) if abs(sum(a))==1]
verify("local",constants(F(2,7))+local(F(5,7)),F(3,7),1,5,1)
for name,co,li,d,o,ch in [
        ("CHSH",F(3,11),F(5,11),-1,F(1,3),2),
        ("second",F(2,11),F(5,11),-F(1,2),F(1,2),2),
        ("NS",F(3,11),F(15,22),-1,1,4)]:
    rs=constants(co)+local(li)+[(1-co-li,Z,Z,grid(5,lambda i,j:d if i==j else o))]
    check(max(chsh(a[-1]) for a in rs)==ch)
    verify(name,rs,R,co+li,5*(co+li),(1+co+li)/2)
verify("NS_half",constants(F(1,4))+local(F(5,8))+[(F(1,8),Z,Z,ray(1))],F(1,2),F(7,8),g=F(15,16))

def residual(rows):
    if not rows: return F(1),Z,Z,ray(R)
    w=1-sum(r[0] for r in rows)
    z=[(b-sum(r[0]*v for r,v in zip(rows,col)))/w for b,col in
       zip(parts((Z,Z,ray(R))),zip(*(parts(r[1:]) for r in rows)))]
    return w,tuple(z[:5]),tuple(z[5:10]),tuple(tuple(z[10+i*5:15+i*5]) for i in I)
for n in (1,2,3):
    for a in lists(5):
        rows=[(F(3,11),x,Z,outer(x,Z)) for x in [a,neg(a)][:n-1]]
        verify("card"+str(n),rows+[residual(rows)],R,(n-1)*F(3,11))
rows=constants(F(3,11))[:1]
verify("aligned_atom",rows+[residual(rows)],R,F(3,22))
for pref in (None,*I):
    pairs=[v for v in combinations(I,2) if pref is None or pref in v]
    rows=constants(F(3,11))
    for u,v in pairs:
        for s in sign:
            a=tuple(s*((i==u)-(i==v)) for i in I)
            c=grid(5,lambda i,j:-1 if i==j else F(1,2) if not (a[i] or a[j]) else -a[i]*a[j])
            rows.append((F(4,11*len(pairs)),a,neg(a),c))
    verify("quantum_"+str(pref),rows,R,F(3,11),F(31,11),F(43,55))
    if pref is not None: check(all(abs(r[1][pref])==1 for r in rows))

def prefer(i,s):
    return (tuple(s if j==i else s*F(1,11) for j in I),
            tuple(s*x for x in ray(R)[i]),ray(R))
rows=[]
for s,u in product(sign,repeat=2):
    eq=s==u
    a=(s,u)+(s*F(1,6) if eq else 0,)*3
    b=(0,0)+(s*F(5,6),)*3 if eq else (-s,-u,0,0,0)
    c=grid(5,lambda i,j:a[i]*b[j] if i<2 else (F(5,6) if j<2 else 0)
           if eq else (0 if j<2 else ray(1)[i][j]))
    rows.append((F(6 if eq else 5,22),a,b,c))
verify("joint_signs",rows,R,0,2)
for i in (0,1):
    for s in sign:
        sel=[r for r in rows if r[1][i]==s]
        check([2*sum(w*v for (w,*_),v in zip(sel,col)) for col in
               zip(*(cells(r[1:]) for r in sel))]==cells(prefer(i,s)))
verify("one_sign",[(F(1,2),*prefer(0,s)) for s in sign],R,0,1)
a=(1,1,-1,0,0)
b=(0,0,1,0,0)
c=grid(5,lambda i,j:a[i]*b[j] if i<3 or j==2 else ray(1)[i][j])
remap=grid(5,lambda i,j:c[3+(i>=3)][4*(j>=3)])
check(valid(a,b,c) and dot(W,c)==25 and dot(W,remap)==29 and chsh(c)==4)
# Cyclic affine index changes suffice here, acting transitively on ordered distinct pairs.
rows=constants(F(1,11))
for m,h,s in product(range(1,5),I,sign):
    l=[(m*i+h)%5 for i in I]
    rows.append((F(1,44),tuple(s*a[i] for i in l),tuple(s*b[i] for i in l),
                 grid(5,lambda i,j:c[l[i]][l[j]])))
verify("triple",rows,R,F(1,11),F(35,11))
check(not valid((1,)*5,Z,ray(R)))
out["rejected_control"]="fixed + Alice, fair Bob, unmodified ray products violate positivity"
out["triples_scores"]=[25,29]
print(json.dumps(out,indent=2,sort_keys=True))
