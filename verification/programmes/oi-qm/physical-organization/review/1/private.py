"""Independent upper endpoint certificate via full masks, ordered faces, and all 8^7 request digits."""
from collections import Counter
from itertools import product
from functools import cache
from math import prod,log2
from fractions import Fraction

D=range(8)
def k(s): return (s+1)//3
def valid(a,b,c,z,m,n):
    return (k((a^4)+b+z)-c)%8==m and (k(a+(b^4)+z)-c)%8==n
def geometry(n):
    O=(0,0,0)
    def cone(p):
        return {tuple(v if i!=ax else (v+e)%n for i,v in enumerate(p))
                for e,ax in product((-1,1),range(3))}
    arms=cone(O)
    outer=[cone((x,0,0))-{O} for x in (1,n-1)]
    assert not outer[0]&outer[1]
    active=outer[0]|outer[1]
    private={q:cone(q)-arms-set.union(*(cone(t) for t in active-{q})) for q in active}
    assert all(private.values()) and len(private)==10
    print(n,'private per noncentral',sorted(map(len,private.values())))
def lower():
    baseline=sum(all(valid(3+x,3+y,c,sum(face),4-2*x,4-2*y) for x,y in product((0,1),repeat=2))
                 for face in product(D,repeat=4) for c in D)
    assert baseline==1366
    laws=set()
    for v,s in product(D,range(36)):
        digits=[(k(t+s)-v)%8 for t in D]
        assert 8-digits.count(0)>=5
        assert sum(k(t+s-1)==k(t+s) for t in D)>=5
        laws.add(tuple(sum(d%3==i for d in digits) for i in range(3)))
    worst=8**4
    for order in product(laws,repeat=4):
        a,b,c=1,0,0
        for i,j,l in order:
            a,b,c=a*i+b*l+c*j,b*i+c*l+a*j,c*i+a*l+b*j
        worst=min(worst,a,b,c)
    assert worst==1131
    return Fraction(worst*baseline*5**12,8**23)
@cache
def steps(d):
    # maxima only over fixed probability choices, no subsequent observations
    families=[]
    k0=d//3
    odds={sum(k(t+s+d)-k(t+s)>k0 for t in D) for s in range(36)}
    for s,t in product(range(36),D):
        assert k(t+s+d)-k(t+s) in (k0,1+k0)
    for count in range(6):
        coeffs=set()
        for endpoints in product(odds,repeat=5):
            dist=Counter()
            for mask in product(range(2),repeat=5):
                shift=sum(mask)-8*sum(mask[:count])
                dist[shift]+=prod(p if event else 8-p for event,p in zip(mask,endpoints))
            assert sum(dist.values())==8**5
            coeffs.add(tuple(sorted(dist.items())))
        families.append(coeffs)
    return families
@cache
def faces(d):
    out=Counter()
    for face in product(D,repeat=5):
        shifted=tuple((t+d//3)%8 for t in face)
        out[sum(face),sum(shifted),shifted.count(7)]+=1
    return out
@cache
def best(d,n,target,t):
    return max(sum(weight for h,weight in law if (k(t+h)-target)%8<4)
               for law in steps(d)[n])
@cache
def arm(c,port,d,e):
    # Shift target by four if the high half is required.
    res=0
    for (sm,low,n),count in faces(d).items():
        digit=((k(c+sm)-port)%8)+d
        if not 0<=digit<=7:
            continue
        centers={(c+(r+d+e)//3)%8 for r in (0,1,2)}
        res+=count*max(best(d,n,digit+4*(port<4),low+center) for center in centers)
    return res
def upper():
    req=Counter()
    for c,x,y,w1,w2,w3,w4 in product(D,repeat=7):
        if valid(x,y,c,w1+w2+w3+w4,4,2):
            req[c,x,y]+=1
            assert x<4<=y
    total=sum(req.values())
    assert total==21846
    count=0
    for (c,x,y),weight in req.items():
        for dx,dy in product((-1,7),(-7,1)):
            count+=weight*arm(c,x,dx,dy)*arm(c,y,dy,dx)
    return Fraction(count,8**27)
if __name__=='__main__':
    for n in (8,16): geometry(n)
    l,u=lower(),upper()
    print(l,u,-log2(u),-log2(l))
    assert l==Fraction(188592041015625,295147905179352825856)
    assert u==Fraction(3078417619792361905607,2417851639229258349412352)
