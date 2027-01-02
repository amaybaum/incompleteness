import random, itertools
SQ=[['XI','IX','XX'],['IZ','ZI','ZZ'],['XZ','ZX','YY']]
def go(mk):
    random.seed(11); rnd=lambda: random.getrandbits(1)
    def ask(w,q,cells,note):
        Y=[c for c,h in zip(cells,q) if h=='Y']; T=[c for c,h in zip(cells,q) if h in 'XY']
        for c in Y: w.phase(c);w.phase(c);w.phase(c)
        for c in T: w.turn(c,[rnd(),0])
        for c,h in zip(cells,q):
            if h!='I': w.pair(c,note)
        for c in T: w.turn(c,[rnd(),0])
        for c in Y: w.phase(c)
    c=lambda a,b:('c',a,b); t=lambda a:('t',a); f=lambda a:('f',a)
    REL={'contact twice':([c(0,1),c(0,1)],[]),'copy-add-undo':([c(0,1),c(1,2),c(0,1),c(1,2)],[c(0,2)]),
     'turned contact runs backwards':([t(0),t(1),c(0,1),t(0),t(1)],[c(1,0)]),'phase cell passes giving cell':([f(0),c(0,1)],[c(0,1),f(0)]),
     'turn twice':([t(0),t(0)],[]),'phase 4 times':([f(0)]*4,[]),'phase twice':([f(0)]*2,[])}
    def ch(M,n,pl):
        k=sum(o[0]=='t' for o in pl); C={}
        for co in itertools.product((0,1),repeat=k):
            w=M(n); it=iter(co)
            for o in pl:
                if o[0]=='t': w.turn(o[1],[next(it),0])
                elif o[0]=='f': w.phase(o[1])
                else: w.pair(o[1],o[2])
            C[tuple(w.x)]=C.get(tuple(w.x),0)+2**-k
        return C
    for nm,M in mk.items():
        tab=[]
        for r in range(3):
            for cc in range(3):
                g=0
                for _ in range(60):
                    w=M(10); w.turn(0,[rnd(),0]); w.pair(0,2); w.turn(1,[rnd(),0]); w.pair(1,3)
                    for i in range(3): ask(w,SQ[r][i],(0,1),4+i)
                    for i in range(3): ask(w,SQ[i][cc],(2,3),7+i)
                    a,b=w.x[4:7],w.x[7:10]; g+=a[cc]==b[r] and sum(a)%2==0 and sum(b)%2==(cc==2)
                tab.append(g/60)
        G={}
        for q in('XXX','XYY','YXY','YYX'):
            s=0
            for _ in range(60):
                w=M(6); w.turn(0,[rnd(),0]); w.pair(0,1); w.pair(0,2)
                for i in range(3): ask(w,q[i],(i,),3+i)
                s+=sum(w.x[3:])%2
            G[q]=s/60
        print(nm,': game',tab,'mean %.3f'%(sum(tab)/9),'| three cells odd share',G,'-> sum',sum(G.values())%2)
        for name,(p,q) in REL.items():
            bad=0; N=300
            for _ in range(N):
                n=3; g=lambda k:[random.choice([t(random.randrange(n)),f(random.randrange(n)),c(*random.sample(range(n),2)),c(*random.sample(range(n),2))]) for _ in range(k)]
                s,e=g(7),g(4)
                while sum(o[0]=='t' for o in s+e)>5: s,e=g(7),g(4)
                A_=ch(M,n,s+p+e); B_=ch(M,n,s+q+e); bad+=any(abs(A_.get(x,0)-B_.get(x,0))>1e-9 for x in set(A_)|set(B_))
            print('    ',name,'broken in',bad,'of',N)
