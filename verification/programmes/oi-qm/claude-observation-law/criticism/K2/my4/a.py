import numpy as np,random,collections,itertools,sys
# dictionary code, any d. state {(cell,port):value}; port=(axis,sign)
def step(a,d):
    cells=collections.defaultdict(dict)
    for (x,c),v in a.items():cells[x][c]=v
    r={}
    for x,n in cells.items():
        A=sum(n.values())
        if A%d==0:o={(i,s):A//d-n.get((i,-s),0) for i in range(d) for s in(1,-1)}
        elif len(n)==1 and abs(A)==1:(i,s),=n;o={(i,-s):A}
        else:o=n
        for (i,s),v in o.items():
            if v:y=list(x);y[i]+=s;r[tuple(y),(i,s)]=v
    return r
def obj(d,i=0,s=1,m=1,at=None):
    x=tuple(at or (0,)*d);return {(x,(j,t)):m*(d if (j,t)==(i,s) else 1) for j in range(d) for t in(1,-1)}
for d in(2,3,4,5):
    a=obj(d);n=[]
    for k in range(5):
        for t in range(3):a=step(a,d);n.append(len(a))
        assert a==obj(d,at=(k+1,)+(0,)*(d-1))
    print('H1 d',d,'moves 1 cell per 3 ticks; numbers per phase',n[:3],'E',sum(v*v for v in a.values()),'A',sum(a.values()))
R=random.Random(1);ok=True
for _ in range(100):
    d=2;a={((R.randrange(4),R.randrange(4)),(R.randrange(2),R.choice((1,-1)))):R.choice((-2,-1,1,2,3)) for _ in range(12)};b=a
    for t in range(10):b=step(b,d)
    ok&=sum(a.values())==sum(b.values()) and sum(v*v for v in a.values())==sum(v*v for v in b.values())
    # reverse: flip all carriers onto outgoing side: node^-1=node (involution), stream back
    for t in range(10):
        c={(tuple(x[j]-(s if j==i else 0) for j in range(2)),(i,s)):v for (x,(i,s)),v in b.items()}   # unstream = values just after the node
        z=step(c,d);b={(tuple(x[j]-(s if j==i else 0) for j in range(2)),(i,s)):v for (x,(i,s)),v in z.items()}
    ok&=a==b
print('H1 A, squares, reversible',ok)
if __name__=='__main__' and len(sys.argv)>1:
    d=2
    def nrm(c):
        lo=tuple(min(x[j] for (x,_) in c) for j in range(d));return frozenset(((tuple(x[j]-lo[j] for j in range(d))),p,v) for (x,p),v in c.items())
    shp={}
    for i in(0,1):
        for s in(1,-1):
            for m in(1,-1):
                a=obj(2,i,s,m)
                for t in range(3):shp[nrm(a)]=(i,s,m,t);a=step(a,2)
    def clus(a):
        pts=set(x for x,_ in a);out=[]
        while pts:
            q=[pts.pop()];c=set(q)
            while q:
                x=q.pop()
                for p in [p for p in pts if abs(p[0]-x[0])<=1 and abs(p[1]-x[1])<=1]:pts.discard(p);c.add(p);q.append(p)
            out.append({k:v for k,v in a.items() if k[0] in c})
        return out
    mv=lambda a,p:{((x[0]+p[0],x[1]+p[1]),c):v for (x,c),v in a.items()}
    def run(a,n):
        for _ in range(n):a=step(a,2)
        return a
    def add(a,b):
        r=dict(a)
        for k,v in b.items():r[k]=r.get(k,0)+v
        return {k:v for k,v in r.items() if v}
    # standing unit: all links, signs, phases, line offsets; object starts at -9 (3 phases by start cell and time shift)
    C=collections.Counter()
    for y in range(-4,5):
        for p in((0,1),(0,-1),(1,1),(1,-1)):
            for sg in(1,-1):
                for x0 in(-9,-8):          # 3-tick period against 2-tick unit: phases
                    for ph in(0,1,2):
                        o=run(obj(2,at=(x0,0)),ph);u={((0,y),p):sg};f=add(run(o,70),run(u,70));z=run(add(o,u),70)
                        if z==f:C['no contact']+=1;continue
                        k=[shp.get(nrm(c)) for c in clus(z)];g=[q for q in k if q]
                        C[('survives' if g else 'destroyed',len(g),len(k)-len(g),'same direction' if any(q[:3]==(0,1,1) for q in g) else '-')]+=1
    print('H3 standing unit',dict(C))
    C=collections.Counter()
    for i,s in((0,-1),(1,1)):
        for m in(1,-1):
            for off in range(-4,5):
                for ph in range(3):
                    for x0 in range(6):
                        o=obj(2,at=(-12,0));q=run(obj(2,i,s,m,at=((12+x0,off) if i==0 else (off,-12-x0))),ph)
                        z=run(add(o,q),100);f=add(run(o,100),run(q,100))
                        if z==f:C[(i,'no contact')]+=1;continue
                        g=[shp.get(nrm(c)) for c in clus(z)];C[(i,'movers left',sum(x is not None for x in g))]+=1
    print('H3 object-object (axis of second)',dict(C))
