from move import *
P=64; r=random.Random(1); rg=np.random.default_rng(1)
SH1=[(a,b) for a in range(3) for b in range(3) if a or b]
def maj(a,b,c): return np.where((b==c),b,a)
class Chain(World):
    window=True; trip=False
    def __init__(s,*a,**k):
        super().__init__(*a,**k); s.K=collections.Counter()
        def ty(sp,ro): return 'DKQAPTCMN'[{1:5,2:6,3:0,4:7,5:8}[sp] if sp else (1 if ro<5 else 4 if ro<18 else 2 if ro==20 else 3)]
        s.ty=[ty(a,b) for a,b in zip(s.sp,s.ro)]
    def act(s,k,a,b,back):
        F=s.F; sg=-1 if back else 1
        if not back: s.K[k]+=1
        if k==3 and s.trip: s.turn(b,s.val(maj(F[a,0],F[a,3],F[a,4])),back)
        elif k==7:
            r=(F[a,:,:1] if s.lin else F[a]).astype(int); i0=r[0]+3*r[1]+9*r[2]+27*r[3]; i1=r[4]+3*r[5]+9*r[6]+27*r[7]
            ok=(i0==i1)&(TJ[i0]==s.ro[b]); m=s.n[a]-(1 if back else 0)
            if not s.window or 0<=m<5: s.cadd(b,1,-sg*TA[i0]*ok); s.cadd(b,2,-sg*TB[i0]*ok)
            s.count(a,sg)
        elif k==8:                                        # messenger a, adder or questioner b
            if s.ro[b]>20: f=s.ro[b]-21; F[a,f],F[b,0]=F[b,0].copy(),F[a,f].copy()
            elif not s.trip: F[a,0],F[b,0]=F[b,0].copy(),F[a,0].copy()
            else:
                w=maj(*(s.val(F[a,i]) for i in range(3)))
                for f,g in ((3,0),(4,3),(5,4)):
                    if back: s.cadd(b,g,-w)
                    F[a,f],F[b,g]=F[b,g].copy(),F[a,f].copy()
                    if not back: s.cadd(b,g,w)
        elif k==9:                                        # noise on facts: digits (slot, amount)
            sl=int(F[a,0,0]); f=sl if s.ty[b]=='M' else [0,3,4][sl] if s.ty[b]=='Q' else 0; s.cadd(b,f,sg*s.val(F[a,1]))
        else: super().act(k,a,b,back)
    def contact(s,back=False):
        code=(s.pos[:,0]+10**6)*10**7+s.pos[:,1]+10**6; o=np.argsort(code,kind='stable'); c=code[o]; e=np.nonzero(c[1:]==c[:-1])[0]
        sites={}
        for i in e: sites.setdefault(int(c[i]),set()).update((int(o[i]),int(o[i+1])))
        for L in sites.values():
            d={}
            for i in L: d.setdefault(s.ty[i],[]).append(i)
            g=lambda t: d[t][0] if len(d.get(t,()))==1 else None
            pr=[i for t in 'KPQA' for i in d.get(t,())]; pr=pr[0] if len(pr)==1 else None
            qa=[i for t in 'QA' for i in d.get(t,())]; qa=qa[0] if len(qa)==1 else None
            fa=[i for t in 'QAM' for i in d.get(t,())]; fa=fa[0] if len(fa)==1 else None
            R=[(1,g('D'),g('K')),(2,g('P'),g('K')),(3,g('Q'),g('K')),(4,g('A'),g('K')),(5,g('T'),pr),(6,g('C'),g('P')),(7,g('C'),g('K')),(8,g('M'),qa),(9,g('N'),fa)]
            for k,a,b in (R if not back or s.badback else R[::-1]):
                if a is not None and b is not None: s.act(k,a,b,back)
