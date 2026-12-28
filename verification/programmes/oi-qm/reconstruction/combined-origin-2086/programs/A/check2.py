from fractions import Fraction as F
import itertools, math
# averaging identity: (m-2)*1 + sum of half turns about m axes = 0 on R^m
for m in range(2,12):
    for i in range(m): assert (m-2)+sum(1 if k==i else -1 for k in range(m))==0
print("averaging identity ok; control weight m-1 fails:", (5-1)+sum(1 if k==0 else -1 for k in range(5))!=0)
lam=lambda m: F(2) if m%2==0 else F(2*(m-1),m-2)
print({m:str(lam(m)) for m in range(2,10)})
# tight examples, m odd: four diagonal sign matrices, det +1, every axis balanced
c=[(1,1,-1,-1),(1,-1,1,-1),(1,-1,-1,1)]
for m in (3,5,7,9):
    rows=c+[c[0]]*(m-3); O=[[r[j] for r in rows] for j in range(4)]
    assert all(math.prod(o)==1 for o in O) and all(sum(r)==0 for r in rows)
    E=lambda j,T:F(1,4)*(1+F(sum(a*b for a,b in zip(O[j],T)),m-2))
    lo=min(E(j,T) for j in range(4) for T in itertools.product((1,-1),repeat=m) if math.prod(T)==1)
    lo2=min(E(j,T) for j in range(4) for T in itertools.product((1,-1),repeat=m))
    print("m",m,"sum of four chances",sum(E(j,O[j]) for j in range(4)),"= lambda",lam(m),"lowest",lo,"control, mirror turns allowed:",lo2)
# contact with record: 1-e = (lam/4)(1+2 sqrt(e(1-e)))  (numerical roots)
for m in (2,5,7,9,11,4):
    l=float(lam(m))/4; a,b=0,.5
    for _ in range(60):
        e=(a+b)/2
        if 1-e>l*(1+2*math.sqrt(e*(1-e))): a=e
        else: b=e
    print("eta",m,round(a,5))
print((2-math.sqrt(2))/4,(11-4*math.sqrt(6))/25)
# attained: real pair state, a=Z, n=w=X ; agree weight 1-e, disagree e
e=(2-math.sqrt(2))/4; A,B=math.sqrt((1-e)/2),math.sqrt(e/2); v=[A,B,B,A]
print("numeric: recovery",(sum(v)/2)**2,"agree",v[0]**2+v[3]**2,"chance a",v[0]**2+v[1]**2,"target",1-e)
for V in (1,.95,.9,.85,.6,5/9): print("visibility",round(V,3),"score",round((1+3*V)/4,4))
