from fractions import Fraction as F
from math import comb
def eff(eta,N): # N odd; exact 1-2*error of majority
    p=(1-eta)/2; return 1-2*sum(comb(N,k)*p**k*(1-p)**(N-k) for k in range((N+1)//2,N+1))
for eta in(F(1,3),F(1,10)):
    N=1
    while not 8*eff(eta,N)**4>4: N+=2   # CHSH=2sqrt2 e^2>2  <=> 2 e^4>1
    print("eta",eta,"first odd N with CHSH>2:",N,"eff at N-2,N:",float(eff(eta,N-2)),float(eff(eta,N)), "2e^4-1 exact sign checked; CHSH~",2.828427*float(eff(eta,N))**2)
