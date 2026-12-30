"""own check. Star: centre r (questioned), leaves a,b. Additive law mod q. State after 2 steps."""
import itertools
from fractions import Fraction as F
def two(q,x,p,na,ba,nb,bb):
    now={'r':x,'a':na,'b':nb}; old={'r':p,'a':ba,'b':bb}
    for _ in range(2):
        new={'r':(now['a']+now['b']-old['r'])%q,'a':(now['r']-old['a'])%q,'b':(now['r']-old['b'])%q}; now,old=new,now
    return now,old
def corr(eps,q=2):
    """no digit certain: each of the 4 outside digits is 0 with chance 1-eps, record uniform. cell a guesses x, cell b guesses p"""
    A=B=F(0)
    for x,p,*k in itertools.product((0,1),repeat=6):
        w=F(1,4)
        for d in k: w*= eps if d else 1-eps
        now,old=two(2,x,p,*k); A+=w*(-1)**(old['a']+x); B+=w*(-1)**(now['b']+p)
    return A,B
for e in (F(0),F(1,10),F(1,7),F(1,2)): print('eps',e,'alpha,beta,sum',*corr(e),float(sum(corr(e))))
# one-digit-per-cell premise: known before(a)=0, now(b)=0; now(a), before(b) uniform
for q in (2,3,5):
    ok=all((lambda n,o:(o['a'],-n['a']%q)==(x,p))(*two(q,x,p,na,0,0,bb)) for x,p,na,bb in itertools.product(range(q),repeat=4))
    print('q',q,'half-known start, cell a alone: "before" = x and "now" = -p:',ok)
# setting digit s in a further cell d: s=0 -> before(a)=0 known, now(b) uniform; s=1 -> now(b)=0, before(a) uniform
for s in (0,1):
    c={'x':0,'p':0}; n=0
    for x,p,na,bb,u in itertools.product((0,1),repeat=5):
        ba,nb=(0,u) if s==0 else (u,0); now,old=two(2,x,p,na,ba,nb,bb); n+=1
        c['x']+=(-1)**(old['a']+x); c['p']+=(-1)**(now['a']+p)
    print('setting digit',s,'cell a scores x,p:',c['x']/n,c['p']/n)
