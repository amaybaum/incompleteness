"""Free head-on access with the same two data preparations and a changed request."""
from itertools import product
D=tuple(product(range(2),repeat=2))
def r(n):return (n+1)//3
def advance(a,b):
    ps=set(a)|{w+v for w in b for v in (-1,1)}
    c={w:r(b.get(w-1,0)+b.get(w+1,0))-a.get(w,0) for w in ps}
    return {w:v for w,v in c.items() if v}
def branch(x,y,s1=1,s2=-1,extra=None,stop=19):
    a,b={},{}
    for t in range(-4,stop+1):
        for d,z,s in [(x,-3,s1),(y,3,s2)]:
            for p,v in {-4:[(z-1,1),(z+1,1)],-3:[(z,1-d)],0:[(z-s,1),(z+s,-1)]}.get(t,[]):
                b[p]=b.get(p,0)+v
        if extra is not None:
            for w,v in extra.get(t,[]):b[w]=b.get(w,0)+v
        b={w:v for w,v in b.items() if v}
        if any(abs(v)>3 for v in b.values()):return
        yield t,b
        a,b=b,advance(a,b)

if __name__=='__main__':
    words=[dict(branch(*d,stop=46)) for d in D]
    for t in range(0,47,2):
        print(t,[r[t].get(0,0) if t in r else None for r in words])
    for d,w in zip(D,words):print('last',d,max(w),sorted(w[max(w)].items()))
