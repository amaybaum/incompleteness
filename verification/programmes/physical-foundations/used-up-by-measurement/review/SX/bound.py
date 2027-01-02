# The disputed number: instruments of known content from notes, pairs with S = 4 - d. Exact example + bound.
from fractions import Fraction as F
import itertools
# pairs: x=0: b0=b1=a. x=1: b0=a, b1=a+s with s fair (independent). a fair. Both answers definite, silent for q and for p.
def P(x): 
    d={}
    for a,s in itertools.product((0,1),repeat=2):
        b=(a,a) if x==0 else (a,a^s); d[a,b]=d.get((a,b),0)+F(1,4)
    return d
S=sum((-1)**(x&y)*sum(p*(-1)**(a^b[y]) for (a,b),p in P(x).items()) for x in (0,1) for y in (0,1))
marg=[[sum(p for (a,b),p in P(x).items() if b[y]) for x in (0,1)] for y in (0,1)]
wrong=[sum(p for (a,b),p in P(x).items() if b!=(a,a^x)) for x in (0,1)]
print('S =',S,'; B\'s single chances at x=0,1:',*marg,'; chance that the notes give the wrong content, x=0,1:',*wrong)
# k=1 test whose instrument must have unequal answers (content (r,r+1), so its partner was asked x=1): result = y of target + (instrument content as guessed? 0:1)
def res(x): 
    t=sum(p for (a,b),p in P(x).items() if b[0]!=b[1]); w=wrong[1]; return t*(1-w)+(1-t)*w
print('k = 1, instrument with unequal answers needed: chance of result 1 at x=0,1:',res(0),res(1),'(the claimed bound says: message for every S > 2)')
