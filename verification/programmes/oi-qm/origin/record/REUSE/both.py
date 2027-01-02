import itertools,random
import numpy as np
R=random.Random(8)
# D1
for q in(2,3):
    n=good=nl=0
    for F in itertools.product(range(q),repeat=q*q):
        n+=1;d={(F[l*q+(r+1)%q]-F[l*q+r])%q for l in range(q) for r in range(q)}|{(F[(l+1)%q*q+r]-F[l*q+r])%q for l in range(q) for r in range(q)}
        if len(d)==1:
            good+=1;a=next(iter(d));nl+=any((F[l*q+r]-F[0]-a*(l+r))%q for l in range(q) for r in range(q))
    print('D1 q',q,'rules',n,'mutual',good,'of them not linear (affine)',nl)
# D2
def f2(b,n,kind):
    B=lambda i:(b>>(i%n))&1;f=np.zeros_like(b)
    for i in range(n):
        g=B(i-1)^B(i+1)
        if kind=='tri':g=g^(B(i-2)&B(i-1))^(B(i-1)&B(i+1))^(B(i+1)&B(i+2))
        if kind=='tri0':g=(B(i-2)&B(i-1))^(B(i-1)&B(i+1))^(B(i+1)&B(i+2))
        if kind=='OI':g=B(i-1)^(B(i+1)|B(i+2))
        f|=g<<i
    return f
def mutual(n,kind):
    s=np.arange(2**n);f=f2(s,n,kind)
    for i in range(n):
        for j in range(n):
            if i!=j and np.any((((f2(s^(1<<j),n,kind)^f)>>i)&1)!=(((f2(s^(1<<i),n,kind)^f)>>j)&1)):return False
    return True
print('D2 mutual on ring 8: wave',mutual(8,'wave'),'; three-cell law',mutual(8,'tri'),'; CONTROL OI example',mutual(8,'OI'))
g=np.random.default_rng(2)
for N in(8,10,12,14,16):
    n=N//2;s=np.arange(2**N);a=s&(2**n-1);b=s>>n;o=[]
    for k in('wave','OI','tri','tri0','random'):
        P=g.permutation(2**N) if k=='random' else b|((a^f2(b,n,k))<<n)
        assert len(np.unique(P))==2**N
        W=(s>>n)&1;x=s.copy();out=[]
        L=min(14,N)
        for t in range(L+1):out.append(W[x]);x=P[x]
        pp=sum(out[l]<<l for l in range(L+1));c=np.bincount(pp,minlength=2**(L+1)).astype(float);h=1
        while h<len(c):c=c.reshape(-1,2*h);c=np.concatenate([c[:,:h]+c[:,h:],c[:,:h]-c[:,h:]],1).reshape(-1);h*=2
        par=np.abs(c[2**L:]).max()/2**N
        x=s.copy();first=None;cap=1000 if N<16 else 300
        for t in range(1,cap+1):
            x=P[x]
            if t>1 and abs(1-2*np.mean(W[x]!=W))>=.25:first=t;break
        o.append('%s %.2f/%s'%(k,par,first))
    print('D2 store N',N,'parity bias / first tick waiting gives 1/4:',' ; '.join(o),flush=True)
# D3: exact over all starts, q=2
def plan(kind,T=5,H=2):
    nb=2+H+T;s=np.arange(2**nb);bit=lambda i:((s>>i)&1).astype(np.int8)
    x=[bit(0)]+[0*bit(0) for _ in range(H)];p=[bit(1)]+[bit(2+i) for i in range(H)];w=[bit(2+H+t) for t in range(T)]
    hist=np.zeros_like(s);C=H+1
    for t in range(T):
        for _ in range(R.randrange(1,4)):
            r=R.random();i,j,k=R.sample(range(C),3)
            if r<.35:x[i]=x[i]^x[j];p[j]=p[j]^p[i]
            elif r<.7 or kind=='lin':x[i],p[i]=p[i],x[i]
            else:                    # S = x_i x_j x_k
                a,b,c=x[i],x[j],x[k];p[i]=p[i]^(b&c);p[j]=p[j]^(a&c);p[k]=p[k]^(a&b)
        i=R.randrange(C);hist|=x[i].astype(np.int64)<<t;p[i]=w[t]
    c=np.bincount(hist*4+(s&3),minlength=4*2**T).reshape(-1,4)
    return c.max(1).sum()/2**nb
for kind in('lin','cubic'):
    v=[plan(kind) for _ in range(6000)];print('D3',kind,'plans 6000: best chance to name both digits: max %.3f ; plans above 1/2: %d'%(max(v),sum(a>.5+1e-9 for a in v)))
# D4 ring 16 q=3
L=16;q=3
def stream(feed,T=60):
    u=[R.randrange(q) for _ in range(L)];v=[R.randrange(q) for _ in range(L)];o=[]
    for t in range(T):
        o.append(v[0]);w=[(v[i-1]+v[(i+1)%L]-u[i])%q for i in range(L)];u,v=v,w
        if R.random()<feed:v[L//2]=R.randrange(q)
    return o
# solve combination from clean streams
M=[stream(0,19) for _ in range(80)]
def solve(M,m):
    rows=[r[:m+1] for r in M];piv=[];A=[r[:] for r in rows];r=0
    for c in range(m+1):
        k=next((i for i in range(r,len(A)) if A[i][c]),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r];iv=pow(A[r][c],-1,q);A[r]=[x*iv%q for x in A[r]]
        for i in range(len(A)):
            if i!=r and A[i][c]:z=A[i][c];A[i]=[(x-z*y)%q for x,y in zip(A[i],A[r])]
        piv.append(c);r+=1
    if m in piv:return None
    co=[0]*m
    for i,c in enumerate(piv):co[c]=A[i][m]
    return co
m=next(m for m in range(1,19) if solve(M,m));co=solve(M,m)
for fd in(0,1/50,1/10,1):
    ok=tot=0
    for _ in range(300):
        o=stream(fd);
        for t in range(m+20,60):ok+=sum(a*b for a,b in zip(co,o[t-m:t]))%q==o[t];tot+=1
    print('D4 unknown digits fed per tick %.2f: next digit right %.3f (readings used %d, chance .333)'%(fd,ok/tot,m))
