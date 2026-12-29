import numpy as np
q=3
def rank(M):
    M=M.copy()%q;r=0
    for c in range(M.shape[1]):
        p=[i for i in range(r,len(M)) if M[i,c]]
        if not p: continue
        M[[r,p[0]]]=M[[p[0],r]];M[r]=M[r]*pow(int(M[r,c]),-1,q)%q
        for i in range(len(M)):
            if i!=r and M[i,c]: M[i]=(M[i]-M[i,c]*M[r])%q
        r+=1
    return r
def run(L,T,mode,seen=(0,)):
    K=T*len(seen);D=2*L+2*K           # coordinates: u_0..u_L-1, v_0..v_L-1, then per diary cell (x,p)
    S=np.eye(D,dtype=np.int64)          # rows = current value of each coordinate as form of the start
    A=np.zeros((L,L),int)
    for i in range(L): A[i,(i+1)%L]=A[i,(i-1)%L]=1
    W=np.zeros((D,D),int)               # pairing: u_i with v_i, x_k with p_k
    for i in range(L): W[i,L+i]=1;W[L+i,i]=-1
    for k in range(K): W[2*L+2*k,2*L+2*k+1]=1;W[2*L+2*k+1,2*L+2*k]=-1
    known=[S[2*L+2*k].copy() for k in range(K)]  # diary x start known (0)
    if mode=="clean": known+=[S[2*L+2*k+1].copy() for k in range(K)]
    k=0;keepok=True
    for t in range(T):
        for i in seen:
            if mode=="external": known.append(S[L+i].copy())
            else:
                xk,pk=2*L+2*k,2*L+2*k+1
                # gate: x_k += v_i ; u_i -= p_k  (pairing-keeping transvection)
                S[xk]=(S[xk]+S[L+i])%q;S[i]=(S[i]+S[pk])%q
                known.append(S[xk].copy());k+=1
        u,v=S[:L].copy(),S[L:2*L].copy();S[:L]=v;S[L:2*L]=(A@v-u)%q
        keepok&=((S@W@S.T-W)%q==0).all()
    known=known[K:] if mode!='clean' else known[K:]+[e for e in known[K:2*K]]
    Kn=np.array(known)%q
    keep=[c for c in range(D) if not (c>=2*L and (c-2*L)%2==0)]
    Kn=Kn[:,keep];Wk=W[np.ix_(keep,keep)]
    site=rank(Kn)-rank(Kn[:,2*L:])  # dim of known forms that depend on site digits only
    # exact: dim(Kn ∩ site space) = rank(Kn) - rank(projection of Kn on diary coords)
    iso='-'
    return site,iso,keepok
for L in (6,8,12):
    print("ring",L,"T=2L: site digits known (of",2*L,"), known forms pair to zero?, law+gates keep pairing:",
          "external",run(L,2*L,"external")[:1],"| in-world",run(L,2*L,"inworld"),"| CONTROL clean diary",run(L,2*L,"clean")[:2],
          "| in-world, 3 sites seen",run(L,2*L,"inworld",(0,1,L//2))[:2])
