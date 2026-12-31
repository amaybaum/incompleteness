import numpy as np
rng=np.random.default_rng(1)
L=4
def f(a,i): return np.roll(a,-1,i)-a      # forward difference
def b(a,i): return a-np.roll(a,1,i)       # backward
def curl(D,u): return np.stack([D(u[2],1)-D(u[1],2),D(u[0],2)-D(u[2],0),D(u[1],0)-D(u[0],1)])
def div(D,u): return sum(D(u[i],i) for i in range(3))
def nn(u): return sum(np.roll(u,s,i+1) for i in range(3) for s in(1,-1))
bad={}
def t(n,x,q=None):
    x=x%q if q else x
    bad.setdefault(n,[0,0]); bad[n][0]+=1; bad[n][1]+=int(np.any(x!=0))
# 1. selected rule, w'=al*sum_nn w - w_-, al=1/3 mod q, free starts
for q in(5,7,11):
    al=pow(3,-1,q)
    for alpha,tag in((al,'al=1/3'),(1,'al=1 (control, mass term expected)')):
      for r in range(3):
        W=[rng.integers(0,q,(3,L,L,L)) for _ in range(2)]
        for k in range(6): W.append((alpha*nn(W[-1])-W[-2])%q)
        G=[curl(b,w) for w in W]; B=[curl(f,g) for g in G]; E=[-(G[k+1]-G[k]) for k in range(len(G)-1)]
        for k in range(1,len(E)):
            t('divE',div(b,E[k]),q);t('divB',div(f,B[k]),q)
            t('Faraday',(B[k]-B[k-1])+curl(f,E[k-1]),q)
            t('Ampere '+tag,(E[k]-E[k-1])-alpha*curl(b,B[k]),q)
# 2. closure: hidden longitudinal part w->w+grad chi in both slices
q=7;al=pow(3,-1,q)
def add(w,w_): return (al*nn(w)-w_)%q
def inter(w,w_):
    G=curl(b,w)%q; N=np.stack([G[0]*G[1]+G[2]**2,G[0]**3,np.roll(G[1],1,1)*G[2]])
    return (al*nn(w)-w_+N)%q
def rnd(w,w_): return (((nn(w)%q)+1)//3-w_)%q
def rnd_adjoint(w,w_):  # reads w itself
    return (al*nn(w)-w_+w*w)%q
for name,law in(('additive',add),('reads curl only, nonlinear',inter),('rounded (expected to fail)',rnd),('reads w itself (expected to fail)',rnd_adjoint)):
    for r in range(5):
        w,w_=[rng.integers(0,q,(3,L,L,L)) for _ in range(2)]
        c,c_=[rng.integers(0,q,(L,L,L)) for _ in range(2)]
        v=(w+np.stack([b(c,i) for i in range(3)]))%q; v_=(w_+np.stack([b(c_,i) for i in range(3)]))%q
        for k in range(4):
            w,w_=law(w,w_),w; v,v_=law(v,v_),v
            t('closure '+name,curl(b,w)-curl(b,v),q); t('identity divG=0 under '+name,div(b,curl(b,w)),q)
# 3. law P: free integer links E and A; charge := div E; charges hop; two-way
def g(x): return x//2+ (x%5==0)
def cond(F,i,n):  # reads curl A on a square touching link (i,n); not changed by the hop
    return F[(i+1)%3][n]%2==0
def step(E,A,hop=True):
    E=E+curl(b,g(curl(f,A))); A=A+E; F=curl(f,A); moved=0
    if hop:
      for i in range(3):
        for par in(0,1):
          for n in np.ndindex(L,L,L):
            if n[i]%2!=par or not cond(F,i,n): continue
            m=list(n);m[i]=(m[i]+1)%L;m=tuple(m)
            r=lambda p:sum(E[j][p]-E[j][tuple((p[k]-(k==j))%L for k in range(3))] for j in range(3))
            d=r(m)-r(n); E[i][n]+=d; moved+=d!=0
    return E,A,moved
def back(E,A):
    E=E.copy();F=curl(f,A)
    for i in(2,1,0):
        for par in(1,0):
          for n in np.ndindex(L,L,L):
            if n[i]%2!=par or not cond(F,i,n): continue
            m=list(n);m[i]=(m[i]+1)%L;m=tuple(m)
            r=lambda p:sum(E[j][p]-E[j][tuple((p[k]-(k==j))%L for k in range(3))] for j in range(3))
            E[i][n]+=r(m)-r(n)
    A=A-E; E=E-curl(b,g(curl(f,A))); return E,A
tot=0
for r in range(3):
    E,A=[rng.integers(-3,4,(3,L,L,L)) for _ in range(2)]
    for k in range(3):
        E0,A0=E.copy(),A.copy(); rho=div(b,E); E,A,m=step(E.copy(),A.copy()); tot+=m
        t('P: charges only rearranged',np.sort(rho.ravel())-np.sort(div(b,E).ravel()))
        t('P: cube charge = surface flux',np.array(div(b,E)[1:3,1:3,1:3].sum()-sum((np.take(np.moveaxis(E[i],i,0)[:, 1:3,1:3],2,0)-np.take(np.moveaxis(E[i],i,0)[:,1:3,1:3],0,0)).sum() for i in range(3))))
        e1,a1=back(E,A); t('P: reversal',np.stack([e1-E0,a1-A0]))
    # two-way: same A, one E changed by a hop -> A later differs; same E, A changed -> charges differ
    X=rng.integers(-3,4,(3,L,L,L));Y=rng.integers(-3,4,(3,L,L,L))
    e1,a1,_=step(X.copy(),Y.copy());e2,a2,_=step(X.copy(),Y.copy(),False)
    e3,a3,_=step(e1,a1);e4,a4,_=step(e2,a2)
    print('two-way: hop changes curl A later:',bool(np.any(curl(f,a3)!=curl(f,a4))), '; A changes charge motion:',
      bool(np.any(div(b,step(X.copy(),Y.copy())[0])!=div(b,step(X.copy(),Y+rng.integers(0,2,Y.shape))[0]))))
print('hops that moved charge',tot)
for k,v in bad.items(): print(f'{k:50s} tests {v[0]:4d} failures {v[1]}')
