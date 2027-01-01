"""During last encounter. Read at w=0,t=0. Each segment collinear and preloaded."""
from fixed import *
from scatter import pulse
from functools import lru_cache
@lru_cache(None)
def digit(u,v):
    if v is None:return u[1]*pulse(0,0,2*u[0])
    sites=range(-45,46)
    a,b=([u[1]*pulse(w,t,2*u[0])+v[1]*pulse(-w,t,2*v[0]) for w in sites] for t in [-61,-60])
    for t in range(-60,0):
        assert a[0]==b[0]==a[-1]==b[-1]==0
        c=[0]+[(l+r+1)//3-p for l,r,p in zip(b,b[2:],a[1:])]+[0]
        assert max(c)<=3 and min(c)>=-3
        a,b=b,c
    return b[45]
def work(q,x,y):
    if not q:return digit(y,None) if y else 0
    a=cross(q,x) if x else (q,None)
    if not a:return None
    if not y:return digit(a[0],None)
    if not cross(a[0],y):return None
    return digit(y,a[0])
def cases():
    vals=tuple(product(range(-4,10),[-1,1]))
    for xs in ((None,p) for p in labels):
        for ys in combinations((None,*vals),2):
            answers=[{},{}]
            for q in [None,*vals]:
                out=[work(q,x,y) for x,y in product(xs,ys)]
                if None in out:continue
                codes=(out[0],out[-1])
                if codes[0]==codes[1]:continue
                for i in [0,1]:
                    if out==[codes[x[i]] for x in product(range(2),repeat=2)]:
                        if codes in answers[1-i]:yield xs,ys,codes,i,q,answers[1-i][codes]
                        answers[i][codes]=q
if __name__=='__main__':
    results=list(cases())
    print('found',len(results),'distinct codes',sorted(set(x[2] for x in results)))
    for x in results[:4]:print(x)
