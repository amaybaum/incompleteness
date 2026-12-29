import numpy as np, itertools, random
random.seed(1)
def rk(M,q):
    M=[list(map(int,r)) for r in M]; r=0
    if not M: return 0
    n=len(M[0])
    for c in range(n):
        p=next((i for i in range(r,len(M)) if M[i][c]%q),None)
        if p is None: continue
        M[r],M[p]=M[p],M[r]; iv=pow(M[r][c],-1,q); M[r]=[x*iv%q for x in M[r]]
        for i in range(len(M)):
            if i!=r and M[i][c]%q:
                f=M[i][c]; M[i]=[(a-f*b)%q for a,b in zip(M[i],M[r])]
        r+=1
        if r==len(M): break
    return r
def adj(L,d):
    N=L**d; A=np.zeros((N,N),int)
    for s in itertools.product(range(L),repeat=d):
        i=sum(s[k]*L**k for k in range(d))
        for k in range(d):
            for e in(1,-1):
                u=list(s);u[k]=(u[k]+e)%L; A[i,sum(u[k]*L**k for k in range(d))]+=1
    return A
def flow(A,q,T): # rows: cells; cols: p then c. returns list of (prev,cur)
    N=len(A); p=np.hstack([np.eye(N,dtype=int),np.zeros((N,N),int)]); c=np.hstack([np.zeros((N,N),int),np.eye(N,dtype=int)])
    out=[(p,c)]
    for t in range(T): p,c=c,(A@c-p)%q; out.append((p,c))
    return out
def unk(N,kind,q): # map giving values of quantities mod known: matrix Q with K = kernel
    Q=np.zeros((2*N,N),int)
    for i in range(N):
        k=kind if kind in'cps' else random.choice('cps')
        if k=='c': Q[i,i]=1            # p unknown
        elif k=='p': Q[N+i,i]=1
        else: Q[i,i]=1;Q[N+i,i]=-1     # p+c known
    return Q
print('(a) known quantities in box of width W, by t')
for d,L,Ws,T in((1,25,(1,2,3,5),7),(2,11,(1,2,3),4)):
  A=adj(L,d); N=L**d
  for q in(2,3,5):
    fl=flow(A,q,T)
    for kind in 'cpr':
      Q=unk(N,kind,q); row=[]
      for W in Ws:
        box=[sum((s[k]+3)*L**k for k in range(d)) for s in itertools.product(range(W),repeat=d)]
        r=[]
        for t in range(T+1):
          p,c=fl[t]; G=np.vstack([p[box],c[box]])@Q%q
          r.append(2*len(box)-rk(G,q))
        row.append((W,r))
      print('d',d,'q',q,'known',kind,row)
print('(b) memory about one cell C, ring 25, c known')
A=adj(25,1);N=25
def pull(p,c,idx): return np.array([p[i] if s==0 else c[i] for i,s in idx])
def held(C,R,Q,q): # dim of span(C) inside span(R)+K
    c=len(C); a=rk(R@Q%q,q) if len(R) else 0; b=rk(np.vstack([R,C])@Q%q,q); return c-(b-a)
for q in(2,3):
  fl=flow(A,q,8); Q=unk(N,'c',q)
  for t in range(1,8):
    p,c=fl[t]; C=pull(p,c,[(12,0),(12,1)]); res=[]
    for side in('both','right'):
      for r in range(1,12):
        cells=[12+j for j in range(1,r+1)]+([12-j for j in range(1,r+1)] if side=='both' else [])
        h=held(C,pull(p,c,[(i%N,s) for i in cells for s in(0,1)]),Q,q)
        if h==2: res.append((side,r)); break
      else: res.append((side,None,'best',h))
    bad=0;one=0;n=0
    for _ in range(60):
      cells=random.sample([i for i in range(N) if i!=12],random.choice((4,10,24)))
      rows=np.array([ (p[i]*random.randrange(q)+c[i]*random.choice([1,0]))%q for i in cells]); h=held(C,rows,Q,q); n+=1; bad+=h==2; one+=h==1
    print('q',q,'t',t,'full pair by two-slot memory',res,'| one record per cell: pair known',bad,'one value known',one,'of',n)
print('(c) new target, memory counted inside a reader; d=2 L=5 and ring 9, q=3')
def exc(L,d,q,t,full,trials):
  A=adj(L,d);N=L**d;fl=flow(A,q,t);p,c=fl[t]; tg=0
  Q=unk(N,'c',q); Q=np.hstack([Q,np.zeros((2*N,1),int)]); Q[N+tg,N]=1   # target both unknown
  if full: Q[full,:]=0
  T=np.zeros((2,2*N),int);T[0,tg]=1;T[1,N+tg]=1; mx=-9
  for _ in range(trials):
    cells=list(range(N)); random.shuffle(cells); m=random.randrange(1,N); 
    h=[held(T,pull(p,c,[(i,s) for i in R for s in(0,1)]),Q,q) for R in(cells[:m],cells[m:])]
    e=sum(h)-2; mx=max(mx,e); mn=e if _==0 else min(mn,e)
  return mn,mx
for t in range(1,5): print('t',t,'half-known',exc(9,1,3,t,0,60),exc(5,2,3,t,0,12),'one cell fully known',exc(9,1,3,t,1,60))
