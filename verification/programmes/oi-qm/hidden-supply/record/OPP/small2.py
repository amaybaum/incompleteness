import numpy as np,sys,time
rng=np.random.default_rng(1)
def bit(s,i,N): return (s>>(i%N))&1
def make(kind,N):
    s=np.arange(2**N,dtype=np.int64)
    if kind=="LIN":
        new=(s&1)^bit(s,1,N)^bit(s,3,N)^bit(s,N-2,N); return (s>>1)|(new<<(N-1))
    if kind=="NLF":
        new=(s&1)^(bit(s,2,N)&bit(s,N//2,N))^bit(s,1,N); return (s>>1)|(new<<(N-1))
    if kind=="TOF":
        x=s.copy()
        for par in (0,1):
            for i in range(par,N,2):
                if i==N-1 and N%2: continue
                t=(bit(x,i-1,N)&bit(x,i+1,N))^bit(x,i+1,N); x=x^(t<<i)
        return ((x>>1)|((x&1)<<(N-1)))
    if kind=="CA2":
        n=N//2;a=s&(2**n-1);b=s>>n;f=np.zeros_like(s)
        for i in range(n): f|=((bit(b,i-1,n)^(bit(b,i,n)|bit(b,i+1,n)))<<i)
        return b|((a^f)<<n)
    if kind=="RAND": return rng.permutation(2**N)
def check(P): assert len(np.unique(P))==len(P)
def ent(p):
    nz=p[p>0];return -(nz*np.log2(nz)).sum()
def pour(P,N,cap,plan="g"):
    p=np.full(2**N,2.0**-N);out=None;r=np.random.default_rng(7)
    for t in range(1,cap+1):
        c=p.reshape(-1,2).copy();c[:,0]+=c[:,1];c[:,1]=0;c=c.reshape(-1)
        if plan=="r" and r.random()<.5 or plan=="g" and ent(p)-ent(c)>0.05 or plan=="a": p=c
        q=np.zeros_like(p);q[P]=p;p=q                               # stir
        g=max(p[0::2].sum(),p[1::2].sum());nz=p[p>0];H=-(nz*np.log2(nz)).sum()
        if g>=0.9 and out is None: out=(t,round(H,2))
        if H<0.5: return out,t
    return out,None
def outputs(P,N,L):
    s=np.arange(2**N);W=np.zeros((L,2**N),dtype=np.int64)
    for t in range(L): s=P[s];W[t]=s&1
    return W
def walsh(c):
    c=c.astype(float);h=1
    while h<len(c):
        c=c.reshape(-1,2*h);a=c[:,:h].copy();b=c[:,h:].copy();c[:,:h]=a+b;c[:,h:]=a-b;c=c.reshape(-1);h*=2
    return c
def parity(W,N,L,T):
    # best parity bias with w_T in it, over the previous L outputs (window L, 1 digit of memory + clock); and weight 2,3 only
    pat=np.zeros(2**N,dtype=np.int64)
    for k in range(L+1): pat|=W[T-L+k]<<k
    c=np.bincount(pat,minlength=2**(L+1));w=walsh(c)/2**N;idx=np.arange(len(w))
    m=(idx>>L)&1==1;wt=np.array([bin(i).count("1") for i in idx])
    best=np.abs(w[m]).max();b23=np.abs(w[m&(wt<=3)]).max()
    return best,b23
def first_dep(W,N,L):
    for l in range(1,L+1):
        pat=np.zeros(2**N,dtype=np.int64)
        for k in range(l): pat|=W[k]<<k
        c=np.bincount(pat);c=c[c>0]/2**N;H=-(c*np.log2(c)).sum()
        if H<l-1e-9: return l
mode=sys.argv[1]
kinds=["LIN","NLF","TOF","CA2","RAND"]
if mode=="pour":
    for N in [int(a) for a in sys.argv[2:]]:
        row=[]
        for k in kinds:
            P=make(k,N);check(P);row.append((k,"g",pour(P,N,3000 if N<=12 else 600),"r",pour(P,N,3000 if N<=12 else 600,"r")))
        print("pour N",N,row,flush=True)
if mode=="pass":
    for N in [int(a) for a in sys.argv[2:]]:
        row=[]
        for k in kinds:
            P=make(k,N);W=outputs(P,N,3*N);L=min(14,N+2)
            bs=[parity(W,N,L,T) for T in range(L,3*N)]
            row.append((k,"dep at",first_dep(W,N,N+2),"best parity %.3f wt<=3 %.3f"%(max(b[0] for b in bs),max(b[1] for b in bs))))
        print("pass N",N,"window",L,row,flush=True)
