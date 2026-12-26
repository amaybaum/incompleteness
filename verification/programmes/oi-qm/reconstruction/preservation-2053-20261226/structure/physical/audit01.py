"""P1. Exact, finite tests of the one archived control. No random draws."""
from itertools import product
from collections import Counter
from fractions import Fraction as Q

O=(0,0,0)
I,J,K=((1,0,0),(0,1,0),(0,0,1))
axes=(I,J,K)
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def neg(a): return tuple(-x for x in a)
dirs=axes+tuple(map(neg,axes))
def N(a): return tuple(add(a,d) for d in dirs)
def F(n): return int(2<=n<=4)
def tick(previous,current,points):
    return {p:previous[p]^F(sum(current[q] for q in N(p))) for p in points}
def flip(lst, *keys):
    return {k:(v^(k in keys)) for k,v in lst.items()}

# All inputs for O[2],O[3] and the early pattern on the cut 0,1.
outer=tuple(add(d,d) for d in dirs)
t1=set(dirs).union(*(N(p) for p in dirs))
t0=t1.union(*(N(p) for p in t1))
apparatus=set(product(range(-1,3),repeat=3))-{O}
apparatus.add((3,0,0))
assert len(apparatus)==64
def fixed(x,y):
    z={n:1 for n in dirs}
    z.update({I:y,K:0,O:x})
    z.update({p:int(p==outer[0]) for p in N(I) if p!=O})
    one={p:int(p==outer[0] or (sum(p)==-2)) for p in t1-{O,*outer[3:]}}
    return z,one
def run(prev,zero):
    one=tick(prev,zero,t1)
    two=tick(zero,one,{O,*dirs})
    three=tick(one,two,[O])
    return (two[O],three[O]), one, two

def projection(z,h,c):
    return frozenset((p,t,v) for t,D in enumerate((z,h)) for p,v in D.items() if (sum(p)+t)%2==c)

# The only adjustments to the Y cone following an isolated I[0] flip are
# on O and the other five neighbours of I at 1. The latter depend on 13
# independent free bits at 0. Group all such assignments by their effects.
z,h=fixed(0,0)
D=tuple(q for q in N(I) if q!=O)
arg=tuple(set(N(q))-{I} for q in D)
free=sorted(set().union(*arg)-set(z))
assert len(free)==13
effect=Counter()
for val in product(range(2), repeat=13):
    a=z|dict(zip(free,val))
    effect[tuple(q for q,S in zip(D,arg) if sum(a[k] for k in S) in (1,4))]+=1
assert sum(effect.values())==2**13
print('Y path, free causes count, possible 5-site masks, count of empty mask:',len(free),len(effect),effect[()])

LX,RY={},{}
for x,y in product(range(2),repeat=2):
    z,h=fixed(x,y)
    assert len(z)==12 and len(h)==21 and (set(z)|set(h))-{O}<=apparatus
    assert (z[I],h[I])==(y,0)
    L,M=projection(z,h,0),projection(z,h,1)
    assert (len(L),len(M))==(12,21)
    assert L==LX.setdefault(x,L) and M==RY.setdefault(y,M)
    results=Counter()
    for bits in product(range(2),repeat=4):
        # The 16 still-relevant inputs on 1 are fair and independent.
        one=h|dict(zip((O,*outer[3:]),bits))
        assert set(one)==t1
        # Example actual completion of all needed initial bits.
        zero={p:1 for p in t0}|z|{add(I,outer[2]):0}
        prev=tick(one,zero,t1)
        assert prev[I]==x
        out,check,two=run(prev,zero)
        assert (out,check)==((x,y),one)
        assert run(flip(prev,I),zero)[0]==(x,y)
        assert run(flip(prev,I,J),zero)[0]==(1-x,y)
        # On this completion flipping I[0] only changes O[1] in the relevant
        # 1 slice. It changes Y through O[1], with I[2] left unchanged.
        out2,c1,c2=run(prev,flip(zero,I))
        assert c1==flip(one,O) and c2==two and out2==(x,1-y)
        out3,w1,w2=run(flip(prev,O),flip(zero,I))
        assert w1==one and w2==flip(two,I) and out3==(x,1-y)
        # Full counts, averaging rather than fixing the 13 free causes.
        for mask,count in effect.items():
            changed=flip(one,O,*mask)
            later=tick(flip(z,I),changed,{O,*dirs})
            assert later[O]==x
            alt=tick(changed,later,[O])[O]
            results[(int(alt!=y),int(later==two))]+=count
    total=sum(results.values())
    assert total==2**17
    print('Word',x,y,'all 16 completions passed. I[0] flip frequencies (Y changes, all O and neighbour outputs at 2 unchanged):',sorted(results.items()),'out of',total)
    print('Sensitivity of Y',Q(sum(c for (s,_),c in results.items() if s),total))

assert LX[0]!=LX[1] and RY[0]!=RY[1]
a,b=Q(1,2**12),Q(1,2**21)
for p in (0,1):
    table={(x,y):Q(1,2**(len(LX[x])+len(RY[y]))) for x,y in product(range(2),repeat=2)}
    assert all(table[x,y]==a*b for x,y in table)
    selected=sum(table[x,x^p] for x in range(2))
    crossed=sum(table[x,1^x^p] for x in range(2))
    assert selected==crossed==Q(1,2**32)
    print('Parity',p,'selected',selected,'crossed',crossed,'per-success left and right event ratios',2*a/selected,2*b/selected)
    print('Projection-only masses L, R, neither:',2*a*(1-2*b),2*b*(1-2*a),(1-2*a)*(1-2*b))
    assert selected+crossed+2*a*(1-2*b)+2*b*(1-2*a)+(1-2*a)*(1-2*b)==1
print('OK')
