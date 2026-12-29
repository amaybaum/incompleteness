from math import comb
from fractions import Fraction as F
def tail(n,k,a,b):               # P(Bin(n,a/b)>=k) as exact fraction
    return F(sum(comb(n,j)*a**j*(b-a)**(n-j) for j in range(k,n+1)), b**n)
t=tail(2500,2250,17,20); print("exact sum, 0.85:",float(t), t<F(104749,10**18), t>F(104747,10**18))
print("smallest k with error <= 3.73e-6 / 1e-6:",[next(k for k in range(2125,2501) if tail(2500,k,17,20)<=e) for e in (F(373,10**8),F(1,10**6))])
# control: a shared leak (prob 1/100 all trials win, else rate p with the same average .85)
p=(F(85,100)-F(1,100))/F(99,100); leak=F(1,100)+F(99,100)*tail(2500,2250,p.numerator,p.denominator); print("same average, shared leak 1%:",float(leak))
# power if the true chance per trial is .95, and at .93,.92
for a in (95,93,92,91): print("miss at",a,float(1-tail(2500,2250,a,100)))
# control small case against enumeration
from itertools import product
s=sum(F(17,20)**sum(w)*F(3,20)**(8-sum(w)) for w in product((0,1),repeat=8) if sum(w)>=6); print("control",s==tail(8,6,17,20))
