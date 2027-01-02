# Condition P read with yes/no splits only, tested on diamond and octahedron (exclusive letters!). Exact.
# Body cone: (w, v1..vn) with w >= |v1|+..+|vn|.  Partner's extreme questions: (1 ± x ± z)/2, resp. (1 ± x ± y ± z)/2.
from fractions import Fraction as F
from itertools import product
import random
random.seed(5)
inC=lambda p:p[0]>=sum(map(abs,p[1:]))
add=lambda p,q,a=1,b=1:tuple(a*x+b*y for x,y in zip(p,q))
def rnd(n): 
    v=[F(random.randint(-9,9),10*n) for _ in range(n)]; return (F(1),*v)
def part(w):             # a largest part of the spread w along a random corner (so a real split, mostly extreme)
    n=len(w)-1; i=random.randrange(n); s=random.choice((1,-1)); c=tuple(F(1) if k==0 else F(s) if k==i+1 else F(0) for k in range(n+1))
    lo,hi=F(0),F(1)
    # largest t with w - t c in the cone: w0 - t >= sum|..|: exact by breakpoints
    r=sum(abs(w[k]) for k in range(1,n+1) if k!=i+1); a=s*w[i+1]; t=(w[0]-r+a)/2; 
    assert inC(add(w,c,1,-t)); return tuple(t*x for x in c)
def solve(n,w,a,b):      # T(u)=w, T(e1)=a, T(e2)=b. Other extreme questions follow
    if n==2: E=[a,add(w,a,1,-1),b,add(w,b,1,-1)]                          # e1,u-e1,e2,u-e2: all four
    else:
        t=add(w,add(a,b),1,F(-1,2)); E=[a,b,t,t]; E+=[add(w,e,1,-1) for e in E]   # e1+e2+e3+e4=2u; e3,e4 get the same image
        assert all(sum(x)==2*y for x,y in zip(zip(*E[:4]),w))
    return all(map(inC,E))
for n,name in ((2,"diamond, letters X,Z"),(3,"octahedron, letters X,Y,Z")):
    ok=tot=uneven=0
    while tot<3000:
        w=rnd(n)
        if w[0]<=sum(map(abs,w[1:])): continue
        a,b=part(w),part(w); tot+=1; uneven+=any(w[1:]); ok+=solve(n,w,a,b)
    print(f"{name}: two yes/no splits of one spread come from ONE couple with a like partner: {ok} of {tot} (uneven spreads: {uneven})")
# three parts along three corners of the diamond, uneven spread: a like partner's three questions would be extreme, different, and add up to 'always yes'
ext=[(1,s,t) for s in (1,-1) for t in (1,-1)]   # times 1/2
from itertools import combinations
def positive_sum_to_u(tr):       # c1 e1+c2 e2+c3 e3 = (2,0,0)·k, all c>0 ?
    (a,b,c)=tr; det=lambda p,q,r:p[0]*(q[1]*r[2]-q[2]*r[1])-p[1]*(q[0]*r[2]-q[2]*r[0])+p[2]*(q[0]*r[1]-q[1]*r[0])
    u=(2,0,0); d=det(a,b,c); return d!=0 and all(F(x,d)>0 for x in (det(u,b,c),det(a,u,c),det(a,b,u)))
print("diamond: triples of extreme questions with all weights > 0 adding up to 'always yes':",sum(map(positive_sum_to_u,combinations(ext,3))),"of 4  -> no single like partner holds a three-part record")
c=lambda d:{0:F(1),60:F(1,2),120:F(-1,2)}[d]
print("couple sorting a fair body along 0 (question a) or 60 (question b): E(0,a)-E(120,a)+E(0,b)+E(120,b) =",c(0)-c(120)+c(60)+c(60),"; own contents at most",max(p*a-q*a+p*b+q*b for p,q,a,b in product((1,-1),repeat=4)))
