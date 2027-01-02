# One pointer visits the carriers 1..n one after another. Carrier: last two different labels with values in Z4.
# Pointer: label, m in Z4 (starts 0), kick digit h. Same contact for all carriers but for the way of rounding (kind = -1 down, +1 up).
import itertools
from collections import Counter
from math import gcd
X,Z,Y=1,2,3
def sense(a,b): return 1 if (a,b) in ((X,Y),(Y,Z),(Z,X)) else -1   # T_a T_b = i^sense T_{a+b}
def read(c,p):
    (a,u),(b,v)=c
    return u if p==a else v if p==b else (u+v+sense(a,b))%4
def contact(c,p,h,r):       # r = value to store for p
    (a,u),(b,v)=c
    k=lambda q,w:(q,(w+2*h)%4) if q!=p else (q,w)
    if p==b: return (k(a,u),(b,r))
    if p==a: return (k(b,v),(a,r))
    return (k(b,v),(p,r))
def test_now(st,p,h,kinds):  # every carrier rounds its own quarter at once: all values stay even
    m=0; st=list(st)
    for i,x in enumerate(p):
        if x:
            w=read(st[i],x); w=(w+kinds[i]*(w%2))%4; m=(m+w)%4; st[i]=contact(st[i],x,h,w)
    return m//2,tuple(st),False
def test(st,p,h,kinds):     # st tuple of carriers; p tuple of labels; returns record, state, whether rounding was needed
    m=0; st=list(st); sup=[i for i,x in enumerate(p) if x]; rd=False
    for i in sup:
        w=read(st[i],p[i]); m=(m+w)%4
        if i==sup[-1] and m%2: m=(m+kinds[i])%4; w=(w+kinds[i])%4; rd=True
        st[i]=contact(st[i],p[i],h,w)
    return m//2,tuple(st),rd
def mul(P,Q):   # exact quantum products (labels, phase in Z4)
    ph=P[1]+Q[1]
    for a,b in zip(P[0],Q[0]):
        if a and b and a!=b: ph+=sense(a,b)
    return tuple(a^b for a,b in zip(P[0],Q[0])),ph%4
def comm(p,q): return sum(1 for a,b in zip(p,q) if a and b and a!=b)%2==0
def qafter(S,p,r):
    if p in S: return S
    K={q:s for q,s in S.items() if comm(p,q)}
    N=dict(K)
    for q,s in K.items():
        l,ph=mul((q,2*s),(p,2*r)); assert ph%2==0; N[l]=ph//2
    return N
def begin(n): # X of each carrier certain 0, Z open and fair
    S={(0,)*n:0}
    for i in range(n): S=qafter(S,tuple(X if i==j else 0 for j in range(n)),0)
    hid=Counter()
    for z in itertools.product((0,2),repeat=n): hid[tuple(((Z,z[i]),(X,0)) for i in range(n))]+=1
    return S,hid
def norm(H):
    g=0
    for v in H.values(): g=gcd(g,v)
    return frozenset((k,v//g) for k,v in H.items())
def step(S,H,p,kinds,now=False):
    out={0:Counter(),1:Counter()}; rdd=False
    for st,c in H:
        for h in (0,1):
            m,s2,rd=(test_now if now else test)(st,p,h,kinds); out[m][s2]+=c; rdd|=rd
    a,b=sum(out[0].values()),sum(out[1].values()); q=S.get(p)
    ok=not((q is None and a!=b) or (q==0 and b) or (q==1 and a))
    return ok,rdd,[(qafter(S,p,r),norm(out[r])) for r in (0,1) if out[r]] if ok else []
def closure(n,kinds,cap=10**6,tests=None,noround=False,now=False):
    """all reachable (certain answers, distribution of hidden contents), any length: a complete proof if it ends.
    noround: tests whose quarter total is odd are not performed"""
    S0,hid=begin(n); k0=(frozenset(S0.items()),norm(hid)); par={k0:None}; todo=[k0]
    T=tests or [p for p in itertools.product(range(4),repeat=n) if any(p)]
    i=0
    while i<len(todo):
        k=todo[i]; i+=1; S=dict(k[0])
        for p in T:
            ok,rd,nx=step(S,k[1],p,kinds,now)
            if noround and rd: continue
            if not ok:
                path=[p]; x=k
                while par[x]: path.append(par[x][1]); x=par[x][0]
                return False,len(par),[''.join('IXZY'[c] for c in q) for q in path[::-1]]
            for S2,H2 in nx:
                y=(frozenset(S2.items()),H2)
                if y not in par: par[y]=(k,p); todo.append(y)
        if len(par)>cap: return None,len(par)
    return True,len(par)
if __name__=='__main__':
    import time
    for kinds in ((-1,1),(1,-1),(1,1),(-1,-1)):
        t=time.time(); r=closure(2,kinds,60000,now=True); print('at once',kinds,r,round(time.time()-t,1),flush=True)
    for n in (2,3):
        t=time.time(); r=closure(n,(1,)*n,8000,noround=True); print('quarter, no odd totals',n,r,round(time.time()-t,1),flush=True)
    for kinds in itertools.product((-1,1),repeat=3):
        t=time.time(); r=closure(3,kinds,20000,now=True); print('at once',kinds,r,round(time.time()-t,1),flush=True)
