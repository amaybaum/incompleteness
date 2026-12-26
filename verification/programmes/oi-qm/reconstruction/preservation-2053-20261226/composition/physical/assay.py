"""Exact finite checks of #868. Python 3, no dependencies, no random draws."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from functools import cache

O=(0,0,0)
X,Y,W=(1,0,0),(0,1,0),(0,0,1)
def add(*ls): return tuple(map(sum,zip(*ls)))
def mul(h,v=X): return tuple(h*s for s in v)
D=tuple(mul(k,v) for v in [X,Y,W] for k in [-1,1])
def around(v): return [add(v,d) for d in D]
def tax(v): return sum(map(abs,v))
def colour(v,t): return (sum(v)+t)%2
def L(s): return s
def N1(s): return (s+1)//3

@cache
def past(v,t,cut=0):
    if t <= cut:
        return frozenset({(v,t)})
    ps=[past(w,t-1,cut) for w in around(v)]+[past(v,t-2,cut)]
    assert all(colour(v,t)==colour(u,r) for p in ps for u,r in p)
    return frozenset.union(*ps)

def state(values,q,law=N1):
    @cache
    def x(v,t):
        if t <= 0: return values[(v,t)]
        return (law(sum(x(w,t-1) for w in around(v))) - x(v,t-2)) % q
    return x

def source(q,fav):
    if fav==None: return [F(1,q)]*q
    return [F(2,3) if j==fav else F(1,3*(q-1)) for j in range(q)]

def weight(c,q,fav):
    p=source(q,fav)
    a=F(1)
    for j,k in Counter(c.values()).items(): a*=p[j]**k
    return a

# Auxiliary threshold. On the agreed patterns, m and 1-m occupy M and Dm.
A=(1,8,0)
B,C,U,V,M,Dm=add(A,Y),add(A,W),add(A,X),add(A,X,mul(-1,Y)),add(A,mul(2)),add(A,mul(4))
# Centre, front, contact and supplementary observations.
pos=[(O,1),(O,3),(O,5),(A,2)]
for sign in [-1,1]:
    pos += [(mul(sign*k),t) for k,t in [(1,2),(2,3),(3,4),(1,4)]]
cone=frozenset.union(*(past(*p) for p in pos)) | {(Dm,0)}
assert all(colour(*p)==1 for p in cone)
assert len(past(X,2)|past(mul(-1),2))==43
def shared_region(cut):
    plus=past(mul(2),3,cut)|past(X,2,cut)|past(mul(3),4,cut)
    minus=past(mul(-2),3,cut)|past(mul(-1),2,cut)|past(mul(-3),4,cut)
    assert not (minus & past(A,2,cut))
    return plus&minus
assert shared_region(0)=={(O,-1)}|{(v,0) for v in D}
assert shared_region(1)=={(O,1)}

def start(q,z,b,c,m):
    a=dict.fromkeys(cone,0)
    for s in [-5,-3,3,5]: a[(mul(s),0)]=q-1
    for v,t in cone:
        if t==-1:
            # Compensate the fixed current seeds, fixing t=1 to the wanted value.
            want=z if v==O else int(v in (mul(2),mul(-2)))
            a[(v,t)]=(N1(sum(a.get((w,0),0) for w in around(v)))-want)%q
    a[(B,-1)],a[(C,-1)]=(-b)%q,(-c)%q
    a[(M,0)],a[(Dm,0)],a[(V,0)]=m,1-m,1
    assert set(a)==cone
    return a

def trace(q,z,b,c,m):
    a=start(q,z,b,c,m)
    x=state(a,q)
    line=tuple(x(v,t) for v,t in pos)
    want=(z,0,z if q==2 else 1,int(b+c+m>=2))+(z,(z-1)%q,(-z)%q,z if q==2 else 1+z)*2
    assert line==want,(q,z,b,c,m,line,want)
    assert x(U,1)==m and x(B,1)==b and x(C,1)==c
    return a,line

def failure(q):
    # Mismatch independent of the supplementary mode. Both mirror patterns count.
    failure_set=past(X,2)|past(mul(-1),2)
    for k in [-2,2]:
        a=dict.fromkeys(failure_set,0)
        a[(O,-1)]=a[(mul(k),-1)]=q-1
        x=state(a,q)
        assert x(mul(k//2),2)==1 and x(mul(-k//2),2)==0
    return a

def contact(q):
    # Two scalar receiver records at tick 2 affect the same later site.
    # Check 1 and a missing input from each side with the same centre and field.
    for z in [0,1]:
        a=start(q,z,0,0,0)
        for side in [-1,1]:
            d=a.copy()
            d[(mul(2*side),-1)]=(d[(mul(2*side),-1)]+1)%q
            x=state(d,q)
            assert x(mul(-side),2)==z and x(mul(side),2)==0
            assert x(O,3)==(-z)%q
    return True

def front(q):
    data={}
    for args in product(range(2),repeat=4):
        a,line=trace(q,*args)
        data[args]=a
        print('trace',q,*args,line)
    assert len({tuple(sorted(a.items())) for a in data.values()})==16
    assert contact(q)
    bad=failure(q)
    laws=((None,), (0,), (0,1))
    for favs in laws:
        def prob(a): return sum(weight(a,q,f) for f in favs)/len(favs)
        w={k:prob(a) for k,a in data.items()}
        for z,b,c in product(range(2),repeat=3):
            assert w[z,b,c,0]==w[z,b,c,1]
        g=sum(w.values())
        miss=2*prob(bad)
        assert g+miss<=1 and min(g,miss)>0
        print('summary',q,favs,float(g),'Z=1 given G',float(sum(v for k,v in w.items() if k[0])/g),'mismatch bound',float(miss))
        print('q, source, G exact, G decimal, P(Z=1|G), mismatch lower bound, fair fallback',
              q,favs,g,float(g),sum(v for k,v in w.items() if k[0])/g,
              miss,(1+g)/2)
        if favs==(0,1):
            a,b=(sum(weight(d,q,f) for d in data.values()) for f in [0,1])
            assert a+b==2*g
            print('P(G|H=0), P(G|H=1)',a,b)
    print('constant pattern counts incl. mode pair, z=b=c=m=0',Counter(data[0,0,0,0].values()))

def volume(r): return (4*r**3 + 6*r*r + 8*r + 3)//3

if __name__=='__main__':
    print('ordered observations',pos)
    print('cone size by slice',Counter(t for v,t in cone))
    print('shared at cut 0',sorted(shared_region(0)),'at cut 1',sorted(shared_region(1)))
    print('max initial radius',max(tax(v) for v,t in cone))
    for q in (2,3):
        front(q)
    for scale in (1,2,4):
        T,R=5*scale,13*scale
        print('ticks, radius, sites, input cap (both slices)',T,R,volume(R),2*volume(T+R))
