"""Exact finite controls. No dependency outside the Python standard library."""
from fractions import Fraction as F
from itertools import product,permutations
from collections import Counter

signs = (1,-1)
points = tuple(product(signs,repeat=2))
def check_channel(columns):
    rows = tuple(zip(*columns))
    good=all(a+d==b+c for a,b,c,d in rows)
    if not good: return False
    C=[]; X0=[]; X1=[]; Y0=[]; Y1=[]
    for a,b,c,d in rows:
        C.append(min(a,b,c,d))
        X1.append(max(0,c-a)); X0.append(max(0,a-c))
        Y1.append(max(0,b-a)); Y0.append(max(0,a-b))
        assert [C[-1]+X[-1]+Y[-1] for X in (X0,X1) for Y in (Y0,Y1)]==[a,b,c,d]
    assert sum(X0)==sum(X1) and sum(Y0)==sum(Y1)
    assert sum(C)+sum(X0)+sum(Y0)==sum(columns[0])
    return True
def count(k,n):
    vals=[v for v in product(range(n+1),repeat=k) if sum(v)==n]
    a=sum(check_channel(c) for c in product(vals,repeat=4))
    print('channels, outputs/denominator/total/pass',k,n,len(vals)**4,a)
    return a
assert count(4,1)==28
count(3,3)

def parity(perm):
    return (-1)**sum(v<w for i,w in enumerate(perm) for v in perm[i+1:])
def det(M):
    return sum(parity(p)*M[0][p[0]]*M[1][p[1]]*M[2][p[2]]*M[3][p[3]] for p in permutations(range(4)))
def check_ensemble(n):
    tables=[v for v in product(range(n+1),repeat=4) if sum(v)==n]
    def z(t):
        a,b,c,d=t
        return (n,a+b-c-d,a+c-b-d,a-b-c+d)
    groups={}
    for t,u in product(map(z,tables),repeat=2):
        groups.setdefault((t[1]+u[1],t[2]+u[2]),[]).append((t,u))
    count=high=tight=boundary=0
    for g in groups.values():
        for (aa,dd),(bb,cc) in product(g,repeat=2):
            count+=1
            P=(aa,bb,cc,dd)
            M=tuple(tuple(sum(f*w[j] for f,w in zip(l,P)) for j in range(4)) for l in zip(*[(1,u,v,u*v) for u,v in points]))
            assert M[3][1:3]==(0,0)
            a,b=M[1][1],M[2][2]
            if a+b==4*n and not det(M): boundary+=1
            if a+b<=4*n:continue
            high+=1
            assert det(M)>=(a+b-4*n)**2*(4*n)**2>0
            tight+=det(M)==(a+b-4*n)**2*(4*n)**2
    print('four labelled laws denominator/matched/above/tight/singular boundary',n,count,high,tight,boundary)
    assert high and tight and boundary
check_ensemble(3)

def mul(xs):
    v=1
    for t in xs: v*=t
    return v
contexts=tuple(tuple(i*3+j for j in range(3)) for i in range(3))+tuple(tuple(j*3+i for j in range(3)) for i in range(3))
wanted=(1,1,1,1,1,-1)
errors=Counter()
for bits in product(signs,repeat=9):
    h=tuple(mul(bits[j] for j in c) for c in contexts)
    assert mul(h)==1
    err=sum(a!=b for a,b in zip(h,wanted))
    errors[err]+=1
    # For each fixed reference, minimise over all local triples.
    cost=sum(min(int(mul(t)!=goal)+sum(x!=bits[j] for j,x in zip(c,t)) for t in product(signs,repeat=3)) for c,goal in zip(contexts,wanted))
    assert cost==err and cost>=1
assert min(errors)==1
print('square assignments by error count, also joint penalty minima',dict(errors))
for c,goal in zip(contexts,wanted):
    ts=[t for t in product(signs,repeat=3) if mul(t)==goal]
    assert len(ts)==4
    assert all(Counter(t[i] for t in ts)=={1:2,-1:2} for i in range(3))
    for i,j in [(0,1),(0,2),(1,2)]:
        assert len({(t[i],t[j]) for t in ts})==4
print('six uniform parity triples with all single and pair overlaps consistent')
def hprob(W,m):
    return sum(mul(W[p] for p in row) for row in product(points,repeat=m) if len({x*y for x,y in row})==1 and mul(x for x,y in row)==-1)
for name,h in [('signed',0),('product',F(12,25))]:
    W={(x,y):(1+F(4,5)*x+F(3,5)*y+h*x*y)/4 for x,y in points}
    vals=[hprob(W,m) for m in (1,2,3)]
    print(name, ' / '.join(map(str,W.values())), 'events', ' / '.join(map(str,vals)))
    if not h: assert vals==[F(1,10),0,F(-47,1000)]
    else: assert all(t>=0 for t in vals)
print('PASS')
