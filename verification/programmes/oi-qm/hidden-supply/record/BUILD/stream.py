import sys, math, numpy as np
sys.path.insert(0,'$ROUND/N7/BUILD'); import law as L
G=np.array(L.G); TJ=np.full(81,-1); TA=np.zeros(81,int); TB=np.zeros(81,int)
for s,(j,a,b) in L.TAB.items(): i=s[0]+3*s[1]+9*s[2]+27*s[3]; TJ[i],TA[i],TB[i]=j,a,b
rg=np.random.default_rng(5); W3=np.array([1,3,9,27])
CX=G[:,:,0]; CZ=G[:,:,1]     # S_k = sum gx*p - gz*x
def synd(x,p): return (p@CX.T-x@CZ.T)%3
def fix(x,p,i,on):
    j=TJ[i]; r=np.nonzero(on&(j>=0))[0]; x[r,j[r]]=(x[r,j[r]]-TA[i[r]])%3; p[r,j[r]]=(p[r,j[r]]-TB[i[r]])%3
def dead(x,p):
    x=x.copy();p=p.copy(); fix(x,p,synd(x,p)@W3,np.ones(len(x),bool)); return (x.sum(1)%3!=0)|(p.sum(1)%3!=0)
def life(e,d,m,B,cycles,agree=True,repair=True):
    """errors only; one reading per tick; returns losses, run-ticks (a lost block is replaced by a fresh one)"""
    x=np.zeros((B,5),np.int64);p=x.copy();prev=np.zeros(B,int);loss=0
    for c in range(cycles):
        cnt=np.zeros((B,4,3),np.int16)
        for t in range(4*m):
            n=rg.binomial(5*B,e)
            if n:
                f=rg.choice(5*B,n,replace=False); w=rg.integers(1,9,n); x[f//5,f%5]=(x[f//5,f%5]+w%3)%3; p[f//5,f%5]=(p[f//5,f%5]+w//3)%3
            k=t%4; s=(p@CX[k]-x@CZ[k])%3; nz=rg.binomial(B,d)
            if nz: h=rg.choice(B,nz,replace=False); s[h]=rg.integers(0,3,nz)
            cnt[np.arange(B),k,s]+=1
        i=cnt.argmax(2)@W3
        if repair:
            on=(i==prev) if agree else np.ones(B,bool); on&=i>0; fix(x,p,i,on); prev=np.where(on,0,i)
        D=dead(x,p); l=D.sum(); loss+=l
        if l: x[D]=0;p[D]=0;prev[D]=0
    return loss,B*cycles*4*m
def h(d): a=1-2*d/3; b=d/3; return -(a*math.log(a)+(2*b*math.log(b) if b>0 else 0))/math.log(3)
def show(name,e,d,m,B,cy,**k):
    l,T=life(e,d,m,B,cy,**k); T1=T/max(l,1); print(f'{name} e={e:g} d={d:g} m={m}: losses {l}, life {T1:.0f} ticks; bare cell {1/e if e else 0:.0f}; life*e^2 {T1*e*e:.4f}; order used per tick {1-h(d):.3f}',flush=True)
w=sys.argv[1]
if w=='real':     # real digits with kicks against the error bookkeeping
    bad=0;n=0;lost=0
    for run in range(60):
        z=np.array(L.contents()[rg.integers(729)]); X=z[0::2].copy();P=z[1::2].copy(); x=np.zeros((1,5),int);p=x.copy();U=(X.sum()%3,P.sum()%3)
        for t in range(400):
            if rg.random()<.05: j=rg.integers(5);a,b=rg.integers(0,3,2); X[j]=(X[j]+a)%3;P[j]=(P[j]+b)%3;x[0,j]=(x[0,j]+a)%3;p[0,j]=(p[0,j]+b)%3
            k=t%4; nu=int(rg.integers(0,3)) if rg.random()<.2 else 0; ax=nu; ap=int(rg.integers(0,3))
            for j in range(5):
                al,be=-G[k,j,1],G[k,j,0]; ax=(ax+al*X[j]+be*P[j])%3; X[j]=(X[j]+be*ap)%3; P[j]=(P[j]-al*ap)%3
            bad+=ax!=(synd(x,p)[0,k]+nu)%3; n+=1
            if k==3 and rg.random()<.3:
                i=synd(x,p)@W3
                if TJ[i[0]]>=0: X[TJ[i[0]]]=(X[TJ[i[0]]]-TA[i[0]])%3;P[TJ[i[0]]]=(P[TJ[i[0]]]-TB[i[0]])%3; fix(x,p,i,np.ones(1,bool))
            bad+=((X.sum()-U[0]-x.sum())%3!=0)+((P.sum()-U[1]-p.sum())%3!=0)
    print('V1 real digits with unknown kicks against error bookkeeping:',n,'readings, disagreements',bad)
if w=='scan':
    for d,ms in ((0,(1,2)),(.1,(1,3,5)),(.3,(3,5,9)),(.6,(9,15))):
        for m in ms:
            for e in (3e-3,1e-3,3e-4): show('',e,d,m,4000,max(20,int((1500 if e>5e-4 else 4000)/(4*m))))
if w=='control':
    show('CONTROL d=1 (no order)',1e-3,1,5,4000,60); show('CONTROL no repair',1e-3,0,5,4000,60,repair=False)
    for e in (3e-3,1e-3,3e-4,1e-4): show('CONTROL no agreement of two cycles',e,0,1,4000,500,agree=False)
if w=='cold':
    for d,m in ((.1,1),(.1,3),(.3,3),(.3,5),(.3,7),(.6,9),(.6,15)): show('no damage, only noisy supply',0,d,m,8000,max(20,int(1500/(4*m))))
if w=='low':
    for d,m,c in ((0,1,1500),(.1,3,500),(.3,7,220)): show('',1e-4,d,m,12000,c)
if w=='bound':
    for e in (3e-3,1e-3,1e-4):
        for Lp in (4,24):
            # distribution of the syndrome after Lp ticks of damage: convolution on 81 values
            f=np.zeros((3,)*4); f[0,0,0,0]=1; F=np.fft.fftn(f)
            for j in range(5):
                g=np.zeros((3,)*4); q=(1-(1-9*e/8)**Lp)
                g[0,0,0,0]+=1-q
                for a in range(3):
                    for b in range(3):
                        x=np.zeros((1,5),int);p=x.copy();x[0,j]=a;p[0,j]=b; g[tuple(synd(x,p)[0])]+=q/9
                F=F*np.fft.fftn(g)
            P=np.fft.ifftn(F).real.ravel(); P=P[P>1e-15]; print('entropy of the damage signs, e',e,'one repair per',Lp,'ticks: at least',round(float(-(P*np.log(P)).sum()/math.log(3))/Lp,4),'digits of order per tick; general bound for one record',round(2*9*e/8,5))
