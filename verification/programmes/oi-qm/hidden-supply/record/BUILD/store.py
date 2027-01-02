import sys, numpy as np, itertools, math
rg=np.random.default_rng(7)
def linear(N):                       # random invertible linear map on N bits, companion-like: random, as permutation table
    while True:
        M=rg.integers(0,2,(N,N)); A=M.copy()%2; r=0
        for c in range(N):
            i=[k for k in range(r,N) if A[k,c]]
            if not i: break
            A[[r,i[0]]]=A[[i[0],r]]
            for k in range(N):
                if k!=r and A[k,c]: A[k]^=A[r]
            r+=1
        if r==N: break
    s=np.arange(2**N); B=(s[:,None]>>np.arange(N))&1; return ((B@M.T)%2)@(1<<np.arange(N))
def shiftreg(N): s=np.arange(2**N); return (s>>1)|((s&1)<<(N-1))
w=sys.argv[1]
# window = lowest bit of the store. At the start window = p, the rest uniform.
def beam(N,R,kind,T,width,ng,stop=.5):
    """largest advantage |P(m|p=0)-P(m|p=1)| found; plans = one-to-one maps of (window,memory), chosen knowing the mixing"""
    K=2**R; S=2**N; A=2*K
    allg=list(itertools.permutations(range(A))) if R==1 else None
    D=np.zeros((1,S,K),np.float32); D[0,0::2,0]=1; D[0,1::2,0]=-1        # signed difference
    pf=None if kind=='rand' else {'fix':lambda:rg.permutation(S),'lin':lambda:linear(N),'shift':lambda:shiftreg(N)}[kind]()
    best=[]
    for t in range(1,T+1):
        pi=rg.permutation(S) if kind=='rand' else pf
        E=np.empty_like(D); E[:,pi]=D                                  # s -> pi(s)
        E=E.reshape(len(D),S//2,A)                                      # (rest),(window,memory)
        q=E.sum(1)                                                      # signed mass at each (window,memory)
        gs=allg if R==1 else [rg.permutation(A) for _ in range(ng)]+[np.arange(A)]
        if R==1: gs=[np.array(g) for g in gs]
        else:                                                           # add the greedy grouping: sort by signed mass into memory values
            pass
        sc=[]
        for gi,g in enumerate(gs):                                      # new index of old j is g[j]
            z=np.zeros((len(D),A),np.float32); z[:,g]=q; v=np.abs(z.reshape(len(D),2,K).sum(1)).sum(1)/S; sc.append(v)
        sc=np.array(sc); 
        if R>1:                                                         # greedy plan per member
            o=np.argsort(q,1); extra=[]
            for i in range(len(D)):
                g=np.empty(A,int)
                for k,j in enumerate(o[i]): g[j]=(k%2)*K+k//2
                extra.append(g)
        f=np.argsort(-sc.ravel(),kind='stable'); new=[];val=[];seen=set()
        cand=[(i%len(D),gs[i//len(D)]) for i in f[:width*3]]
        if R>1: cand=[(i,extra[i]) for i in range(len(D))]+cand
        for i,g in cand:
            z=np.empty((S//2,A),np.float32); z[:,g]=E[i]; v=np.abs(z.reshape(S//2,2,K).sum((0,1))).sum()/S
            key=(round(float(v),6),round(float((z[:3]*np.arange(1,A+1)).sum()),3),i if N<4 else 0)
            if key in seen: continue
            seen.add(key); new.append(z.reshape(S,K)); val.append(v)
            if len(new)>=width: break
        D=np.array(new); best.append(float(max(val)))
        if best[-1]>=stop: return t,best
    return None,best
if w=='diary':                        # full diary: gentle look at the window every step; H(p | outputs)
    for kind in ('shift','lin','fix','rand'):
        out=[]
        for N in (4,6,8,10,12,14):
            ts=[]
            for rep in range(5):
                S=2**N; s0=np.arange(S); s=s0.copy(); h=np.zeros(S,object) if False else np.zeros(S,np.int64)
                pf={'shift':lambda:shiftreg(N),'lin':lambda:linear(N),'fix':lambda:rg.permutation(S),'rand':lambda:None}[kind](); t=0
                while t<60:
                    pi=rg.permutation(S) if kind=='rand' else pf
                    s=pi[s]; t+=1; h=h*2+(s&1); _,h=np.unique(h,return_inverse=True)
                    c=np.zeros((h.max()+1,2)); np.add.at(c,(h,s0&1),1); q=c/c.sum(1,keepdims=True); H=-(np.where(q>0,q*np.log2(np.where(q>0,q,1)),0)).sum(1)@c.sum(1)/S
                    if H<.5: break
                ts.append(t)
            out.append((N,ts))
        print('E1 full diary,',kind,': readings until H(p|diary)<1/2 bit (60 = not reached):',out,flush=True)
if w=='beam':
    kinds=sys.argv[2].split(','); R=int(sys.argv[3]); Ns=[int(x) for x in sys.argv[4].split(',')]; T=int(sys.argv[5]); W=int(sys.argv[6]); reps=int(sys.argv[7])
    for kind in kinds:
        for N in Ns:
            r=[beam(N,R,kind,T,W,40,float(sys.argv[8])) for _ in range(reps)]
            print('E2/E3 memory',R,'bit, mixing',kind,'N',N,': steps until advantage',sys.argv[8],':',[x[0] for x in r],' advantage at step 4,8,16,32:',[[round(x[1][k-1],2) if len(x[1])>=k else '-' for k in (4,8,16,32,64,128)] for x in r][:2],flush=True)
if w=='flush':
    for kind in ('shift','lin','fix','rand'):
        for N in (6,8,10,12,14):
            S=2**N; pf={'shift':lambda:shiftreg(N),'lin':lambda:linear(N),'fix':lambda:rg.permutation(S),'rand':lambda:None}[kind](); P=np.ones(S)/S; out=[];half=None;t=0; lim=3*S if N<=12 else S
            while t<lim:
                pi=rg.permutation(S) if kind=='rand' else pf
                Q=np.empty(S); Q[pi]=P; P=np.zeros(S); P[0::2]=Q[0::2]+Q[1::2]; t+=1      # output thrown away, a clean 0 put in
                if t in (N,4*N) or t%max(1,S//64)==0 or t<=N:
                    z=P[P>0]; H=-(z*np.log2(z)).sum()
                    if t in(N,4*N): out.append((t,round(H,1)))
                    if half is None and H<N/2: half=t
                    if half and t>4*N: break
            print('E4 pouring clean digits in, mixing',kind,'N',N,': hidden bits left after (steps, bits)',out,'; below N/2 after',half,'steps',flush=True)
if w=='honest':
    sys.path.insert(0,'$ROUND/N7/BUILD'); import law as L, random
    r=random.Random(3); q=3; bad=0; tot=0; clean=0; cyc=0
    for N,runs,C in ((1,20,400),(6,20,400)):
        for _ in range(runs):
            z=r.choice(L.contents()); B=[L.Pair(z[2*j],z[2*j+1]) for j in range(5)]; X=sum(z[0::2])%3;P=sum(z[1::2])%3
            pi=rg.permutation(3**N); s=r.randrange(3**N); a=L.Pair(0,r.randrange(3))
            for c in range(C):
                j=r.randrange(5); u,v=r.choice([(i,k) for i in range(3) for k in range(3)]); B[j].x=(B[j].x+u)%3; B[j].p=(B[j].p+v)%3; f=[]
                for k in range(4):
                    for i in range(5): g=L.G[k][i]; L.gate(a,B[i],-g[1]%3,g[0])
                    s=int(pi[s]); f.append(a.x); w0=s%3; s+=a.p-w0; a.p=w0; a.x=0; clean+=1     # x -> clean fact digit, p <-> window
                if tuple(f) in L.TAB: j,u,v=L.TAB[tuple(f)]; B[j].x=(B[j].x-u)%3; B[j].p=(B[j].p-v)%3
                cyc+=1
            bad+=(sum(b.x for b in B)%3!=X)+(sum(b.p for b in B)%3!=P); tot+=2
        print('E5 honest, store of',N,'digits, no counters:',runs,'blocks x',C,'repairs: wrong',bad,'of',tot,'; clean digits used per repair',clean/cyc)
