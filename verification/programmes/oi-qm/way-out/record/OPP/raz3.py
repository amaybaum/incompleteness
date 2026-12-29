import numpy as np
g=np.random.default_rng(5)
def kernel(A):  # nonzero c with c.A = 0 over GF(2), rows of A
    m,n=A.shape;M=np.concatenate([A%2,np.eye(m,dtype=np.int64)],1);r=0
    for c in range(n):
        p=[i for i in range(r,m) if M[i,c]]
        if not p: continue
        M[[r,p[0]]]=M[[p[0],r]]
        for i in range(m):
            if i!=r and M[i,c]: M[i]^=M[r]
        r+=1
    return M[r][n:] if r<m else None
def trial(N,mode,K=0,uses=None):
    P=g.integers(0,2,N);uses=uses or 4*N
    if mode=="recycle": base=g.integers(0,2,(K,N));A=np.array([base[t%K] for t in range(uses)])
    elif mode=="weight1": A=np.eye(N,dtype=np.int64)[g.integers(0,N,uses)]
    else: A=g.integers(0,2,(uses,N))
    b=A@P%2;right=[]
    if mode=="recycle":
        mem=np.zeros(K,int)                      # K bits: last K kicks
        for t in range(uses):
            guess=mem[t%K] if t>=K else g.integers(2);right.append(guess==b[t]);mem[t%K]=b[t]
    if mode in("lookahead","blind"):
        T=N+9
        c=None
        if mode=="lookahead":
            k=kernel(np.concatenate([A[:T-1],A[T-1:T]]))
            # need c_T=1: search the kernel by adding the target row last: use elimination on the earlier rows only
            M=A[:T-1].T.copy()%2;y=A[T-1].copy()%2;Aug=np.concatenate([M,y[:,None]],1);n=T-1;piv=[];r=0
            for col in range(n):
                p=[i for i in range(r,N) if Aug[i,col]]
                if not p: continue
                Aug[[r,p[0]]]=Aug[[p[0],r]]
                for i in range(N):
                    if i!=r and Aug[i,col]: Aug[i]^=Aug[r]
                piv.append(col);r+=1
            if not Aug[r:,n].any():
                c=np.zeros(T,int);c[T-1]=1
                for i,col in enumerate(piv): c[col]=Aug[i,n]
        if c is None: c=g.integers(0,2,T) if mode=="blind" else np.zeros(T,int)
        acc=0
        for t in range(T-1): acc^=c[t]&b[t]       # one running bit
        right=[(acc==b[T-1]) if c[T-1] else g.integers(2)==b[T-1]]
    if mode in("weight1","uniformN"):
        know=np.full(N,-1);stored=None          # N bits (weight 1: one bit per position; uniform: one stored equation of N+1 bits, rounded)
        for t in range(uses):
            a=A[t]
            if mode=="weight1":
                j=int(a.argmax());guess=know[j] if know[j]>=0 else g.integers(2);know[j]=b[t]
            else:
                guess=stored[1] if stored is not None and (stored[0]==a).all() else g.integers(2);stored=(a,b[t])
            right.append(guess==b[t])
    return np.array(right,float)
for N in (16,24,32):
    r=np.mean([trial(N,"recycle",K=N)[N:] for _ in range(50)]);f=np.mean([trial(N,"fresh_recycle_control",K=N) if False else trial(N,"blind") for _ in range(400)])
    la=np.mean([trial(N,"lookahead") for _ in range(400)]);bl=np.mean([trial(N,"blind") for _ in range(400)])
    w=np.array([trial(N,"weight1",uses=int(3*N*np.log(N))) for _ in range(50)]);u=np.array([trial(N,"uniformN",uses=int(3*N*np.log(N))) for _ in range(50)])
    L=w.shape[1]
    print(f"N {N}: recycled a, period N, memory N bits: right after use N {r:.3f} | look-ahead, 1 bit: {la:.3f} control blind coefficients {bl:.3f} | weight-1 a, N bits: right in last third {w[:,2*L//3:].mean():.3f}, control uniform a {u[:,2*L//3:].mean():.3f}")
# recycle control: fresh a with the same K-bit attacker
fr=[]
for _ in range(50):
    N=24;P=g.integers(0,2,N);A=g.integers(0,2,(4*N,N));b=A@P%2;mem=np.zeros(N,int);ok=[]
    for t in range(4*N):
        guess=mem[t%N];ok.append(guess==b[t]) if t>=N else None;mem[t%N]=b[t]
    fr.append(np.mean(ok))
print("control fresh a, same N-bit attacker (N=24):",round(float(np.mean(fr)),3))
# Q5 masked return: kick a.P, waste (a+a').P, a and a' public; attacker with ONE stored equation
ok=[]
for _ in range(200):
    N=24;P=g.integers(0,2,N);st=None
    for t in range(4*N):
        a=g.integers(0,2,N);a2=g.integers(0,2,N);k=a@P%2
        guess=st[1] if st is not None and (st[0]==a).all() else g.integers(2);ok.append(guess==k)
        st=((a+a2)%2,((a+a2)%2)@P%2)
print("masked waste, one stored equation, N=24: kick right",round(float(np.mean(ok)),3))
# Q4 helper caught between kick and second pass
N=24;P=g.integers(0,2,N);a=g.integers(0,2,N);p0=1;ph=(p0+a@P)%2
print("helper caught before the second pass: kick digit right:", ph==(p0+a@P)%2, "| control after the second pass with a' hidden from catcher: right in",np.mean([((p0+a@P+g.integers(0,2,N)@P)%2)==(p0+a@P)%2 for _ in range(400)]))
