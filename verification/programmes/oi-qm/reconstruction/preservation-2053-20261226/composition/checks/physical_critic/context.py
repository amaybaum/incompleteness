"""Independent exact checks of the two-sign algebra and the square."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from itertools import product,permutations
from math import comb, prod

def compositions(n,d):
    if d==1:yield (n,)
    else:
        for h in range(n+1):
            for w in compositions(n-h,d-1):yield (h,)+w

def lottery(n):
    # Couple the two even entries and two odd entries by filling p00->p01 first.
    # Each edge identifies which single input coordinate is fixed.
    parts=defaultdict(list)
    rows=list(compositions(n,3))
    for a,b in product(rows,repeat=2):
        parts[tuple(x+y for x,y in zip(a,b))].append((a,b))
    total=deterministic=0
    for pool in parts.values():
        for (p00,p11),(p01,p10) in product(pool,repeat=2):
            total+=1
            table=p00,p01,p10,p11
            t0=[min(a,b) for a,b in zip(p00,p01)]
            minus=lambda a,b:[p-q for p,q in zip(a,b)]
            u0,u1=minus(p00,t0),minus(p01,t0)
            t1=minus(p10,u0)
            assert min(t0+t1+u0+u1)>=0
            assert sum(t0)==sum(t1) and sum(u0)==sum(u1) and sum(t0)+sum(u0)==n
            for r,(x,y) in zip(table,product((t0,t1),(u0,u1))):
                assert all(a+b==c for a,b,c in zip(x,y,r))
            if all(n in row for row in table):
                deterministic+=1
                assert (p00==p01 and p10==p11) or (p00==p10 and p01==p11)
    assert deterministic==15
    print('three transcript symbols, denominator, preserving, deterministic',n,total,deterministic)

for n in (1,2,3,4,5):lottery(n)
def determinant(A):
    if len(A)==1:return A[0][0]
    return sum((-1)**i*x*determinant([row[:i]+row[i+1:] for row in A[1:]])
               for i,x in enumerate(A[0]))
signs=list(product([1,-1],repeat=2))
def span(n):
    # Exhaust marginals by grouping even and odd label pairs. No imposed symmetry.
    rows=list(compositions(n,4))
    names={row:(sum(x*k for (x,y),k in zip(signs,row)),sum(y*k for (x,y),k in zip(signs,row)),
                sum(x*y*k for (x,y),k in zip(signs,row))) for row in rows}
    parts=defaultdict(list)
    for a,b in product(rows,repeat=2):
        parts[tuple(x+y for x,y in zip(names[a][:2],names[b][:2]))].append((a,b))
    total=strict=tight=positive=0
    for p in parts.values():
        for (r0,r3),(r1,r2) in product(p,repeat=2):
            P=r0,r1,r2,r3
            total+=1
            # a+b from literal single reading successes. Denominator 4n for each success.
            wins=sum(k*((x==u)+(y==v)) for row,(u,v) in zip(P,signs)
                     for k,(x,y) in zip(row,signs))
            # a+b-1= (wins - 6n) / 2n
            h=wins-6*n
            if h<=0:continue
            strict+=1
            positive+=all(min(row)>0 for row in P)
            D=determinant(P)
            assert 4*D>=n*n*h*h>0
            tight+=4*D==n*n*h*h
    print('four conditional rows, denominator, balanced, strict, strict fully positive, bound tight',
          n,total,strict,positive,tight)
for n in (1,2,3,4,5):span(n)

def rank(A):
    B=[list(row) for row in A]
    r=0
    for k in range(len(B[0])):
        p=next((i for i in range(r,len(B)) if B[i][k]),None)
        if p is None: continue
        B[r],B[p]=B[p],B[r]
        for i in range(r+1,len(B)):
            if B[i][k]:
                B[i]=[a*B[r][k]-b*B[i][k] for a,b in zip(B[i],B[r])]
        r+=1
    return r
P=[[prod(7 if a==b else 1 for a,b in zip(l,w)) for w in signs] for l in signs]
assert determinant(P)*256==81*64**4
assert rank(P)==4 and min(map(min,P))==1
contrast=[1,-1,-1,1]
def constraints(rows):
    return [[f*g for f in a for g in b] for row in rows
            for a,b in [(row,contrast),(contrast,row)]]
assert rank(constraints(P))==7
fair=[[1,1,1,1]]
assert rank(constraints(fair))==2
mask=[int(x*y*u==1) for x,y in signs for u,v in signs]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
assert all(dot(mask,w)==0 for w in constraints(fair))
assert any(dot(mask,w)!=0 for w in constraints(P))
boundary=[[int(x==u) for x,y in signs] for u,v in signs]
assert rank(boundary)==2
print('a=b=3/4 fully positive rows, determinant',F(determinant(P),64**4),
      'permitted two-input dimensions',16-rank(constraints(P)),16-rank(constraints(fair)),
      'boundary rank',rank(boundary))
# Preparation noncontextual auxiliary guesses. Equal weights on even and odd labels at any lambda.
assert max(sum((x==u)+(y==v) for u,v in [e,o])
           for x,y in signs for e,o in product(signs[::3],signs[1:3]))==3
# The signed moment control obtained without any word enumeration.
def odd_sum(rows,m):
    return sum(((a+b)**m-(a-b)**m)/2 for a,b in rows)
signed=[(F(6,10),F(-1,10)),(F(3,10),F(2,10))]
ordinary=[(F(72,100),F(2,100)),(F(18,100),F(8,100))]
assert [odd_sum(signed,m) for m in (1,2,3)]==[F(1,10),0,F(-47,1000)]
print('1 to 3 signed vs ordinary',[(str(odd_sum(signed,m)),str(odd_sum(ordinary,m))) for m in (1,2,3)])
# Square, binary coding of signs. For any discrepancy vector choose B then A=B xor error.
indices=range(9)
contexts=[tuple(range(i,i+3)) for i in (0,3,6)]+[tuple(range(i,9,3)) for i in (0,1,2)]
def syndrome(B):return tuple(sum(B[i] for i in C)%2 for C in contexts)
states=list(product([0,1],repeat=9))
count=Counter(map(syndrome,states))
assert len(count)==32 and all(sum(v)%2==0 and n==16 for v,n in count.items())
req=(0,0,0,0,0,1)
assert req not in count
# Every f,e pattern of odd total weight specifies a feasible syndrome, with 16 preimages.
spectrum={t:16*comb(24,t) for t in range(1,25,2)}
assert sum(spectrum.values())==8**6*2**9
print('six signs realised, multiplicity',len(count),set(count.values()))
print('Bell-local deterministic assignments by total mistakes',spectrum)
# Independent minimisation over reference and triple at fixed context.
costs=Counter()
for b0 in states:
    j=0
    for C,parity in zip(contexts,req):
        j+=min((sum(A)%2!=parity)+sum(a!=b0[i] for a,i in zip(A,C))
               for A in product([0,1],repeat=3))
    costs[j]+=1
assert min(costs)==1
print('minimum given reference',costs)
# A fixed hidden state with per-context random triples. Binary pair profiles are uniform.
for parity in [0,1]:
    eligible=[x for x in product([0,1],repeat=3) if sum(x)%2==parity]
    for i,j in permutations(range(3),2):
        assert len({(x[i],x[j]) for x in eligible})==4
# Negative control. A local failure flag suppresses all wrong contexts.
for j,C in enumerate(contexts):
    selected=[w for w in states if syndrome(w)[j]==req[j]]
    assert len(selected)==256
    assert all(sum(w[i] for w in selected)==128 for i in indices)
    assert len({tuple(w[i] for i in C) for w in selected})==4
print('postselection cheat: 1/2 success per context, fair readings, apparent 0 total mistakes.')
