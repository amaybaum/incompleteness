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
# T1 by linear algebra on box, d=1,2, q=2,3 (nullspace of f U_{t-2}+g U_{t-1}=0), minimal W with a solution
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
for d,q in((1,2),(1,3),(2,2),(2,3)):
    u=U(6,q,d);res=[]
    for t in range(1,5 if d==2 else 6):
        for W in range(1,2*t+2):
            rows=[]
            for x in itertools.product(range(W),repeat=d):
                rows+= [mul({x:1},u[t-1],q),mul({x:1},u[t],q)]
            if nullity(rows,q): res.append((t,W));break
    print('T1 d',d,'q',q,'(t, smallest W with a known quantity)',res)
# T4 on tori: exact bit algebra
def torus(L,T,dirs,N=2,q=2):
    n=L*L; idx=lambda x,y:(x%L)*L+y%L
    A=[0]*n
    for x in range(L):
        for y in range(L):
            for a,b in((1,0),(-1,0),(0,1),(0,-1)): A[idx(x,y)]^=1<<idx(x+a,y+b)
    ap=lambda v: __import__('functools').reduce(lambda s,i:s^A[i] if v>>i&1 else s,range(n),0)
    gens=[]; 
    for X in range(0,L,N):
        for Y in range(0,L,N):
            f=0
            for a,b in dirs: f^=1<<idx(X+a,Y+b)
            g=0            # quantity f.x_{t-1}+g.x_t
            for t in range(T):
                gens.append((f,g))
                f,g=g,f^ap(g)   # pull back one step: f.x_t+g.x_{t+1} = f.x_t + g.(A x_t - x_{t-1}) -> (-g, f+Ag)
    bas=[];piv={}
    for f,g in gens:
        v=f|g<<n
        while v:
            h=v.bit_length()
            if h in piv: v^=piv[h]
            else: piv[h]=v;break
    B=list(piv.values());m=(1<<n)-1
    w=lambda a,b: (bin((a&m)&(b>>n)).count('1')+bin((a>>n)&(b&m)).count('1'))&1
    bad=sum(w(a,b) for i,a in enumerate(B) for b in B[:i])
    return len(B),n,bad
for L in(4,6,8): print('T4 torus L',L,'rank K, cells, noncommuting pairs',torus(L,3*L,[(0,1),(1,0)]))
print('countercontrol single cell L 8',torus(8,24,[(0,0)]),' u=(0,0)+(1,0):',torus(8,24,[(0,0),(1,0)]),' N=1:',torus(8,24,[(0,1),(1,0)],1))
