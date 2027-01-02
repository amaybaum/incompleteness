import random
random.seed(1)
def om(a,b):
    r=0
    for k in range(3): r^=((a>>2*k)&1)&((b>>2*k+1)&1)^((a>>2*k+1)&1)&((b>>2*k)&1)
    return r
def ln(a,b): return tuple(sorted((a,b,a^b)))
P=range(1,64)
rel={}
for u in P:
    for v in P:
        if v==u or om(u,v): continue
        for w in P:
            if w in (u,v,u^v) or om(u,w) or om(v,w): continue
            k=frozenset((ln(u,v),ln(u^v,w),ln(v,w),ln(u,v^w)))
            rel.setdefault(k,(u,v,w))
R=list(rel); lines=sorted({l for r in R for l in r}); idx={l:i for i,l in enumerate(lines)}
print(len(R),len(lines))
c=lambda q,k:q<<(2*k) # x=1,p=2,y=3
def a(i,j): return [ln(c(q,i),c(q,j)) for q in (1,2,3)]+[ln(c(1,i)|c(1,j),c(2,i)|c(2,j))]
def rev(i,j): return [ln(c(1,i)|c(1,j),c(2,i)|c(2,j)),ln(c(1,i)|c(2,j),c(2,i)|c(1,j)),ln(c(1,i),c(1,j)),ln(c(2,i),c(2,j)),ln(c(1,i),c(2,j)),ln(c(2,i),c(1,j))]
def vec(ls):
    v=0
    for l in ls: v^=1<<idx[l]
    return v
out={}
import time
for (i,j) in ((0,1),(0,2),(1,2)):
    t=vec(a(0,1)+a(0,2)+a(1,2)+rev(i,j))
    best=None
    t0=time.time()
    while time.time()-t0<4:
        # weight-guided: random order gaussian, preferring relations overlapping target
        rows=sorted(range(len(R)),key=lambda q:(-bin(vec(R[q])&t).count('1')*random.random()*2+random.random()))
        piv={}
        for q in rows:
            v=vec(R[q]);m=1<<q
            while v:
                h=v.bit_length()-1
                if h in piv: v^=piv[h][0];m^=piv[h][1]
                else: piv[h]=(v,m);break
        v=t;m=0
        while v:
            h=v.bit_length()-1
            if h not in piv: break
            v^=piv[h][0];m^=piv[h][1]
        assert v==0
        n=bin(m).count('1')
        if best is None or n<best[0]: best=(n,m)
    print((i,j),best[0]); out[(i,j)]=[rel[R[q]] for q in range(len(R)) if best[1]>>q&1]
print(out)
import json; json.dump({str(k[0])+str(k[1]):v for k,v in out.items()},open('sol3.json','w'))
