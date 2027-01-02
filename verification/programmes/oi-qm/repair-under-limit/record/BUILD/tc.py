import sys,time; from chain import *; from tn import rank, G as _g
A=Lw.contents(); w=sys.argv[1]
def one(B): return lambda: rg.integers(0,3,B).astype(np.int8)
def am(B):
    S=np.array(SH1,np.int8)
    return lambda: S[rg.integers(0,8,B)].T
def go(nb,M,B,name,seed,window=True,back=False,**k):
    r.seed(seed); C=[A[rg.integers(0,729,B)].T.astype(np.int8) for _ in range(nb)]
    W,X,end,ns=chain(nb,M,one(B),C,amounts=am(B),**k); trip=k.get('trip',False)
    s=Chain(W,B); s.trip=trip; s.window=window
    if back: f=s.F.copy(); n=s.n.copy(); ps=s.pos.copy()
    for _ in range(end): s.step()
    if back:
        ch=(s.F!=f).any((1,2)).sum()
    if k.get('messengers',True):
        an=answers(s,trip); tr=truth(C,an[0]); bad=(an[1:]!=tr[1:]).sum()
        # block by block: truth from the question actually asked
        st=np.array([truth([C[b]],an[b])[1] for b in range(nb)]); bb=(st!=an[1:]).sum()
        ad=[i for i in range(len(s.ty)) if s.ty[i]=='A']; clean=(s.F[ad,0]==0).all()
        print(name,'blocks',nb,'ticks',end,'particles',len(W),'shifts',ns,'answers',nb*B,'wrong',bb,'(against the whole chain of truths:',bad,'), questions 0/1/2:',np.bincount(an[1:-1].ravel(),minlength=3).tolist(),'adder clean at the end',clean,flush=True)
    if back:
        for _ in range(end): s.back()
        print('   ran back',end,'ticks: digits, counts, places restored:',(s.F==f).all(),(s.n==n).all(),(s.pos==ps).all(),'; particles changed on the way',ch,'; contacts',sorted(s.K.items()),flush=True)
    return s
if w=='0': go(3,3,27,'smoke',1,back=True); go(3,3,27,'smoke three copies',1,trip=True,noise=True,back=True)

if w=='1': go(20,4,81,'C1+C2',11,back=True)
if w=='2':
    for sd in range(int(sys.argv[2]),int(sys.argv[3])): go(20,4,243,'C1',sd)
if w=='3':
    for sd in (31,32): go(20,3,243,'C5 three copies, one changed at every other block',sd,trip=True,noise=2)
    for sd in (31,32): go(20,3,243,'   three copies, one changed at EVERY block',sd,trip=True,noise=1)
    go(20,3,243,'C5 CONTROL one copy only',31,noise=2)
if w=='4':
    go(8,4,243,'CONTROL shifts 30 apart',41,gap=30)
    go(8,4,243,'CONTROL one extra shift 30 ticks before the question',41,late=30)
    go(8,4,243,'CONTROL row 7 without its window',41,window=False)
if w=='5':     # same random digits everywhere, only block 1 differs (X+1): do later questions change?
    B=243; r.seed(51); half=[A[rg.integers(0,729,B)].T.astype(np.int8) for _ in range(20)]; two=lambda z:np.concatenate([z,z],-1)
    C=[two(c) for c in half]; C[0]=C[0].copy(); C[0][0,B:]=(C[0][0,B:]+1)%3; C[0][1]=C[0][1]
    # keep S=0: a shift by the protected direction (all five x by 2: X changes by 10=1)
    C[0]=two(half[0]); C[0][0::2,B:]=(C[0][0::2,B:]+2)%3
    chk=[(sum(G[k][j][0]*C[0][2*j+1].astype(int)-G[k][j][1]*C[0][2*j].astype(int) for j in range(5))%3).max() for k in range(4)]
    u=lambda: two(rg.integers(0,3,B).astype(np.int8)); a1=lambda: two(np.array(SH1,np.int8)[rg.integers(0,8,B)].T)
    W,X,end,ns=chain(20,3,u,C,amounts=a1); s=Chain(W,2*B)
    for _ in range(end): s.step()
    an=answers(s,False); tr=truth(C,an[0]); print('C4 only block 1 changed (S still',chk,'): wrong',(an[1:]!=tr[1:]).sum(),'; share of the',B,'twins whose question to block 1,2,..20 differs:',np.round((an[:-1,:B]!=an[:-1,B:]).mean(1),2).tolist(),flush=True)
