from fractions import Fraction as F
from itertools import product
import math
# K2.18 attained + bound; blocked-beam example 34/11
def f(a,b): N=a*a+b*b;p=(a+b)%2; return F(2*a*b+p,N),F(a*a-b*b,N),[F(2*a*b,N),F(a*a-b*b,N),F(p,N)],[F(a%2,N),F(b%2,N)]
def S(m0,m1): return sum(w*abs(f(*q)[0]+f(*q)[1]) for q,w in m0)+sum(w*abs(f(*q)[0]-f(*q)[1]) for q,w in m1)
def mean(m,blk): 
    g=lambda q:f(*q)[2]+(f(*q)[3] if blk else [])
    return [str(sum(w*x for w,x in c)) for c in zip(*[[(w,x) for x in g(q)] for q,w in m])]
A=[((1,0),F(4,9)),((1,-3),F(5,9))];B=[((0,1),F(4,9)),((3,-1),F(5,9))]
print(S(A,B),mean(A,1),mean(B,1))
A=[((1,0),F(1,11)),((2,1),F(5,11)),((1,-3),F(5,11))];B=[((0,1),F(1,11)),((1,2),F(5,11)),((3,-1),F(5,11))]
print(S(A,B),mean(A,1),mean(B,1))
pts=[(a,b) for a in range(-40,41) for b in range(-40,41) if a or b]
print("bound 5/3+-z/3 violated:",sum(abs(f(*q)[0]+f(*q)[1])>F(5,3)+f(*q)[1]/3 or abs(f(*q)[0]-f(*q)[1])>F(5,3)-f(*q)[1]/3 for q in pts))
# K2.15 single-copy counterexample
P=lambda k:sum(x*x for x in k)+k[0]*k[1]*k[2]
print("min P",min(P(k) for k in product((-1,0,1),repeat=3)),"I3",sum((-1)**(3-sum(e))*P(e) for e in product((0,1),repeat=3)))
def order(sub): # full inclusion-exclusion over switched subset of 6 sources (+i,-i)
    return sum((-1)**(len(sub)-sum(e))*P([sum(x*s for x,(i,s) in zip(e,sub) if i==j) for j in range(3)]) for e in product((0,1),repeat=len(sub)))
src=[(i,s) for i in range(3) for s in(1,-1)]
from itertools import combinations
print("nonzero orders",{n for n in range(7) for c in combinations(src,n) if order(c)})
# K2.20
H=lambda p:-sum(x*math.log2(x) for x in p if x>0)
w=math.sqrt(2)-1;q=(2-math.sqrt(2))/4
print("PR mix: S",2+2*w,"bits",H([1-w,w/2,w/2])," quantum",1+H([q,1-q])," with settings as r:",H([q,1-q]))
