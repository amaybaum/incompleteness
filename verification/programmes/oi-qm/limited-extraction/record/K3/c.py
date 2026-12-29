# M2 Theorem 2, Theorem 3 escape, THICK C1, Wall 2 reflection, R on snakes, R loops against B4
import itertools,random
def t2(x,i,S,ctl=False):
    x=list(x);n=len(x)
    if i+1<n and x[i+1]-x[i] in(1,S+1): return tuple(x),i+1
    # first of the group of i
    f=i
    while f>0 and x[f]-x[f-1]<=S: f-=1
    if (i+1==n or x[i+1]-x[i]>S) and x[i]-x[f]==S:
        if not ctl:
            for k in range(f,i+1): x[k]+=1
        return tuple(x),f
    x[i]+=1;return tuple(x),i
def legal(x,S):
    f=0
    for k in range(1,len(x)):
        if x[k]-x[k-1]>S: f=k
        elif x[k]-x[f]>S: return False
    return True
for S,N,L in((2,3,12),(3,4,13),(3,5,14),(7,3,24),(7,4,20)):
    for ctl in(False,True):
        im={};bad=inv=ill=0;st=0
        for y in itertools.combinations(range(1,L),N-1):
            x=(0,)+y
            if not legal(x,S): continue
            for i in range(N):
                st+=1;u,j=t2(x,i,S,ctl);ill+=not legal(u,S);inv+=(sum(u)+j-sum(x)-i)!=1
                k=(u[0]-0,)+tuple(q-u[0] for q in u)+(j,)
                k=tuple(q-u[0] for q in u)+(j,)  # up to shifts
                bad+=k in im;im[k]=1
        print("T2 S",S,"N",N,"ctl" if ctl else "rule","states",st,"double images",bad,"illegal",ill,"invariant broken",inv)
# Theorem 3: priority rule, 1 + m resting targets, contact at p=1. state: gaps p[k]>=1 and holder
for m in(2,3):
    n=9;im={}
    def f(p,h):
        p=list(p)
        if h==0:
            for k in range(m):
                if p[k]==1: return tuple(p),k+1
            return tuple(q-1 for q in p),0
        p[h-1]+=1;return tuple(p),h
    clash=0
    for p in itertools.product(range(1,n+2),repeat=m):
        for h in range(m+1):
            u=f(p,h);clash+=u in im;im[u]=1
    orphans=[(p,h) for p in itertools.product(range(1,n),repeat=m) for h in range(m+1) if (p,h) not in im]
    print("T3 priority rule, targets",m,"clashes",clash,"states without a past",len(orphans),orphans[:3])
# THICK C1: square, k=K/4 : any whole y' with same sum m, same energy (store at floor)?
def c1(u,K,V8,rng=12):  # quarter units; m_i=V8/8
    E=[(0,1),(2,3),(0,2),(1,3)];F=[0]*4
    for i,j in E: F[i]+=K*(u[j]-u[i]);F[j]-=K*(u[j]-u[i])
    ok0=all((V8-F[i])%8==0 for i in range(4)) # w=m-F/2 whole (units 1/8)
    # after: w' = m'+F/2 whole; m' sum and sum of squares <= least
    tot=4*V8;sol=0
    for w in itertools.product(range(-rng,rng+1),repeat=3):
        m=[8*w[i]-F[i] for i in range(3)];l=tot-sum(m)
        if (l+F[3])%8: continue
        sol+=sum(q*q for q in m)+l*l<=4*V8*V8
    return F,ok0,sol
print("C1 k=1/4 square 0,1/5,0, V=-1/4: forces/4, state legal, successors:",c1((0,1,5,0),1,-2))
print("CONTROL k=1:",c1((0,1,5,0),4,0),c1((0,1,5,0),4,-8))
# wall 2: d=3, energy only
for d in(3,4):
    def g(v):
        s=2*sum(v);w=s//d if s%d==0 else 0
        return tuple(w-q for q in v)
    B=list(itertools.product(range(-3,4),repeat=d));I=[g(v) for v in B]
    print("Wall2 d",d,"vectors",len(B),"images",len(set(I)),"energy faults",sum(sum(q*q for q in a)!=sum(q*q for q in b) for a,b in zip(B,I)),"unit in ->",g((1,)+(0,)*(d-1)),"u-sum kept",all(sum(a)==sum(b) for a,b in zip(B,I)))
# R move on snakes, sheet 3x4
def ringmove(z,r,l,f,b):
    n=len(z);w=[r[i]+l[i] for i in range(n)];z=[z[i]+w[i] for i in range(n)];R=[0]*n;L=[0]*n
    for i in range(n):
        if f[i]>=0:R[f[i]]=r[i]
        else:L[i]=r[i]
        if b[i]>=0:L[b[i]]=l[i]
        else:R[i]=l[i]
    return z,R,L
rng=random.Random(3);n,m=3,4;idx=lambda a,b:a*m+b
row=[idx(a,b if a%2==0 else m-1-b) for a in range(n) for b in range(m)];col=[idx(a if b%2==0 else n-1-a,b) for b in range(m) for a in range(n)]
def order(o): 
    f=[-1]*(n*m);b=[-1]*(n*m)
    for p,q in zip(o,o[1:]): f[p]=q;b[q]=p
    return f,b
e=set(map(frozenset,zip(row,row[1:])))|set(map(frozenset,zip(col,col[1:])));deg=max(sum(i in q for q in e) for i in range(12))
fault=0;mx=0
for t in range(300):
    for o in(row,col):
        f,b=order(o);r=[rng.randint(-2,2) for _ in o];l=[rng.randint(-2,2) for _ in o];z=[0]*12
        for p,q in zip(o,o[1:]): z[q]=z[p]+l[p]-r[q]
        E=sum(q*q for q in r+l);P=sum(r+l);s0=sum(z);z0,r0,l0=z,r,l
        for k in range(1,25):
            z,r,l=ringmove(z,r,l,f,b);fault+=sum(q*q for q in r+l)!=E or sum(z)-s0!=k*P
            mx=max(mx,max(abs(z[q]-z[p]) for p,q in zip(o,o[1:])))
        fault+=(r,l)!=(r0,l0)
print("R sheet 3x4: grid bonds used",len(e),"max bonds at a particle",deg,"faults",fault,"max stretch",mx,"(2c=4)")
# R closed loop of 4 against Newton form
bad=0;mx=0
f=[1,2,3,0];b=[3,0,1,2]
for t in range(2000):
    while 1:
        r=[rng.randint(-2,2) for _ in f];l=[rng.randint(-2,2) for _ in f]
        if sum(l)==sum(r): break
    z=[0]*4
    for i in range(3): z[i+1]=z[i]+l[i]-r[i+1]
    y,r1,l1=z,r,l;c,r1,l1=ringmove(z,r,l,f,b)
    for k in range(20):
        nz,r1,l1=ringmove(c,r1,l1,f,b);bad+=any(nz[i]+y[i]!=c[(i+1)%4]+c[i-1] for i in range(4));y,c=c,nz
        mx=max(mx,max(abs(c[(i+1)%4]-c[i]) for i in range(4)))
print("R loop of 4: Newton-form faults",bad,"max stretch",mx)
