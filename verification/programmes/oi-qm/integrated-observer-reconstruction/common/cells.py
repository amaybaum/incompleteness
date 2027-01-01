"""Six observable cells and the sharp trade with biased ordinary records."""
from frontier import F,S,V,c,s,D,mu,law,scripts,sumto,tv,product,add,gap
import json

def changed(y,e):
    # Sign +1 is bit 0. W = b at Z and W = -r b at X.
    # Modify one conditional bin per ordinary context, preserving W.
    out={}
    for w in S:
        mass=(1+w*V)/2 if y==0 else F(1,2)
        def positive(x):
            return (mass+(mu+w*(c if y==0 else x*D*s))/2)/2
        p,q=positive(1),positive(-1)
        if y==0:
            if w==-1:p+=e
            if w==1:q-=e
            h=max(0,p+q-mass)
        else:
            if w==1:p-=e;q+=e
            h=min(p,q)
        for (i,j),wt in zip(product(S,repeat=2),(h,p-h,q-h,mass-p-q+h)):
            # The unused remote output can be a fixed prior digit.
            for r in S:
                k,b=(w,1) if y==0 else (1,-r*w)
                add(out,(r,i,j,k,b),wt/2)
    assert sum(out.values())==1
    return out

def controls(t,alpha):
    nonsig,_,_=scripts(t)
    delta=t*gap/2
    cheap=(gap-2*delta)/8
    rows=[]
    for y in (0,1):
        row={}
        for law1,w1 in [(changed(y,cheap),alpha),(nonsig[y],1-alpha)]:
            for k,v in law1.items():add(row,k,w1*v)
        rows.append(row)
    rawerr=[]
    for x,y in product(S,(0,1)):
        actual=sumto(rows[y],lambda r,i,j,k,b:(r,(i if x==1 else j),(k if y==0 else b)))
        rawerr.append(tv(actual,law(x,y)))
    sigma=max(tv(*[sumto(p,lambda r,i,j,k,b:(r,i if x==1 else j)) for p in rows]) for x in S)
    f=[sum(w for (_,i,j,_,_),w in p.items() if i==1 and j==-1) for p in rows]
    assert f[1]-f[0]==delta
    eps=max(rawerr)
    assert sigma==2*alpha*cheap and eps==max(F(0),(gap-2*delta)/8,(gap-2*delta-2*sigma)/4)
    def ux(r,a,b):return a==1 and -r*b==1
    def vx(r,a,b):return a==1 and -r*b==1
    def uz(r,a,b):return a==1 and b==-1
    def vz(r,a,b):return a==-1 and b==1
    def score(q,pred):return sum(v for k,v in q.items() if pred(*k))
    raw=[score(law(x,y),pred) for x,y,pred in [(1,1,ux),(-1,1,vx),(1,0,uz),(-1,0,vz)]]
    assert raw==[F(1,2),F(8,25),F(1,100),F(9,100)]
    return list(map(str,[t,alpha,delta,sigma,eps]))

if __name__=='__main__':
    allrows=[controls(F(j,8),F(k,8)) for j,k in product(range(9),repeat=2)]
    print(json.dumps(dict(tested=len(allrows),columns=['t','alpha','delta','sigma','eps'],
        examples=[allrows[i] for i in [0,4,8,40,80]]),sort_keys=True))
