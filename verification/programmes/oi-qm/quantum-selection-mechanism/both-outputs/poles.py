"""Exact controls for the two-segment and four-triangle experiments."""
from fractions import Fraction as F
from itertools import product
signs=(-1,1)
cells=tuple(product(signs,repeat=2))

def avg(rows):
    n=len(rows)
    return tuple(sum(col)/F(n) for col in zip(*rows))

def tv(a,b):
    return sum(abs(x-y) for x,y in zip(a,b))/2

def table(a,b,corr):
    p=tuple((1+r*a+t*b+r*t*corr)/4 for r,t in cells)
    assert min(p)>=0 and sum(p)==1
    return p

def mix(u,v,p,q):
    return tuple(u*i+v*j for i,j in zip(p,q))

def circular(t):
    return (1-t*t)/(1+t*t), 2*t/(1+t*t)

def segment(ps):
    return tv(avg([ps[0],ps[3]]),avg([ps[1],ps[2]]))

trials=0
for i,j in product(range(17),range(9)):
    x=F(i,16)
    y=1-x
    w=F(j,8)
    ps=[]
    for r,t in cells:
        ideal=table(r*x,t*y,F(0))
        alt=table(r*x,t*y,r*t*x*y)
        # Single randomly chosen projection, report a pair of related signs.
        direct=tuple((1+R*(r*x+R*T*t*y))/4 for R,T in cells)
        assert direct==ideal
        assert alt==tuple((1+R*r*x)*(1+T*t*y)/4 for R,T in cells)
        joint=mix(w,1-w,alt,ideal)
        assert joint[cells.index((-r,-t))]==w*x*y/4
        assert tv(ideal,joint)==w*x*y/2
        ps.append(joint)
    assert segment(ps)==w*x*y
    trials+=1
print('Two balanced poles per setting, exact mixtures',trials)

# Check the axes and cross-product signs in ordinary coordinates (a=x, k=z).
trials=0
for i in range(1,21):
    c,s=circular(F(i,21))
    for r,t in cells:
        hx=r*c*c+t*s*s
        hy=(t-r)*s*c
        assert hx*hx+hy*hy==1
        assert c*c*hx-c*s*hy==r*c*c
        assert s*s*hx+c*s*hy==t*s*s
        trials+=1
print('Pole checks with rational unit axes',trials)

def joint(g,v,h,k):
    return [(1+r*g*h+t*v*k)/4 for r,t in cells]

# Finite threshold: the most negative cell is replaced by zero.
# Removing equal parts of the repair from the other three outcomes
# maximizes the possible diagonal advantage for the given TV.
trials=0
for i,j,k in product(range(1,14),range(11),range(11)):
    u,v=circular(F(i,14))
    G,V=F(j,10),F(k,10)
    q=max(F(0), u*G+v*V-1)
    contours=[]
    for index,(r,t) in enumerate(cells):
        p=joint(G,V,r,F(0))
        z=joint(G,V,F(0),t)
        raw=joint(G,V,-r*u,-t*v)
        new=[e+(q/4 if n==index else -q/12) for n,e in enumerate(raw)]
        assert min(new)>=0 and sum(new)==1
        contours.append(tuple((u*a+v*b+d)/(1+u+v) for a,b,d in zip(p,z,new)))
    assert max(tv(a,b) for a,b in product(contours,repeat=2))==q/(3*(1+u+v))
    trials+=1
print('Tight four-triangle tests',trials)
u,v=F(3,5),F(4,5)
assert (u/2+v-1)/(3*(1+u+v))==F(1,72)

# Efficient unsharp measurement, then a transverse test. Recovering the
# old longitudinal pole always succeeds when the input is that pole.
trials=0
for i,j in product(range(1,16),range(17)):
    G,V=circular(F(i,16))
    x,y=circular(F(j,16))
    for x,y in ((x,y),(-x,-y)):
        cells2=[]
        for r in signs:
            m=1+r*G*x
            xx,yy=(x+r*G)/m,V*y/m
            assert xx*xx+yy*yy==1
            if abs(x)==1:
                assert xx==x
            cells2.extend(m*(1+t*yy)/4 for t in signs)
        assert cells2==joint(G,V,x,y)
        trials+=1
print('Normalized residual and joint read',trials)