def quiet(nb,M,B,seed,**k):
    r.seed(seed); C=[A[rg.integers(0,729,B)].T.astype(np.int8) for _ in range(nb)]; W,X,end,ns=chain(nb,M,one(B),C,amounts=am(B),**k); s=Chain(W,B); s.trip=k.get('trip',False)
    for _ in range(end): s.step()
    an=answers(s,s.trip); return int((an[1:]!=truth(C,an[0])[1:]).sum()),nb*B,s.K[9],sum(t=='N' for t in s.ty),W
if w=='6':
    for noise in (2,1):
        bad=tot=hit=nn=0; brk=0; who=collections.Counter()
        for sd in range(100,220 if noise==2 else 160):
            q=quiet(6,3,9,sd,trip=True,noise=noise,gap=10**6); bad+=q[0]; tot+=q[1]; hit+=q[2]; nn+=q[3]; brk+=q[0]>0
        print('C5 three copies, change at every',noise,'th block, any place and moment: answers',tot,'wrong',bad,'arrangements with a wrong answer',brk,'; changes sent',nn,'that hit',hit,flush=True)
if w=='7':
    for late in (60,40,35,34,33,20,5,0,-3,-8,-9,-12):
        b=t=0
        for sd in range(4): q=quiet(4,4,27,300+sd,late=late,gap=10**6); b+=q[0]; t+=q[1]
        print('shift',late,'ticks before the questioner reaches that cell: wrong',b,'of',t,flush=True)
if w=='8':
    for trip,bb in ((False,False),(True,False),(True,True)):
        bad=ev=0;K=collections.Counter()
        for _ in range(60):
            W=[]
            for _ in range(45):
                sp=r.choice([0,0,0,1,2,3,4,4,5]); ro=r.choice([0,1,2,3,4,10,13,14,17,20,20,21,22,23]) if sp==0 else 0
                L={0:5,1:1,2:8,3:2,4:6,5:2}[sp]; W.append((sp,ro,(r.randint(-4,4),r.randint(-4,4)),r.choice([(0,0),(1,0),(-1,0),(0,1),(0,-1),(2,0)]),r.choice([0,0,-3,2,4]) if sp in(1,2) else 0,[r.randrange(3) for _ in range(L)]))
            o=Chain(W,1); o.trip=trip; o.badback=bb; f=o.F.copy(); n=o.n.copy(); ps=o.pos.copy()
            for _ in range(25): o.step()
            ev+=(o.F!=f).sum(); K.update(o.K)
            for _ in range(25): o.back()
            bad+=bool((o.F!=f).any() or (o.n!=n).any() or (o.pos!=ps).any())
        print('crowds, all nine rows, three copies',trip,', CONTROL wrong order',bb,': not restored',bad,'of 60; digits changed',ev,'; contacts',sorted(K.items()),flush=True)
if w=='9':
    B=243; r.seed(91); C=[A[rg.integers(0,729,B)].T.astype(np.int8) for _ in range(8)]; W,X,end,ns=chain(8,3,one(B),C,amounts=am(B),messengers=False); s=Chain(W,B); acc=np.zeros(B,int); q=None; bad=[]
    qi=s.ty.index('Q'); ai=s.ty.index('A'); T=P*2+44
    for t in range(end):
        for b,x in enumerate(X):
            if s.t==x+T+12+6:      # adder has left block b: compare with the true answer to a question chosen by the answer before
                q=s.F[qi,0].astype(int) if b==0 else tr; tr=truth([C[b]],q)[1]; bad.append(int((s.F[ai,0]!=tr).sum()))
        s.step()
    print('CONTROL no messengers: adder wrong after block 1..8, of',B,':',bad)
