"""Independent exact spot and adverse checks for #2053. Python standard library."""
from itertools import product
from fractions import Fraction as Q
from math import prod
from collections import Counter
assert __debug__
def dot(a,b): return sum(i*j for i,j in zip(a,b))
bits = (-1,1)
def bell():
    C = [[(-1)**((i&j).bit_count()) for i in range(8)] for j in range(8)]
    assert all(dot(r,s)==8*(i==j) for i,r in enumerate(C) for j,s in enumerate(C))
    value=sum(dot(r,r) for r in C)//2
    assert value**2>8**3
    # Integer numerators, unit gains at denominator 5. Pair signs absorbed.
    axes=[(5,0),(0,5),(3,4),(4,3)]
    vec=[(a*x,b*y) for a,b in axes for x,y in product(bits,repeat=2)]
    floor, peak=100,0
    for a,b,c,d in product(bits,repeat=4):
        for u,v in vec:
            for r,s in vec:
                x,y=a*r+b*s,c*r+d*s
                floor=min(floor,50+u*x+v*y)
                assert x*x+y*y<=100
                frob=(u*r*a)**2+(u*s*b)**2+(v*r*c)**2+(v*s*d)**2
                assert 4*frob<=50**2
                peak=max(peak,frob)
    print('8 settings',value,'quantum bound squared',8**3,'gain sample min scaled mass',floor,'max squared sum',Q(peak,50**2))
    # Min signal by row intervals for tested rational mask imbalances and adaptive policies.
    n=0
    for T,U,V in product(range(5),repeat=3):
        t,u,v=Q(T,4),Q(U,4),Q(V,4)
        for adaptive in (True,False):
            lo,hi=[],[]
            for s in bits:
                L=H=Q(0)
                for h,r in product(bits,repeat=2):
                    p=(t if h==1 else 1-t)/2
                    x=p*(1+r*u)/2
                    y=p*(1+s*(1 if adaptive else h)*r*v)/2
                    L+=max(Q(0),x+y-p)
                    H+=min(x,y)
                lo.append(L)
                hi.append(H)
            ex=2*max(0,max(lo)-min(hi))
            assert ex==max(0,max(u,v)+(1 if adaptive else abs(2*t-1))*min(u,v)-1)
            n+=1
    print('Note control',n,'exact menus including settings ±H for earlier readable H')

def trit():
    # Assemble the global linear circuit, acting in place on slots. No recursion on scalar tables.
    eye=[[int(i==j) for j in range(13)] for i in range(13)]
    G=eye.copy()
    H=eye.copy()
    def embed(m,idx,op):
        rows=list(zip(*(m[i] for i in idx)))
        cols=[[dot(a,r)%3 for a in rows] for r in op]
        for i,row in zip(idx,cols): m[i]=row
    for i in (0,3,6,9):
        embed(G,[i,i+1,i+2],[[1,-1,0],[1,1,1],[0,0,1]])
        embed(H,[i,i+1,i+2],[[-1,1,0],[-1,-1,0],[1,1,1]])
    for i in (0,6):
        embed(G,[i,i+3],[[1,0],[-1,1]])
        embed(H,[i,i+3],[[1,1],[0,1]])
    embed(G,[0,6],[[1,1],[0,1]])
    embed(H,[0,6],[[1,0],[-1,1]])
    embed(G,[0,12],[[-1,1],[1,0]])
    embed(H,[0,12],[[0,1],[1,1]])
    assert [[dot(g,h)%3 for h in H] for g in G]==eye
    print('13x13 G',G,'H',H)
    X=[1,4,7,10,3,9,0]
    Y=[2,5,8,11,6,12]
    assert set(X).isdisjoint(Y) and len(set(X+Y))==13
    w={(0,0):5,(0,1):1,(1,1):2,(2,2):1}
    # Prune only local sum constraints. Keep distinct values of every input.
    allowed=[s for s in product(w,repeat=3) if all(sum(c)%3==0 for c in zip(*s))]
    ans=Counter()
    for z in product(allowed,repeat=4):
        inputs=sum(z,())
        x,y=zip(*inputs)
        if any(dot(G[i],x)%3 for i in X[-3:-1]) or dot(H[6],y)%3:continue
        weight=prod(w[m] for m in inputs)
        for a,b in product(range(3),repeat=2):
            key=(dot(G[0],x+(a,))%3,dot(H[12],y+(b,))%3)
            ans[key]+=weight*(-2 if (a,b)==(2,1) else 1)
    print('13 wires, exact numerators',sorted(ans.items()),'denominator',6*9**12)
    assert ans[(2,1)]==-662681250 and 6*9**12==1694577218886
def scores():
    # All deterministic output assignments per four balanced trials.
    n=0
    for xy in product(list(product(bits,repeat=2)),repeat=4):
        avg=lambda f:Q(sum(f(s,t,x,y) for (s,t),(x,y) in zip(product(bits,repeat=2),xy)),4)
        a=avg(lambda s,t,x,y:s*x)
        b=avg(lambda s,t,x,y:t*y)
        e=avg(lambda s,t,x,y:(s!=x and t!=y))
        m=avg(lambda s,t,x,y:s*t*x*y)
        delta=2*avg(lambda s,t,x,y:s*t*(x==1)*(y==1))
        m1=avg(lambda s,t,x,y:s*t*x)
        m2=avg(lambda s,t,x,y:s*t*y)
        assert m==a+b-1+4*e==2*delta-m1-m2
        if delta==0 and m!=0:n+=1
    print('256 deterministic common-reader controls. Zero coincidence gap, raw parity moment nonzero',n)
    a,b=Q(4,5),Q(3,5)
    vals=[(1-((a+b)**m+abs(a-b)**m)/2)/2**m for m in (1,2,3)]
    assert vals==[Q(1,10),Q(0),Q(-47,1000)]
    print('signed hierarchy',vals)
    assert b*(a+b)-(1+b-a)==Q(1,25)
def weights():
    nums=0
    for a,b,c in product(range(9),repeat=3):
        d=8-a-b-c
        if d<0:continue
        for base,g in [(0,1),(1,0),(1,-1),(1,3)]:
            f=lambda k:base+g*Q(k,16)
            before=[f(2*z) for z in [a,b,c,d]]
            after=[f(z) for z in [a+b,a+b,c+d,c+d]]
            assert min(before+after)>=0
            assert sum(before)==sum(after)>0 and sum(before[:2])==sum(after[:2])
            nums+=1
    print('Affine rule cases',nums)
bell()
scores()
weights()
trit()
