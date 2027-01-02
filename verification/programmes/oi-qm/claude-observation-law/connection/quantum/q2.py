import numpy as np, itertools, random
random.seed(2); rng=np.random.default_rng(2)
def nb(L,d):
    N=L**d; out=[]
    for i in range(N):
        s=[(i//L**k)%L for k in range(d)]; l=[]
        for k in range(d):
            for e in(1,-1):
                u=s[:];u[k]=(u[k]+e)%L; l.append(sum(u[k2]*L**k2 for k2 in range(d)))
        out.append(l)
    return out
def step(law,p,c,n,q,d):
    if law=='R': F=sum(c[:,[l[j] for l in n]] for j in range(2*d))%q; return c,(F-p)%q
    if law=='R3': S=sum(c[:,[l[j] for l in n]] for j in range(2*d)); return c,((S+1)//3-p)%q
    if law=='W':
        s=lambda x:(x+q//2)%q-q//2
        S=sum(s(c[:,[l[j] for l in n]]) for j in range(2*d)); return c,np.where(S%d==0,(S//d-p)%q,p)
    if law=='L':
        g=np.add.outer(np.arange(4),np.arange(4))%4; g[0,2]=g[2,0]=0; g[1,2]=g[2,1]=1
        return c,(g[c[:,[l[1] for l in n]],c[:,[l[0] for l in n]]]-p)%4
def H(k): _,m=np.unique(k,return_counts=True); m=m/m.sum(); return -(m*np.log(m)).sum()
def run(law,L,d,q,T,known,nreg):
    N=L**d;n=nb(L,d); k=N+1; M=q**k
    dig=np.stack([(np.arange(M)//q**j)%q for j in range(k)],1).astype(np.int64)
    p=dig[:,:N].copy(); c=np.tile(np.array(known,dtype=np.int64),(M,1)); c[:,0]=dig[:,N]; pT=p[:,0].copy();cT=c[:,0].copy()
    h=rng.integers(1,2**62,size=(2,N)); lq=np.log(q)
    for t in range(1,T+1):
        p,c=step(law,p,c,n,q,d)
        assert len(np.unique((p*q**np.arange(N)).sum(1)*q**N+(c*q**np.arange(N)).sum(1)))==M   # reversible
        best=0;bl=None;tot=[]
        regs=[r for m in range(1,N) for r in itertools.combinations(range(N),m)]
        if len(regs)>nreg: regs=random.sample(regs,nreg)
        for A in regs:
            B=[i for i in range(N) if i not in A]; A=list(A)
            ka=(p[:,A]*h[0,A]+c[:,A]*h[1,A]).sum(1); kb=(p[:,B]*h[0,B]+c[:,B]*h[1,B]).sum(1)
            Ha,Hb=H(ka),H(kb)
            i1=lq+Ha-H(ka*1000003+cT); i2=lq+Hb-H(kb*1000003+pT)
            tot.append((i1+i2)/lq)
        # memory, one record per cell, next cell C != target
        frac=0;who=None;tries=0
        for _ in range(60):
            C=random.randrange(1,N); R=random.sample([i for i in range(N) if i!=C],random.randint(1,N-1)); s=[random.randint(0,1) for _ in R]
            km=sum((c if b else p)[:,i]*int(h[0,i]) for i,b in zip(R,s)); pr=p[:,C]*q+c[:,C]
            u,inv,cn=np.unique(km,return_inverse=True,return_counts=True)
            _,ix,cj=np.unique(inv*q*q+pr,return_index=True,return_counts=True)
            sure=np.zeros(len(u),bool); g=inv[ix]; sure[g[cj==cn[g]]]=True
            f=cn[sure].sum()/M; tries+=1
            if f>frac: frac=f;who=(C,list(zip(R,s)))
        print(law,'L',L,'d',d,'q',q,'t',t,'two-copy max %.4f'%max(tot),'over 1: %d of %d'%(sum(x>1+1e-9 for x in tot),len(tot)),'| pair of next cell certain: best share %.4f'%frac,flush=True)
z=lambda N:[0]*N
import sys
if sys.argv[1]=='a':
  for law,L,d,q in(('R',6,1,3),('R3',6,1,3),('L',6,1,4),('R',6,1,4)):
    for kn in(z(6),[random.randrange(q) for _ in range(6)]):
        print('known',kn); run(law,L,d,q,3,kn,62)
else:
  for law in('R','R3','W'):
    for kn in([random.randrange(3) for _ in range(9)],):
        print('known',kn); run(law,3,2,3,3,kn,12)
