import itertools, random
from collections import defaultdict
random.seed(3)
def add(p,r,q,s=1):
    o=dict(p)
    for k,v in r.items():
        x=(o.get(k,0)+s*v)%q
        if x:o[k]=x
        else:o.pop(k,None)
    return o
def mul(p,r,q):
    o=defaultdict(int)
    for a,x in p.items():
        for b,y in r.items(): o[tuple(i+j for i,j in zip(a,b))]+=x*y
    return {k:v%q for k,v in o.items() if v%q}
def bar(p): return {tuple(-i for i in k):v for k,v in p.items()}
def lap(d):
    o={}
    for i in range(d):
        for s in(1,-1): k=[0]*d;k[i]=s;o[tuple(k)]=1
    return o
def U(n,q,d):
    a=lap(d);u=[{}, {(0,)*d:1}]
    for _ in range(n): u.append(add(mul(a,u[-1],q),u[-2],q,-1))
    return u # u[k]=U_{k-1}

def nullity(rows,q):
    piv={};n=0
    for r in rows:
        r=dict(r)
        while r:
            k=min(r)
            if k in piv: r=add(r,piv[k],q,-r[k])
            else:
                inv=pow(r[k],-1,q);piv[k]={i:v*inv%q for i,v in r.items()};break
        else:n+=1
    return n
