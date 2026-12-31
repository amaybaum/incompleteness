# slope of a stepped count: ordered modes, each e^sigma states, price D or D+-1 (fine unit). Also deep-sector check.
from math import log
from fractions import Fraction
def run(prices,E,a=100):   # prices: {price: number of states}
    O=[0]*(E+1);O[0]=1
    for x in range(1,E+1):
        O[x]=sum(w*O[x-p] for p,w in prices.items() if x>=p)
    return O
def root(pr):
    lo,hi=0.0,5.0
    for _ in range(200):
        m=(lo+hi)/2
        from math import exp
        if sum(w*exp(-m*p) for p,w in pr.items())>1: lo=m
        else: hi=m
    return lo
for name,pr in [("one price 10",{10:4}),("9/11",{9:2,11:2}),("9/10/11",{9:1,10:2,11:1})]:
    b=root(pr); O=run(pr,3000); print(name,"root slope",round(b,8),"ln4/10",round(log(4)/10,8))
    for E in (50,200,800,2900):
        sl=[(log(O[x+1])-log(O[x])) if O[x] and O[x+1] else None for x in range(E,E+10)]
        good=[s for s in sl if s is not None]
        print("  E",E,"undefined steps",sl.count(None),"min/max",(round(min(good),8),round(max(good),8)) if good else None)
# deep sector: O_tot(E)=sum_u O_B(E-u) g(u), O_B=2^E exactly
for nm,g in [("silent",lambda u:1 if u==0 else 0),("flat, no entropy",lambda u:1),("poly u^5",lambda u:(u+1)**5),("locked half",None)]:
    f=(lambda E:2**(E//2)) if g is None else (lambda E:sum(2**(E-u)*g(u) for u in range(E+1)))
    print(nm,(log(f(302))-log(f(300)))/2/log(2))
