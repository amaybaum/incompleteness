import sys, itertools; sys.argv=[sys.argv[0],'none']+sys.argv[1:]
from stream import *
w=sys.argv[2]
sg=lambda x,p: int((synd(np.array([x]),np.array([p]))@W3)[0])
def hook(k,c3,c4,de):      # stream cell's p changed by de before the last two contacts
    x=np.zeros(5,int);p=x.copy()
    for j in (c3,c4): x[j]=G[k,j,0]*de%3; p[j]=-(-G[k,j,1])*de%3
    return x,p
single={sg(np.eye(5,dtype=int)[j]*a,np.eye(5,dtype=int)[j]*b) for j in range(5) for a in range(3) for b in range(3)}
cells=[[j for j in range(5) if G[k,j].any()] for k in range(4)]
splits=[[ (o[0],o[1],o[2],o[3]) for o in itertools.permutations(cells[k]) if o[0]<o[1] and o[2]<o[3]] for k in range(4)]
good=[]
for ch in itertools.product(*splits):
    ss=[sg(*hook(k,ch[k][2],ch[k][3],d)) for k in range(4) for d in (1,2)]
    if not (set(ss)&single) and len(set(ss))==8: good.append(ch)
bad_order=next(ch for ch in itertools.product(*splits) if any(sg(*hook(k,ch[k][2],ch[k][3],1)) in single for k in range(4)))
ORD=good[0] if good else None
FX=np.zeros((81,5),int);FP=np.zeros((81,5),int);KN=np.zeros(81,bool);KN[0]=True
OX=FX.copy();OP=FP.copy()
for i in range(81):
    if TJ[i]>=0: FX[i,TJ[i]]=TA[i];FP[i,TJ[i]]=TB[i];KN[i]=True
OX[:]=FX;OP[:]=FP
def build(order):
    X,Q,K=OX.copy(),OP.copy(),KN.copy()
    for k in range(4):
        for d in (1,2):
            x,p=hook(k,order[k][2],order[k][3],d); s=sg(x,p)
            if not K[s]: X[s]=x;Q[s]=p;K[s]=True
    for a,b in itertools.combinations(range(5),2):
        for v in itertools.product(range(3),repeat=4):
            x=np.zeros(5,int);p=x.copy();x[a],p[a],x[b],p[b]=v;s=sg(x,p)
            if not K[s]: X[s]=x;Q[s]=p;K[s]=True
    assert K.all(); return X,Q
class Dev:
    def __init__(s,B,order,tab,agree=True,d=0,m=1): s.x=np.zeros((B,5),int);s.p=s.x.copy();s.B=B;s.o=order;s.T=tab;s.ag=agree;s.d=d;s.m=m;s.cur=np.zeros((B,4*m),int);s.prev=s.cur.copy()
    def cycle(s,noise):
        B=s.B;t=0
        for r in range(4*s.m):
            k=r%4; ax=np.zeros(B,int)
            if s.d: h=rg.random(B)<s.d; ax[h]=rg.integers(0,3,h.sum())
            ap=np.zeros(B,int); A=[ax,ap]
            for c in range(4):
                j=s.o[k][c]; al,be=-G[k,j,1],G[k,j,0]
                A[0]=(A[0]+al*s.x[:,j]+be*s.p[:,j])%3; s.x[:,j]=(s.x[:,j]+be*A[1])%3; s.p[:,j]=(s.p[:,j]-al*A[1])%3
                noise(s,A,t); t+=1
            s.cur[:,r]=A[0]; A[0]=np.zeros(B,int); noise(s,A,t); t+=1      # exchange with the register; the cell is closed
        i,q=s.sign(s.cur),s.sign(s.prev); on=(i>0)&((i==q) if s.ag else True); i=np.where(on,i,0)
        s.x=(s.x-s.T[0][i])%3; s.p=(s.p-s.T[1][i])%3; s.prev=np.where(on[:,None],0,s.cur); s.cur=np.zeros_like(s.cur)
    def sign(s,R):
        R=R.reshape(s.B,s.m,4); return (R[:,0] if s.m==1 else np.stack([(R==v).sum(1) for v in range(3)],2).argmax(2))@W3
    def dead(s):
        i=synd(s.x,s.p)@W3; x=s.x-s.T[0][i];p=s.p-s.T[1][i]; return (x.sum(1)%3!=0)|(p.sum(1)%3!=0)|((synd(x,p)@W3)!=0)
