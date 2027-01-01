"""Read the trailing right-moving data carrier after command transmission."""
from fixed import *
def work(q,x,y):
    if not q:return y
    a=cross(q[0],x)
    if not a:return None
    b=cross(a[0],y)
    if not b:return None
    return b[1]
def cases():
    words=[q for n in [0,1] for q in product(labels,repeat=n)]
    pairs=list(combinations(tuple(product(range(-3,6),[-1,1])),2))
    for p,q in product(combinations(labels,2),pairs):
        for r,s in product(words,repeat=2):
            if r==s:continue
            vs=[work(u,x,y) for x,y,u in product(p,q,[r,s])]
            if None in vs:continue
            for point in range(-7,6):
                out=[sign*{0:1,1:-2,2:2,3:-1}.get(y-point,0) for y,sign in vs]
                codes=(out[0],out[-1])
                if codes[0]==codes[1]:continue
                if out==[codes[x[k]] for x in product(range(2),repeat=2) for k in [0,1]]:
                    yield p,q,r,s,point,out,vs
if __name__=='__main__':
    results=list(cases())
    print('found',len(results))
    for ans in results[:4]:print(ans)
