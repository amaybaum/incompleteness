"""Divisibility at the middle time, for the same circuit; further rows; the hand world; three ways. Exact numbers."""
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()): import nine
from nine import *
from fractions import Fraction as F
from itertools import product
# start x (0 deg), middle y = way (60 deg), end z (0 deg). G(y<-x): same answer 3/4. Gamma(z<-x): old answer with chance p (both starts alike, by symmetry).
# A stochastic L with Gamma = L G exists exactly if the second eigenvalue l = (2p-1)/(1/2) lies in [-1,1], that is 1/4<=p<=3/4.
# REAL division: L is what one finds by asking the way, noting it and going on; for a later question along 0 that means p = 5/8; "for every continuation": also after any phase.
def verdict(f):
    """f(cos,sin) = p when way 'no' is turned by a phase right before the end"""
    ps=[f(F(a),F(b)) for a,b in((1,0),(-1,0),(0,1),(0,-1),(F(3,5),F(4,5)))]; p=ps[0]
    return p,2*(2*p-1),"yes" if F(1,4)<=p<=F(3,4) else "no","yes" if all(F(1,4)<=q<=F(3,4) for q in ps) else "no","yes" if all(q==F(5,8) for q in ps) else "no"
Z=lambda a,b:phase(0,a,b)
def part2(j): return part(1,j,c,s)
def erased(a,b):                                 # M asked at right angles; the answer tells whether A is turned by 180; ALL runs counted
    u=run([C,K,C]); return sum(norm(ask(Z(a,b)(Z(F((-1)**v),F(0))(lookX(u,2,v))))) for v in(0,1))
def coin(a,b):                                   # no record: a fair coin turns A by 0 or 180
    return (p([Z(a,b)])+p([Z(F(-1),F(0)),Z(a,b)]))/2
cases=[("1 nothing in between",lambda a,b:p([Z(a,b)])),("2 device holds the way, kept apart",lambda a,b:p([C,Z(a,b)])),("3/6 device run back",lambda a,b:p([C,Z(a,b),C])),
("4 copied on M, M kept for good",lambda a,b:p([C,K,C,Z(a,b)])),("   copy handed back, device run back",lambda a,b:p([C,K,K,C,Z(a,b)])),("7 partial record kept, overlap 3/5",lambda a,b:p([C,P,C,Z(a,b)])),
("8 two partial records",lambda a,b:p([C,N1,N2,C,Z(a,b)])),("   three partial records",lambda a,b:p([C,P,N1,N2,C,Z(a,b)])),("   all three collected",lambda a,b:p([C,P,N1,N2,iN2,iN1,iP,C,Z(a,b)])),
("   M asked at right angles, answer used",erased),("   no record, a coin turns the phase",coin),("   no record, turned by 180 for sure",lambda a,b:p([Z(F(-1),F(0)),Z(a,b)]))]
print("case".ljust(42),"p      l      formal  formal, every phase  real, every phase")
for n,f in cases:
    v=verdict(f); print(n.ljust(42),str(v[0]).ljust(6),str(v[1]).ljust(6),v[2].ljust(7),v[3].ljust(20),v[4])
print("formal for every phase exactly if v<=1/3; real exactly if v=0. Boundary: p(v,phase 0) at v=1/3:",F(5,8)+F(3,8)*F(1,3))
for n,x in(("locks run back",F(1)),("locks copied",F(5,8)),("ages always",F(5,8)),("lossy marks run back",F(1,2))): print("  ",n.ljust(25),x,"l =",2*(2*x-1),"formal","yes" if F(1,4)<=x<=F(3,4) else "no")
# the hand world: A keeps its old arrow and the number of B's hand; whoever copies B turns B's hand by his own hand; running back turns the old arrow by the difference.
mu=[(c,s),(c,-s)]                                # a partial copier's hand: +-53.1 degrees, evenly; a full copier's: 0 or 180
def hand(kicks):
    t=F(0); n=0
    for ks in product(*kicks):
        z=(F(1),F(0))
        for k in ks: z=mul(z,k)
        t+=F(5,8)+F(3,8)*z[0]; n+=1
    return t/n
full=[(F(1),F(0)),(F(-1),F(0))]; one=lambda a,b:[(F(a),F(b))]
print("\nhand world (own contents): run back",hand([]),"| copied",hand([full]),"| phase 53.1",hand([one(F(3,5),F(4,5))]),"| phase 180",hand([one(-1,0)]),"| one partial",hand([mu]),"| two partial",hand([mu,mu]),"| one handed back",hand([mu]),"| both",hand([]))
# three ways, equal amplitudes, detector along their sum; sets of ways that are told apart by marks
def three(ph,blocks):                            # blocks: partition of the open ways; ph: signs
    return sum((F(sum(ph[i] for i in b),3))**2 for b in blocks)
for ph in((1,1,1),(1,1,-1)):
    none=three(ph,[(0,1,2)]); mk=[three(ph,[(i,),tuple(j for j in range(3) if j!=i)]) for i in range(3)]; al=three(ph,[(0,),(1,),(2,)])
    bl2=[three(ph,[tuple(j for j in range(3) if j!=i)]) for i in range(3)]; bl1=[three(ph,[(i,)]) for i in range(3)]
    print("three ways, signs",ph,": open",none,"| one way marked",*mk,"| all marked",al,"| third order by marks",none-sum(mk)+2*al,"| by blocking",none-sum(bl2)+sum(bl1),"| a blocked way swallows 1/3 of the runs")
def key(marks):                                  # ways carry bits with even sum; a mark replaces the bit by a coin; yes if the sum is even
    t=F(0)
    for a,b in product((0,1),repeat=2):
        for r in product((0,1),repeat=3):
            k=[a,b,a^b]; k=[r[i] if i in marks else k[i] for i in range(3)]; t+=F(1-(sum(k)%2),32)
    return t
v=[key(())]+[key((i,)) for i in range(3)]+[key((0,1,2))]; print("key world: open",v[0],"| one marked",*v[1:4],"| all",v[4],"| third order",v[0]-sum(v[1:4])+2*v[4])