def faults(m): return [(t,'block',j,a,b) for t in range(20*m) for j in range(5) for a in range(3) for b in range(3) if a or b]+[(t,'stream',0,a,b) for t in range(20*m) if t%5<4 for a in range(3) for b in range(3) if a or b]+[(t,'register',j,a,0) for t in range(20*m) for j in range(8*m) for a in (1,2)]
def all_single(name,order,tab,agree=True,m=1):
    F=faults(m); D=Dev(len(F),order,tab,agree,m=m)
    def nz(s,A,t):
        for i,(u,wh,j,a,b) in by.get(t,()):
            if wh=='block': s.x[i,j]=(s.x[i,j]+a)%3;s.p[i,j]=(s.p[i,j]+b)%3
            elif wh=='stream': A[0][i]=(A[0][i]+a)%3;A[1][i]=(A[1][i]+b)%3
            else: R=s.cur if j<4*m else s.prev; R[i,j%(4*m)]=(R[i,j%(4*m)]+a)%3
    by={}
    for i,f in enumerate(F): by.setdefault(f[0],[]).append((i,f))
    D.cycle(nz)
    for _ in range(4): D.cycle(lambda *a:None)
    L=D.dead(); left=(synd(D.x,D.p)@W3!=0)|D.prev.any(1); K=[F[i] for i in np.nonzero(L|left)[0]]
    c={}
    for f in K: c.setdefault((f[1],'after contact %d'%(f[0]%5+1) if f[0]%5<4 else 'exchange'),[]).append(f)
    print(f'{name}: ALL {len(F)} single faults: kill or stay {len(K)};',{k:(len(v),'p change always' if all(f[4] for f in v) else '','checks',sorted({f[0]//5%4+1 for f in v})) for k,v in c.items()},flush=True)
def life(name,order,tab,e,B,cy,agree=True,d=0,m=1):
    D=Dev(B,order,tab,agree,d,m); loss=0
    def nz(s,A,t):
        n=rg.binomial(6*B,e)
        if n:
            f=rg.choice(6*B,n,replace=False);v=rg.integers(1,9,n);r,j=f//6,f%6;b=j<5
            s.x[r[b],j[b]]=(s.x[r[b],j[b]]+v[b]%3)%3;s.p[r[b],j[b]]=(s.p[r[b],j[b]]+v[b]//3)%3
            if t%5<4: A[0][r[~b]]=(A[0][r[~b]]+v[~b]%3)%3;A[1][r[~b]]=(A[1][r[~b]]+v[~b]//3)%3
        M=8*m*B;n=rg.binomial(M,e)
        if n:
            f=rg.choice(M,n,replace=False);v=rg.integers(1,3,n);r,j=f//(8*m),f%(8*m)
            for R,q in ((s.cur,j<4*m),(s.prev,j>=4*m)): R[r[q],j[q]%(4*m)]=(R[r[q],j[q]%(4*m)]+v[q])%3
    for c in range(cy):
        D.cycle(nz); L=D.dead(); l=L.sum()
        if l: loss+=l; D.x[L]=0;D.p[L]=0;D.prev[L]=0
    T=B*cy*20*m/max(loss,1); print(f'{name} e={e:g} d={d} m={m}: losses {loss}, life {T:.0f} ticks, life*e {T*e:.2f}, life*e^2 {T*e*e:.5f}',flush=True)
new=build(ORD) if ORD else None
if w=='one':
    print('orders of contact:',np.prod([len(s) for s in splits]),'; orders whose 8 two-cell errors all have own signs:',len(good),'; used',ORD)
    all_single('OLD look-up',ORD,(OX,OP)); all_single('NEW look-up',ORD,new); all_single('NEW look-up, 3 readings per check',ORD,new,m=3)
    all_single('CONTROL new look-up, bad order',bad_order,build(bad_order)); all_single('CONTROL new look-up, no agreement',ORD,new,agree=False)
if w=='life':
    for e,B,cy in ((3e-3,4000,50),(1e-3,4000,150),(3e-4,8000,300),(1e-4,16000,450)): life('NEW',ORD,new,e,B,cy)
if w=='ctl':
    for e,B,cy in ((3e-3,4000,30),(1e-3,4000,50),(3e-4,8000,60),(1e-4,8000,120)): life('CONTROL old look-up',ORD,(OX,OP),e,B,cy)
if w=='pair':      # two faults: first in cycle 0, second in cycle g; share that kills -> exact form of the e^2 coefficient
    B=120000; N1=20*5+16+160; ks=[]
    loc=[(t,0,j) for t in range(20) for j in range(5)]+[(t,1,0) for t in range(20) if t%5<4]+[(t,2,j) for t in range(20) for j in range(8)]; loc=np.array(loc); assert len(loc)==N1
    for g in range(6):
        D=Dev(B,ORD,new); f=[loc[rg.integers(0,N1,B)] for _ in (0,1)]; v=[rg.integers(1,9,B) for _ in (0,1)]
        def mk(act):
            def nz(s,A,t):
                for q in act:
                    L=f[q];z=v[q]; r=np.nonzero((L[:,0]==t)&(L[:,1]==0))[0]; j=L[r,2]; s.x[r,j]=(s.x[r,j]+z[r]%3)%3; s.p[r,j]=(s.p[r,j]+z[r]//3)%3
                    r=np.nonzero((L[:,0]==t)&(L[:,1]==1))[0]; A[0][r]=(A[0][r]+z[r]%3)%3;A[1][r]=(A[1][r]+z[r]//3)%3
                    r=np.nonzero((L[:,0]==t)&(L[:,1]==2))[0]; j=L[r,2]; a=z[r]%2+1
                    for R,o in ((s.cur,j<4),(s.prev,j>=4)): R[r[o],j[o]%4]=(R[r[o],j[o]%4]+a[o])%3
            return nz
        for c in range(g+5): D.cycle(mk([q for q,cc in ((0,0),(1,g)) if cc==c]))
        ks.append(D.dead().mean())
    rate=N1**2*(ks[0]/2+sum(ks[1:])); print('share of random fault pairs that kill, second fault 0..5 cycles later:',[round(float(k),5) for k in ks],'; so life*e^2 ->',round(20/rate,5),'for e -> 0')
if w=='cool':
    for e,B,cy in ((1e-3,4000,40),(3e-4,4000,100),(1e-4,4000,250)): life('NEW, 10% spoilt cells',ORD,new,e,B,cy,d=.1,m=3)
