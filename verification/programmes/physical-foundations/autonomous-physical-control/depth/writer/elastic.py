"""Labelled trajectories for the 128 number- and velocity-conserving drift tables.
Python standard library. A,B are the two drifting lanes; T,D,R are straight.
None is vacant. Each particle carries (q,p,physical identity).
"""
from itertools import product
from collections import Counter
A,B,T,D,R = range(5)

def bit(f,a,b=0):
    return (f >> (2*b+a)) & 1

def flow(x,law):
    t,s,g = law
    a,b=x[A],x[B]
    if a is None or b is None:
        one=a or b
        if one and bit(g,one[0]):x[A],x[B]=b,a
        return
    # t selects velocity permutation. s selects motion of identities.
    qa,qb=(b[0],a[0]) if t else (a[0],b[0])
    if bit(s,a[0],b[0]):a,b=b,a
    x[A]=(qa,*a[1:])
    x[B]=(qb,*b[1:])

def H(x,i):
    a,p,k=x[i]
    x[i]=(p,a,k)
def C(x,i,j):
    if x[i] is None or x[j] is None:return
    a,p,k=x[i]
    b,q,l=x[j]
    x[i]=(a,p^q,k)
    x[j]=(a^b,q,l)

def shape(law):
    t,s,g=law
    f=s^(15*t)
    full=any(bit(f,a,b) and (bit(f,a^1,b) or bit(f,a,b^1))
             for a,b in product(range(2),repeat=2))
    if g in (1,2):return "gap"
    if full:return "one"
    return "two" if f else "safe"

def normalize(x,law):
    flow(x,law)
    # Exchange contents by three fixed C, not the individual particles.
    if law[0]:C(x,A,B);C(x,B,A);C(x,A,B)

def pair_test(law,kind,a,t,u,v,d,r,again):
    f=law[1]^(15*law[0])
    # Choose axes and visible blank from the rule alone.
    axis,b,z=next((a0,b0,z0) for a0,b0,z0 in product(range(2),repeat=3)
                  if (lambda j:bit(f,j,b0) if a0==0 else bit(f,b0,j))(z0)
                  and (kind=="two" or
                   (lambda j:bit(f,j,b0) if a0==0 else bit(f,b0,j))(1-z0)))
    i,j=(A,B) if axis==0 else (B,A)
    x=[None,None,(a,t,T),(1,d,D),(0,r,R)]
    x[i]=(0,u,i);x[j]=(b,v,j)
    H(x,i)
    normalize(x,law)
    if again:
        C(x,D,i)
        normalize(x,law)
    elif kind=="two":
        C(x,i,R)
        if z==0:C(x,D,R)
    if b:C(x,D,j)
    H(x,T)
    C(x,T,j)
    H(x,T)
    assert x[T][2]==T and x[j][0]==t
    good=x[T]==(a,t,T)
    if again or kind=="one":
        assert good
    else:
        assert x[R][0]==(u==z)
        assert good==((u==z) or v==0)
    return good,x[R][0]

def vacancy(law,a,h,m,d,r):
    x=[(1,m,A),None,(a,h,T),(1,d,D),(0,r,R)]
    H(x,T);C(x,T,A);flow(x,law)
    C(x,T,A);C(x,T,B);H(x,T)
    detect=bit(law[2],0)
    C(x,detect,R)
    assert x[T]==(a,h,T) and x[R][0]==h
    assert x[h*detect+(1-h)*(1-detect)][2]==A

def raw(law):
    slots=[None]+list(product(range(2),repeat=2))
    outputs=set()
    for x0 in product(slots,repeat=2):
        x=[(*z,i) if z is not None else None for i,z in enumerate(x0)]
        flow(x,law)
        assert sum(y[0] for y in x if y)==sum(y[0] for y in x0 if y)
        assert all(x0[y[2]][1]==y[1] for y in x if y)
        outputs.add(tuple(y[:2] if y else None for y in x))
    assert len(outputs)==25
    return tuple(sorted(map(str,outputs)))

def main():
    if not __debug__:raise RuntimeError
    counts=Counter()
    seen=set()
    tests=Counter()
    for law in product(range(2),range(16),range(4)):
        raw(law)
        t,s,g=law
        images=[]
        for q,l,r,m in product(range(2),repeat=4):
            x=[(q,l,A),(r,m,B)]
            flow(x,law);images.append(tuple(x))
            if g in (0,3):
                y=[(q,l,A),(r,m,B)]
                normalize(y,law)
                move=bit(s,q,r)^t
                assert (y[A][:2],y[B][:2])==((q,m if move else l),(r,l if move else m))
        seen.add((tuple(images),g))
        k=shape(law)
        counts[k]+=1
        if k=='gap':
            for args in product(range(2),repeat=5):
                vacancy(law,*args)
                tests['gap']+=1
        if k in ('one','two'):
            z=Counter(pair_test(law,k,*args,False) for args in product(range(2),repeat=6))
            tests['one use']+=sum(z.values())
            if k=='two':
                assert z==Counter({(True,1):32,(True,0):16,(False,0):16})
                for args in product(range(2),repeat=6):
                    pair_test(law,k,*args,True)
                    tests['two uses']+=1
    assert len(seen)==128 and counts==dict(safe=4,gap=64,one=36,two=24)
    print('distinct laws',len(seen),'unlabelled row tests',len(seen)*25)
    print(sorted(counts.items()))
    print('apparatus cases',sorted(tests.items()))
    print('per two-class law, one use: 32 correct accepted; 16 correct and 16 wrong rejected')
if __name__=="__main__":main()
