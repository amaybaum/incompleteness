import numpy as np
g=np.random.default_rng(4)
def nb(x,d): return sum(np.roll(x,s,ax) for ax in range(x.ndim-d,x.ndim) for s in(1,-1))
class Span:
    def __init__(s,q): s.q=q;s.rows=[];s.piv=[];s.co=[]
    def reduce(s,v,n):
        v=v.copy()%s.q;c=np.zeros(n,np.int64)
        for r,p,k in zip(s.rows,s.piv,s.co):
            f=v[p]
            if f: v=(v-f*r)%s.q;c[:len(k)]=(c[:len(k)]+f*k)%s.q
        return v,c
    def add(s,v,i):
        w,c=s.reduce(v,i+1);nz=np.flatnonzero(w)
        if len(nz)==0: return c
        inv=pow(int(w[nz[0]]),-1,s.q);k=(-c)%s.q;k[i]=1
        s.rows.append(w*inv%s.q);s.piv.append(nz[0]);s.co.append(k*inv%s.q);return None
def attack(L,d,q,al=1,cap=3000):
    u=np.zeros((L,)*d,np.int64);u[(0,)*d]=1;p=np.zeros_like(u);S=Span(q)      # output t = <u,x(0)> - <p,x(-1)>
    for t in range(cap):
        c=S.add(np.concatenate([u.ravel(),(-p).ravel()]),t)
        if c is not None: return t,c[:t]
        u,p=(al*nb(u,d)-p)%q,u
def exch(L,d,q,al=1):  # KICK exchange: digit taken at the site, observers put back the digit read one contact earlier (sign turned)
    n=L**d;D=2*n;X=np.eye(n,D,dtype=np.int64).T.reshape((D,)+(L,)*d);Y=np.roll(np.eye(n,D,dtype=np.int64),0,1);Y=np.zeros((n,D),np.int64);Y[np.arange(n),n+np.arange(n)]=1;Y=Y.T.reshape((D,)+(L,)*d)
    S=Span(q);last=np.zeros(D,np.int64);z=(slice(None),)+(0,)*d
    for t in range(2*n+2):
        w=X[z].copy()
        if S.add(w,t) is not None: return t
        X[z]=(-last)%q;last=w
        X,Y=(al*nb(X,d)-Y)%q,X
def run(L,d,q,T,M,rule="wave",al=1):
    x=g.integers(0,q,(M,)+(L,)*d);y=g.integers(0,q,x.shape);o=[]
    for t in range(T+1):
        o.append(x[(slice(None),)+(0,)*d].copy())
        if rule=="wave": f=al*nb(x,d)
        else: r1=np.roll(x,-1,1);r2=np.roll(x,-2,1);f=np.roll(x,1,1)+np.where(r1==0,r2,r1)
        x,y=(f-y)%q,x
    return np.array(o)
def period(L,d,q,cap=20000):
    u=np.zeros((L,)*d,np.int64);u[(0,)*d]=1;p=np.zeros_like(u);u0=u.copy()
    for t in range(1,cap):
        u,p=(nb(u,d)-p)%q,u
        if not p.any() and (u==u0).all(): return t
print("A1/A2  d q L | hidden N | readings before the next digit is certain T | with exchange | right on 1000 random starts | period")
for d,q,Ls in ((1,2,(5,9,15)),(1,3,(5,8,16)),(1,5,(8,16)),(2,3,(4,6,8,12)),(2,5,(6,8)),(3,2,(3,5,7,9)),(3,3,(4,6,8,10)),(3,5,(4,6,8)),(3,7,(6,8))):
    for L in Ls:
        T,c=attack(L,d,q);o=run(L,d,q,T,1000);ok=((c@o[:T])%q==o[T]).mean()
        print(d,q,L,"|",2*L**d,"|",T,"|",exch(L,d,q) if L**d<=216 else "-","|",ok,"|",period(L,d,q),flush=True)
print("CONTROL same coefficients on the state-dependent ring rule (chance 1/q) and on fresh digits")
for q in (2,3,5,7,31,101):
    r=[]
    for L in (4,8,16):
        T,c=attack(L,1,q);o=run(L,1,q,T,20000,"switch");f=g.integers(0,q,(T+1,20000));r.append((L,T,round(float(((c@o[:T])%q==o[T]).mean()),3),round(float(((c@f[:T])%q==f[T]).mean()),3)))
    print("q",q,"(L, T, state-dependent, fresh)",r)
