import numpy as np,itertools,random
from fractions import Fraction as F
random.seed(3)
def rot():
    p,q=random.randint(-9,9),random.randint(1,9);n=p*p+q*q;return (F(q*q-p*p,n),F(2*p*q,n))
mul=lambda a,b:(a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]); cj=lambda a:(a[0],-a[1])
def nb(n,L):
    for a in range(len(n)):
        for s in(1,-1):
            m=list(n);m[a]=(m[a]+s)%L;yield tuple(m)
def Z(x,n,L):
    z=[F(0),F(0)]
    for m in nb(n,L): z[0]+=x[m][0];z[1]+=x[m][1]
    return z
def step(y,x,L,skip=()):
    o={};c=0
    for n in y:
        z=Z(x,n,L);r=z[0]**2+z[1]**2
        if r==0 or n in skip: o[n]=y[n];c+=r==0
        else: t=mul(mul(z,z),cj(y[n]));o[n]=(t[0]/r,t[1]/r)
    return o,c
def W(y,x,L,c): 
    s=[F(0),F(0)]
    for n in y:
        if sum(n)%2==c: t=mul(Z(x,n,L),cj(y[n]));s[0]+=t[0];s[1]+=t[1]
    return s
def W2(a,b,L,c): # after: pairs (x' at n , x at m): e^{i(x'_n - x_m)}
    s=[F(0),F(0)]
    for n in a:
        if sum(n)%2==c: t=mul(a[n],cj(Z(b,n,L)));s[0]+=t[0];s[1]+=t[1]
    return s
for d in(2,3):
    L=4;S=list(itertools.product(range(L),repeat=d));x={n:rot() for n in S};y={n:rot() for n in S}
    ns=list(nb((0,)*d,L)); 
    for i in range(d): a=rot(); x[ns[2*i]]=a; x[ns[2*i+1]]=(-a[0],-a[1])
    xp,c=step(y,x,L); back,_=step(xp,x,L)
    print('d',d,'zero-field cells',c,'W per copy exact',[W(y,x,L,k)==W2(xp,x,L,k) for k in(0,1)],'inverse',back==y,'unit',all(v[0]**2+v[1]**2==1 for v in xp.values()))
    sk=set(random.sample(S,3)); xq,_=step(y,x,L,sk); a=[W(y,x,L,k) for k in(0,1)];b=[W2(xq,x,L,k) for k in(0,1)]
    print('  control skip: Re kept',a[0][0]==b[0][0] and a[1][0]==b[1][0],'Im kept',a[0][1]==b[0][1] and a[1][1]==b[1][1])
p=2**31-1; rng=np.random.default_rng(1)
def pw(a,e):
    r=np.ones_like(a)
    while e:
        if e&1:r=r*a%p
        a=a*a%p;e>>=1
    return r
def rank(M):
    M=M.copy()%p;r=0
    for c in range(M.shape[1]):
        nz=np.flatnonzero(M[r:,c]); 
        if len(nz)==0: continue
        i=nz[0]+r; M[[r,i]]=M[[i,r]]; M[r]=M[r]*pow(int(M[r,c]),p-2,p)%p
        if r+1<len(M): M[r+1:,c:]=(M[r+1:,c:]-M[r+1:,c:c+1]*M[r,c:]%p)%p
        r+=1
        if r==len(M):break
    return r
def search(d,L,ypos):
    e=np.eye(d,dtype=int); xpos=[tuple(s*v) for v in e for s in(1,-1)]
    V=[('x',a) for a in xpos]+[('y',a) for a in ypos]; n=len(V)
    ups=[(i,) for i in range(n)]+list(itertools.combinations_with_replacement(range(n),2))
    mon=[(a,b) for a in ups for b in ups if len(a)==len(b) and not set(a)&set(b)]
    ns=len(mon)+25; sh=(ns,)+(L,)*d
    x=rng.integers(1,p,sh);y=rng.integers(1,p,sh)
    ax=tuple(range(1,d+1)); N=lambda f:sum(np.roll(f,s,a) for a in ax for s in(1,-1))%p
    xi=pw(x,p-2); z=N(x);zs=N(xi); xn=z*pw(zs*y%p,p-2)%p
    par=np.indices((L,)*d).sum(0)%2
    def obs(x,y,c,K):
        f=[]; 
        for t,a in V: f.append(np.roll(x if t=='x' else y,tuple(-v for v in a),ax))
        g=[pw(v,p-2) for v in f]; chi=(-1)**(np.tensordot(K,np.indices((L,)*d),1)); w=(par==c)*chi
        U=[f[a[0]] if len(a)==1 else f[a[0]]*f[a[1]]%p for a in ups];D=[g[a[0]] if len(a)==1 else g[a[0]]*g[a[1]]%p for a in ups]; ix={a:i for i,a in enumerate(ups)}
        return np.stack([(U[ix[a]]*D[ix[b]]%p*w).sum(ax)%p for a,b in mon],1)
    for K in itertools.product((0,1),repeat=d):
        if sorted(K)!=list(K): continue
        A=obs(x,y,0,K); Bs=obs(xn,x,1,K); rA=rank(np.concatenate([A]))
        print(' d',d,'L',L,'K',K,'monomials',len(mon),'independent',rA,'kept with factor +1,-1:',[rA-rank((Bs-l*A)%p) for l in(1,-1)],flush=True)
search(1,8,[(0,),(2,)]); search(2,6,[(0,0),(1,1)]); search(2,6,[(0,0),(1,1),(1,-1)])
