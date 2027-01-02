import sys; from move import *
A=Lw.contents(); rg=np.random.default_rng(3); r=random.Random(3)
def one(B): return lambda: rg.integers(0,3,B).astype(np.int8)
w=sys.argv[1]
if w=='1':
    for ring,badback in ((False,False),(True,False),(False,True)):
        bad=0;ev=0;K=collections.Counter()
        for tr in range(60):
            W=[]
            for _ in range(40):
                sp=r.choice([0,0,0,1,2,3]); ro=r.choice([0,1,2,3,4,10,11,12,13,14,15,16,17,20,21]) if sp==0 else 0
                W.append((sp,ro,(r.randint(-4,4),r.randint(-4,4)),r.choice([(0,0),(1,0),(-1,0),(0,1),(0,-1)]),r.choice([0,0,-1,2]) if sp in(1,2) else 0,[r.randrange(3) for _ in range({0:3,1:1,2:8,3:2}[sp])]))
            T=r.choice([None,None,2,3])
            if T: W=[(a[0],a[1],a[2],a[3],a[4]%T if a[0]==1 else a[4],a[5]) for a in W]
            o=World(W,1,T=T,ringy=9 if ring else None,ringx=list(range(-4,5))); o.badback=badback
            act=o.act
            def spy(k,a,b,back,act=act):
                if not back: K[k]+=1
                act(k,a,b,back)
            o.act=spy
            f=o.F.copy(); n=o.n.copy(); ps=o.pos.copy()
            for _ in range(25): o.step()
            ev+=(o.F!=f).sum()
            for _ in range(25): o.back()
            bad+=bool((o.F!=f).any() or (o.n!=n).any() or (o.pos!=ps).any())
        print('M1 60 crowds, rings',ring,', CONTROL undo in wrong order',badback,': crowds not restored',bad,'; digits changed',ev,'; contacts per rule',sorted(K.items()))
if w=='2':
    SH=[(j,a,b) for j in range(5) for a in range(3) for b in range(3) if a or b]; B=729*8; bad=n=0; qs=collections.Counter()
    for s in range(P0):
        for j in range(5):
            C=np.tile(A,(8,1)).T.astype(np.int8); ab=np.repeat(np.array([(a,b) for a in range(3) for b in range(3) if a or b]),729,axis=0).T
            W=World(build(4,one(B),C,[(P0+10+s,j,ab[0],ab[1])]),B)
            for _ in range(END(4)): W.step()
            ok,c=late_ok(W,C); bad+=(~ok).sum(); n+=B; qs.update(c.tolist())
    print('M2 ALL contents x 40 shifts x every tick of one period:',n,'wrong late answers',bad,'questions asked (read digit):',dict(qs))
if w=='3':
    for gap,runs in ((62,10),(50,8),(20,6)):
        bad=0;ns=0;B=9
        for k in range(runs):
            C=A[rg.integers(0,729,B)].T; t=12;D=[]
            while t<P0*58: D.append((t,r.randrange(5))+r.choice([(1,0),(0,1),(2,1),(1,1),(2,2),(0,2),(1,2),(2,0)])); t+=gap+r.randint(0,40)
            W=World(build(60,one(B),C,D),B); 
            for _ in range(END(60)): W.step()
            ok,c=late_ok(W,C); bad+=(~ok).sum(); ns+=len(D)
        print('M3 60 cycles, shifts at least',gap,'ticks apart:',runs*B,'records,',ns,'shifts, wrong late answers',bad,flush=True)
