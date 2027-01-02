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
def run(L,T,mode,seen=(0,),SG=1):
    K=T*len(seen);D=2*L+2*K           # coordinates: u_0..u_L-1, v_0..v_L-1, then per diary cell (x,p)
    S=np.eye(D,dtype=np.int64)          # rows = current value of each coordinate as form of the start
    A=np.zeros((L,L),int)
    for i in range(L): A[i,(i+1)%L]=A[i,(i-1)%L]=1
    W=np.zeros((D,D),int)               # pairing: u_i with v_i, x_k with p_k
    for i in range(L): W[i,L+i]=1;W[L+i,i]=-1
    for k in range(K): W[2*L+2*k,2*L+2*k+1]=1;W[2*L+2*k+1,2*L+2*k]=-1
    known=[S[2*L+2*k] for k in range(K)]  # diary x start known (0)
    if mode=="clean": known+=[S[2*L+2*k+1] for k in range(K)]
    k=0;keepok=True
    for t in range(T):
        for i in seen:
            if mode=="external": known.append(S[L+i].copy())
            else:
                xk,pk=2*L+2*k,2*L+2*k+1
                # gate: x_k += v_i ; u_i -= p_k  (pairing-keeping transvection)
                S[xk]=(S[xk]+S[L+i])%q;S[i]=(S[i]+SG*S[pk])%q
                known.append(S[xk].copy());k+=1
        u,v=S[:L].copy(),S[L:2*L].copy();S[:L]=v;S[L:2*L]=(A@v-u)%q
        keepok&=((S@W@S.T-W)%q==0).all()
    Kn=np.array(known)%q
    site=rank(Kn)-rank(Kn[:,2*L:]) if True else 0  # dim of known forms that depend on site digits only
    # exact: dim(Kn ∩ site space) = rank(Kn) - rank(projection of Kn on diary coords)
    iso=((Kn@W@Kn.T)%q==0).all()
    return site,iso,keepok,rank(Kn),rank(Kn[:,2*L:])

for SG in (1,-1): print("sign",SG,run(6,12,"inworld",SG=SG),run(6,12,"clean",SG=SG))