def places(nb):
    while True:
        X=[r.randint(-9,1)]; used={X[0]%32}
        for _ in range(nb-1):
            for _ in range(500):
                x=X[-1]+r.randint(44,190); u=(x+9)%64-9
                if u<=33 and x%32 not in used: break
            else: break
            X.append(x); used.add(x%32)
        if len(X)==nb: return X
def chain(nb,M,rnd,cont,gap=94,late=None,trip=False,noise=False,messengers=True,X=None,amounts=None):
    X=X or places(nb); T=P*(M-1)+44; ad=[12,14,16] if trip else [12]; W=[]; cells=[x+j for x in X for j in range(5)]; ns=0
    for b,x in enumerate(X):
        for j in range(5): W.append((0,j,(x+j,0),(0,0),0,[0,cont[b][2*j],cont[b][2*j+1]]))
    g0=-(X[-1]//P+2)
    for g in range(g0,M):
        a=[P*g+10+2*i for i in range(8)]
        if -a[7]<X[-1]:
            for i in range(8): W.append((0,10+i,(-a[i],0),(1,0),0,[0,0,rnd()]))
        for b,x in enumerate(X):
            if -a[0]<x:
                for i in range(8): W.append((1,0,(x+6,x+6+a[i]),(0,-1),0,[rnd()]))
                x0=2*x+14+a[7]; W.append((2,0,(x0,0),(-1,0),-sum(x+4<c<=x0 for c in cells),[0]*8))
    W.append((0,20,(-T,0),(1,0),0,[0,rnd(),rnd()]))
    if not trip: W.append((1,0,(-20,T-20),(0,-1),0,[rnd()]))       # first direction read from an unread pair
    for i,d in enumerate(ad): W.append((0,21+i,(-T-d,0),(1,0),0,[0,0,rnd()]))
    for b,x in enumerate(X):
        for j in range(5): W.append((1,0,(x+j,x+T+8),(0,-1),0,[rnd()]))
        tau=x+6+T+ad[-1]
        if messengers: W.append((4,0,(x+6-2*tau,0),(2,0),0,[0]*8))
        t=r.randint(1,90); last=x+P*(M-1)+10
        while t<=last-4 if gap>=94 else t<last-100:
            j=r.randrange(5); W.append((3,0,(x+j,t),(0,-1),0,list(amounts() if amounts else r.choice(SH1)))); ns+=1; t+=gap+r.randint(0,60)
        if late is not None: t=x+T-late; j=r.randrange(5); W.append((3,0,(x+j,t+j),(0,-1),0,list(r.choice(SH1))))
        if noise and b%noise==0:   # one copy changed at any moment from the questioner's arrival here to its arrival at the next block
            t=r.randint(x+T,(X[b+1] if b+1<nb else x+44)+T-1); u=t-tau; am=r.choice([1,2]); who=r.choice('QAM')
            c=r.randrange(len(ad)); sl=r.randrange(6 if who=='M' else 3) if trip else 0
            px={'Q':t-T,'M':x+6+2*u,'A':t-T-ad[c]}[who]
            W.append((5,0,(px,t),(0,-1),0,[sl,am]))
    return W,X,X[-1]+T+60,ns
def truth(cont,q):
    out=[]
    for c in cont:
        Xs=sum(np.asarray(c[2*j]).astype(int) for j in range(5))%3; Ps=sum(np.asarray(c[2*j+1]).astype(int) for j in range(5))%3
        out.append(q); q=np.where(q==0,Xs,np.where(q==1,Ps,(Xs+Ps)%3))
    return np.array(out+[q])
def answers(w,trip):
    mi=[i for i in range(len(w.ty)) if w.ty[i]=='M']; qi=w.ty.index('Q'); f=3 if trip else 0
    if trip: return np.array([maj(w.F[i,3],w.F[i,4],w.F[i,5]) for i in mi]+[maj(w.F[qi,0],w.F[qi,3],w.F[qi,4])]).astype(int)
    return np.array([w.F[i,0] for i in mi]+[w.F[qi,0]]).astype(int)
