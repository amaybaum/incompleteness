from itertools import product
from math import log
import random
q=3
class Span:
    def __init__(s): s.b={}
    def red(s,v,co):
        v=list(v);co=dict(co)
        for i in range(len(v)):
            if v[i] and i in s.b:
                w,cw=s.b[i];f=v[i]
                v=[(a-f*b)%q for a,b in zip(v,w)]
                for k,z in cw.items(): co[k]=(co.get(k,0)-f*z)%q
        return v,co
    def add(s,v,name):
        v,co=s.red(v,{name:1})
        for i,a in enumerate(v):
            if a:
                s.b[i]=([a*x%q for x in v],{k:a*z%q for k,z in co.items()});return True
        return False
    def express(s,v):
        r,co=s.red(v,{})
        return None if any(r) else {k:-z%q for k,z in co.items() if z%q}
def add(a,b,f=1): return [(x+f*y)%q for x,y in zip(a,b)]
def attack(A,N,cap,fresh=False):
    D=N+3+(cap+3 if fresh else 0);e=lambda i:[int(i==j) for j in range(D)];z=[0]*D
    s=[e(i) for i in range(N)];c,x,p=z,z,e(N);F=Span()
    for t in range(1,cap+1):
        c=add(c,x);F.add(c,t);tok=e(N+3+t) if fresh else s[0]
        p,s[0]=tok,p
        s=[[sum(a*v[k] for a,v in zip(row,s) if a)%q for k in range(D)] for row in A]
        co=F.express(p)
        if co is not None: return t,co
        x,p=p,[-a%q for a in x]
    return None,None
def inv(A):
    n=len(A);F=Span();return all(F.add(r,i) for i,r in enumerate(A))
for N in (1,2,3):
    cnt=0;hist={}
    for v in product(range(q),repeat=N*N):
        A=[v[i*N:(i+1)*N] for i in range(N)]
        if N==3 and not inv(A) or not inv(A): continue
        t,_=attack(A,N,N+4);hist[t]=hist.get(t,0)+1;cnt+=1
    print("all",cnt,"one-to-one linear stores, N",N,": contacts until a pair is known in both digits",dict(sorted(hist.items(),key=str)))
R=random.Random(3)
for N in (4,6,10,16,24,40):
    h={}
    for k in range(60 if N<24 else 8):
        while True:
            A=[[R.randrange(q) for _ in range(N)] for _ in range(N)]
            if inv(A): break
        t,_=attack(A,N,N+4);h[t]=h.get(t,0)+1
    print("samples N",N,h,"control fresh:",attack(A,N,N+4,True)[0])
# concrete
def concrete(A,N,late=0,fresh=False):
    t,co=attack(A,N,N+4);T=t-late;g=random.Random(1);ok=n=0
    # weights on running values c_1..c_t
    for st in product(range(q),repeat=N+3):
        s=list(st[:N]);h=[0,0,st[N]];rec=[0,st[N+1],st[N+2]];est=0;lastx=0
        def ask(a):
            nonlocal s
            a[0]=(a[0]+a[1])%q
            if fresh: a[2]=g.randrange(q)
            else: a[2],s[0]=s[0],a[2]
            s=[sum(u*v for u,v in zip(r,s))%q for r in A]
        for k in range(1,T+1):
            ask(h);est=(est+co.get(k,0)*h[0])%q
            if k<T: h[1],h[2]=h[2],-h[1]%q
        # h.x was read at the last contact: take it out by its fact (known shift): the fact is the last step of c; here x is known, use it as value
        kx=h[1];h[1]=(h[1]+rec[1])%q;rec[2]=(rec[2]-h[2])%q
        b=h[0];ask(h);gx=(h[0]-b-kx)%q
        rec[1],rec[2]=rec[2],-rec[1]%q;ask(rec);gp=(rec[0]+est)%q
        ok+=(gx,gp)==(st[N+1],st[N+2]);n+=1
    return n,round(ok/n,3)
for N in (1,2,3,4):
    while True:
        A=[[R.randrange(q) for _ in range(N)] for _ in range(N)]
        if inv(A) and attack(A,N,N+4)[0]>=N: break
    print("concrete N",N,"after",attack(A,N,N+4)[0],"+2 contacts: starts, share with BOTH record digits right",concrete(A,N),"| one contact less",concrete(A,N,1),"| fresh digits",concrete(A,N,0,True))
# any mixing, known digit 0 given back
def H(perms,N,T):
    n=q**N;cl=[[(s,) for s in range(n)]];cl=[list(range(n))];out=[]
    for t in range(T):
        P=perms[t%len(perms)];h=0;new=[]
        for c in cl:
            g={}
            for s in c: g.setdefault(s%q,[]).append(P[s-s%q])
            for v in g.values(): h+=len(v)/n*log(len(c)/len(v),q);new.append(v)
        out.append(h);cl=new
    return out
for N in range(1,8):
    worst=0;full=0;ms=0
    for k in range(60 if N<6 else 12):
        P=list(range(q**N));R.shuffle(P);h=H([P],N,2*N+2);ms=max(ms,sum(h));worst=max(worst,next(i+1 for i,a in enumerate(h) if a<=.5));full=max(full,next((i+1 for i,a in enumerate(h) if a<1e-9),99))
    print("any mixing N",N,"half-digit leak after at most",worst,"(proved",2*N,") known fully after at most",full,"sum h max",round(ms,6))
# count mod T
def modT(T,mx):
    for m in range(1,mx):
        for tw in product((0,1),repeat=m):
            by={}
            for x,p,d in product(range(q),repeat=3):
                t=1%T;D=p;h=[0,0,0];hist=[]
                for k in range(m):
                    if tw[k]: h[1],h[2]=h[2],-h[1]%q
                    if t==0: h[0]=(h[0]+h[1])%q;h[2],D=D,h[2]
                    t=(t+1)%T;hist.append(h[0])
                # afterwards the rider is asked by an unrelated fresh token, as x or turned
                by.setdefault(tuple(hist)+(h[2],),set()).add(p)
            if max(map(len,by.values()))==1: return m
print("count mod T: meetings of the spent token until its partner digit sits in a known pair",{T:modT(T,12) for T in (1,2,3,4,5,6,8)})
# notice over B blocks
A1=[(1,1),(1,1),(0,2),(1,0),(0,2)];A2=[(1,0),(1,0),(2,1),(0,1),(2,1)];B=6
miss=sum((A1[i][0]*a+A1[i][1]*b)%3==0 and (A2[i][0]*a+A2[i][1]*b)%3==0 for bl in range(B) for i in range(5) for a,b in product(range(3),repeat=2) if (a,b)!=(0,0))
miss1=sum((A1[i][0]*a+A1[i][1]*b)%3==0 for bl in range(B) for i in range(5) for a,b in product(range(3),repeat=2) if (a,b)!=(0,0))
print("two sums over",B,"blocks: single shifts missed",miss,"of",40*B,"| one sum (control) missed",miss1)
