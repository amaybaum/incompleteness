"""Rational raw-law couplings at two separated prepared stations.
No synthetic random draws or fitting. Fractions count latent launch weights."""
from fractions import Fraction as F
from itertools import product
from math import lcm
import json

S=(1,-1)
V,D,c,s=F(4,5),F(3,5),F(4,5),F(3,5)
gap=c+D*s-1
mu=V*c
def add(d,k,v):
    assert v>=0
    if v:d[k]=d.get(k,0)+v
def sumto(p,key):
    ans={}
    for row,w in p.items():add(ans,key(*row),w)
    return ans
def tv(p,q):
    assert sum(p.values())==sum(q.values())==1
    return sum(abs(p.get(k,0)-q.get(k,0)) for k in set(p)|set(q))/2

def law(x,y,u=c,v=D*s):
    return {(r,a,b):(1+b*V+a*mu+a*b*u if y==0 else
                    1+a*mu-r*a*b*x*v)/8 for r,a,b in product(S,repeat=3)}

def glue(y,u,v):
    # Couple A+ and A- at fixed transformed remote answer W.
    d={}
    for w in S:
        mass=(1+w*V)/2 if y==0 else F(1,2)
        def leftplus(x):
            return (mass+(mu+w*(u if y==0 else x*v))/2)/2
        p,q=leftplus(1),leftplus(-1)
        h=max(0,p+q-mass) if y==0 else min(p,q)
        for (a,b),pr in zip(product(S,repeat=2),(h,p-h,q-h,mass-p-q+h)):
            add(d,(a,b,w),pr)
    assert sum(d.values())==1
    return d

def scripts(t):
    u,v=c-(1-t)*gap/2,D*s-(1-t)*gap/2
    d=[glue(y,u,v) for y in (0,1)]
    p=[sumto(row,lambda i,j,w:(i,j)) for row in d]
    ret=[]
    for y in (0,1):
        out={}
        for r,i,j,k,l in product(S,repeat=5):
            weight=p[y].get((i,j),0)
            if weight==0:continue
            def rule(h,o):
                # Never condition on a null event. The unused answer on
                # an unsupported row gets a common arbitrary completion.
                if (i,j) not in p[h]:return F(1,2)
                return d[h].get((i,j,o),0)/p[h][i,j]
            add(out,(r,i,j,k,-r*l),weight/2*rule(0,k)*rule(1,l))
        assert sum(out.values())==1
        ret.append(out)
    return ret,u,v

def point(t):
    dist,u,v=scripts(t)
    eps=[]
    for x,y in product(S,(0,1)):
        observed=sumto(dist[y],lambda r,i,j,k,b:(r,i if x==1 else j,k if y==0 else b))
        assert tv(observed,law(x,y,u,v))==0
        eps.append(tv(observed,law(x,y)))
    assert len(set(eps))==1
    for x in S:
        def local(r,i,j,k,b):return r,(i if x==1 else j)
        assert tv(*[sumto(w,local) for w in dist])==0
    # bit 0 = +1, answer at level 4 singles out U=+1,V=-1.
    q=[sum(w for (r,i,j,k,b),w in row.items() if i==1 and j==-1) for row in dist]
    delta=q[1]-q[0]
    assert delta==t*gap/2 and 4*max(eps)+2*delta==gap
    assert tv(*dist)==2*delta
    denom=lcm(*(w.denominator for row in dist for w in row.values()))
    return dict(t=str(t),raw_error=str(max(eps)),probe=list(map(str,q)),
        extra_distance=str(delta),script_distance=str(tv(*dist)),seed_slots=denom)

def encode():
    # Balanced labels, three queries. C's anticoincident errors, a common
    # error and independent errors. '*' is success on equal input labels.
    ans=[]
    for shared in (F(0),F(3,20),F(9,400)):
        errors=[F(7,10)+shared,F(3,20)-shared,F(3,20)-shared,shared]
        hits=[F(0)]*3
        for u,v in product(range(2),repeat=2):
            for (p,q),w in zip(product(range(2),repeat=2),errors):
                i,j=u^p,v^q
                for z,(a,b) in enumerate(zip([i,j,i|(1-j)],[u,v,int(u==v)])):
                    hits[z]+=w*(a==b)/4
        assert hits==[F(17,20),F(17,20),F(3,5)+shared]
        sq=sum((2*x-1)**2 for x in hits)
        assert sq>1
        ans.append(dict(shared=str(shared),hits=list(map(str,hits)),squared_bias=str(sq)))
    return ans

if __name__=='__main__':
    print(json.dumps(dict(operational=[point(F(j,8)) for j in range(9)],single=encode()),
          sort_keys=True,indent=2))