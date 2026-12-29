import itertools,random
import numpy as np
R=random.Random(8)
def f3(b,n,c1,c2,quart):
    B=lambda i:(b>>(i%n))&1;f=np.zeros_like(b)
    for i in range(n):
        g=(B(i-2)&B(i-1))^(B(i-1)&B(i+1))^(B(i+1)&B(i+2))
        if c1:g=g^B(i-1)^B(i+1)
        if c2:g=g^B(i-2)^B(i+2)
        if quart:g=g^(B(i-3)&B(i-2)&B(i-1))^(B(i-2)&B(i-1)&B(i+1))^(B(i-1)&B(i+1)&B(i+2))^(B(i+1)&B(i+2)&B(i+3))
        f|=g<<i
    return f
print('E1 mutual, all variants, ring 8:',all(not np.any((((f3(S^(1<<j),8,*v)^f3(S,8,*v))>>i)&1)!=(((f3(S^(1<<i),8,*v)^f3(S,8,*v))>>j)&1)) for S in[np.arange(256)] for v in itertools.product((0,1),repeat=3) for i in range(8) for j in range(8) if i!=j))
for gap in(1,5):
  for N in(12,14,16,18):
    n=N//2;s=np.arange(2**N);a=s&(2**n-1);b=s>>n;o=[]
    for v in((1,0,0),(1,1,0),(0,1,0),(1,0,1),(1,1,1)):
        P=b|((a^f3(b,n,*v))<<n);Q=P.copy()
        for _ in range(gap-1):Q=P[Q]
        W=(s>>n)&1;x=s.copy();out=[];L=12
        for t in range(L+1):out.append(W[x]);x=Q[x]
        pp=sum(out[l]<<l for l in range(L+1));c=np.bincount(pp,minlength=2**(L+1)).astype(float);h=1
        while h<len(c):c=c.reshape(-1,2*h);c=np.concatenate([c[:,:h]+c[:,h:],c[:,:h]-c[:,h:]],1).reshape(-1);h*=2
        o.append('%s %.2f'%(v,np.abs(c[2**L:]).max()/2**N))
    print('E2 one contact every',gap,'ticks, N',N,'largest parity bias:',' ; '.join(o),flush=True)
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
for T,H,n in((7,2,1500),(6,3,1500)):
    v=[plan('cubic',T,H) for _ in range(n)];print('E3 cubic plans T',T,'helpers',H,n,': max %.3f above 1/2: %d'%(max(v),sum(a>.5+1e-9 for a in v)))
src=plan
def bad(T=5,H=2):
    nb=2+H+T;s=np.arange(2**nb);bit=lambda i:((s>>i)&1).astype(np.int8)
    x=[bit(0)]+[0*bit(0) for _ in range(H)];p=[bit(1)]+[bit(2+i) for i in range(H)];w=[bit(2+H+t) for t in range(T)];hist=np.zeros_like(s);C=H+1
    for t in range(T):
        for _ in range(R.randrange(1,4)):
            r=R.random();i,j,k=R.sample(range(C),3)
            if r<.35:x[i]=x[i]^x[j];p[j]=p[j]^p[i]
            elif r<.7:x[i],p[i]=p[i],x[i]
            else:p[i]=p[i]^(x[j]&x[k])
        i=R.randrange(C);hist|=x[i].astype(np.int64)<<t;p[i]=w[t]
    c=np.bincount(hist*4+(s&3),minlength=4*2**T).reshape(-1,4);return c.max(1).sum()/2**nb
v=[bad() for _ in range(6000)];print('E3 CONTROL three-cell gate without kick on the two readers: max %.3f above 1/2: %d'%(max(v),sum(a>.5+1e-9 for a in v)))
