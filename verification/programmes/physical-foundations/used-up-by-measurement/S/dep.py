# Dependent pairs: two pairs, each with S = 3, whose comparison y1+y2 shows nothing. And the sizes used in the report.
from fractions import Fraction as F
import itertools
ok=True
for x1,x2 in itertools.product((0,1),repeat=2):
    m1,m2=F(1,2)*(-1)**x1,F(1,2)*(-1)**x2
    P={(s,t):(1+m1*s+m2*t)/4 for s in (1,-1) for t in (1,-1)}
    ok&=min(P.values())>=0 and sum(P.values())==1 and sum(s*t*p for (s,t),p in P.items())==0
    ok&=sum(s*p for (s,t),p in P.items())==m1 and sum(t*p for (s,t),p in P.items())==m2
print('joint law of two agreement signs with means +-1/2 and product mean 0 at all four settings exists:',ok)
# realise S: a fair, b0 = a, b1 = a*s  for x=0 ; for x=1: b0 = a, b1 = a*s ; E = 1, mean s, 1, mean s
print('then S of each pair =',1+F(1,2)+1-F(-1,2))
for S in (3,2*2**.5):
    d=S-2; print('S=%.3f: independent pairs: smallest possible larger difference of the comparison mean %.3f, chance of B\'s right guess at least %.3f'%(S,d*d/2,.5+d*d/8))
