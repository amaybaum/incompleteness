from law import *
r=random.Random(1); random.seed(2); A=contents(); print('contents with all four combined digits 0:',len(A))
SH=[None]+[(j,a,b) for j in range(5) for a in range(3) for b in range(3) if a or b]
def shake(B,s):
    if s: B[s[0]].x=(B[s[0]].x+s[1])%q; B[s[0]].p=(B[s[0]].p+s[2])%q
if sys.argv[1]=='1':
    bad=n=0; bk=0; notback=0
    for z in A:
        z=[int(v) for v in z]
        for s in SH:
            B=[Cell(z[2*j],z[2*j+1]) for j in range(5)]; shake(B,s); cycle_rail(B); bad+=[v for c in B for v in(c.x,c.p)]!=z
            w=n%4; bad+=answer(B,w)!=truth(z,w)
            B=[Pair(z[2*j],z[2*j+1]) for j in range(5)]; shake(B,s); a=Pair(0,r.randrange(3)); cycle_kick(B,a,[Token(0,r.randrange(3)) for _ in range(4)])
            y=[v for c in B for v in(c.x,c.p)]; bk+=any(syn([y[2*j:2*j+2] for j in range(5)])) or any(truth(y,w)!=truth(z,w) for w in range(4)); n+=1
    print('T1 ALL contents x 41 shifts =',n,': RAIL wrong',bad,' KICK wrong',bk)
if sys.argv[1]=='2':
    for law in('RAIL','KICK'):
        bad=0; blocks=60; cyc=200; bad2=0
        for two in(False,True):
            wrong=0
            for b in range(blocks):
                z=[int(v) for v in A[r.randrange(len(A))]]; B=[(Cell if law=='RAIL' else Pair)(z[2*j],z[2*j+1]) for j in range(5)]; a=Pair(0,r.randrange(3))
                for t in range(cyc if not two else 3):
                    shake(B,r.choice(SH)); 
                    if two: shake(B,r.choice(SH))
                    cycle_rail(B) if law=='RAIL' else cycle_kick(B,a,[Token(0,r.randrange(3)) for _ in range(4)])
                w=b%4
                if law=='RAIL': ans=answer(B,w)
                else:
                    ans=0
                    for c in B:   # turn by facts so that the asked digit is x, then show
                        W=LINES[w]; v=partner(W); c.x,c.p=(W[0]*c.x+W[1]*c.p)%q,(v[0]*c.x+v[1]*c.p)%q; show(c,Token(0,r.randrange(3))); ans+=c.c
                wrong+=ans%q!=truth(z,w)
            print('T2',law,blocks,'blocks,',(3 if two else cyc),'cycles,','CONTROL two shifts per cycle' if two else 'one random shift per cycle',': wrong late answers',wrong)
if sys.argv[1]=='3':
    X=sum(A[:,2*j].astype(int) for j in range(5))%3; P=sum(A[:,2*j+1].astype(int) for j in range(5))%3; U=X+3*P
    print('U uniform:',np.bincount(U)); least=collections.Counter()
    for ws in itertools.product(range(4),repeat=5):
        code=np.zeros(len(A),int)
        for j,w in enumerate(ws): code=code*3+(LINES[w][0]*A[:,2*j].astype(int)+LINES[w][1]*A[:,2*j+1])%3
        t=np.unique(code*9+U); least[int(np.unique(t//9,return_counts=True)[1].min())]+=1
    print('T3 RAIL all 4^5 ways to open: fewest values of U left:',dict(least))
    # CONTROL a: insiders know the spare digits: contents = 9 known representatives, one per U
    rep=[A[np.nonzero(U==u)[0][0]] for u in range(9)]; best=9
    for (i,w),(k,v) in itertools.product(itertools.product(range(5),range(4)),repeat=2):
        if i!=k: best=min(best,max(collections.Counter(tuple(int((LINES[l][0]*z[2*m]+LINES[l][1]*z[2*m+1])%3) for m,l in((i,w),(k,v))) for z in rep).values()))
    print('CONTROL spare digits of the contents known, two openings: values left',best)
    # CONTROL b: messengers also count opened cells. open cell j with a known token digit, ride again
    seen=collections.defaultdict(set)
    for z,u in zip(A,U):
        z=[int(v) for v in z]; B=[Cell(z[2*j],z[2*j+1]) for j in range(5)]; h=[]
        for j in range(5):
            ask(Token(0,0),B[j]); h.append(B[j].x)
            for k in range(4):
                m=Mess(k); 
                o=ride_step(B,m,True)
                for _ in range(5): o=ride_step(B,None,True) or o
                h.append(m.h)
        seen[tuple(h)].add(int(u))
    print('CONTROL messengers count opened cells: most values of U left',max(map(len,seen.values())))
    seen=collections.defaultdict(set)
    for z,u in zip(A,U):   # CONTROL c: cells 2..5 of the ride come from a known body (all 0)
        z=[int(v) for v in z]; h=[]
        for j in range(5):
            for k in range(4):
                B=[Cell(0,0) for _ in range(5)]; B[j]=Cell(z[2*j],z[2*j+1]); m=Mess(k); ride_step(B,m)
                for _ in range(5): ride_step(B)
                h.append(m.h)
        seen[tuple(h)].add(int(u))
    print('CONTROL cells of two bodies mixed in one ride: most values of U left',max(map(len,seen.values())))
if sys.argv[1]=='4':
    # KICK limit: random adaptive-free plans on one block + 2 probes; everything as linear forms over: 10 content digits, probe p's, token digits
    def rank(M):
        M=[list(v) for v in M]; rr=0
        for c in range(len(M[0]) if M else 0):
            i=next((i for i in range(rr,len(M)) if M[i][c]%3),None)
            if i is None: continue
            M[rr],M[i]=M[i],M[rr]; iv=M[rr][c]%3; M[rr]=[v*iv%3 for v in M[rr]]
            for i in range(len(M)):
                if i!=rr and M[i][c]%3: f=M[i][c]; M[i]=[(a-f*b)%3 for a,b in zip(M[i],M[rr])]
            rr+=1
        return rr
    res=collections.Counter(); ctl=collections.Counter()
    for tr in range(400):
        N=10+2+14; e=lambda i:np.eye(N,dtype=int)[i]; cells=[[e(2*j),e(2*j+1)] for j in range(5)]+[[0*e(0),e(10+i)] for i in range(2)]; facts=[]; nt=0
        S=[sum(G[k][j][0]*e(2*j+1)-G[k][j][1]*e(2*j) for j in range(5)) for k in range(4)]; X=sum(e(2*j) for j in range(5)); P=sum(e(2*j+1) for j in range(5))
        for s in range(60):
            i,k=r.sample(range(7),2)
            if r.random()<.75:
                al,be=r.choice(LINES); a,c=cells[i],cells[k]; a[0]=(a[0]+al*c[0]+be*c[1])%3; c[0],c[1]=(c[0]+be*a[1])%3,(c[1]-al*a[1])%3
            elif r.random()<.5: cells[i]=[cells[i][1],(-cells[i][0])%3]
            elif nt<14: facts.append(cells[i][0].copy()); cells[i][1]=e(12+nt); nt+=1
        for known,C in((False,res),(True,ctl)):
            K=S+facts+([e(i) for i in range(10,N)] if known else [])
            C[2-(rank(K+[X,P])-rank(K))]+=1            # digits of U fixed by the facts
    print('T3 KICK 400 random plans, digits of U that became facts:',dict(res),' CONTROL token and probe digits known:',dict(ctl))

if sys.argv[1]=='5':
    im=set(); n=0      # token and cell: all local states with counters -3..3
    for x,p,d in itertools.product(range(3),repeat=3):
        for w in range(4):
            for cn in range(-3,4):
                for t in range(-3,4):
                    c=Cell(x,p); c.n=cn; k=Token(w,d,t); ask(k,c); im.add((c.x,c.p,c.n,k.w,k.d,k.t)); n+=1
    print('one-to-one token-cell:',n,'states,',len(im),'images')
    im=set(); n=0      # one ride step seen at one cell: load (kind,h,f) moves onto a cell with any content, read or not
    for k,j,h,f,x,p,cn in itertools.product(range(4),range(5),range(3),range(5),range(3),range(3),(0,1)):
        c=Cell(x,p); c.n=cn; m=Mess(k,h); m.f=f; add(m,j,c); im.add((k,j,m.h,m.f,x,p,cn)); n+=1
    print('one-to-one ride onto a cell:',n,'states,',len(im),'images')
    im=set(); n=0      # kick gate, all lines, both cells
    for v in itertools.product(range(3),repeat=4):
        for w in LINES:
            a=Pair(v[0],v[1]);c=Pair(v[2],v[3]); gate(a,c,*w); im.add((w,a.x,a.p,c.x,c.p)); n+=1
    print('one-to-one kick gate:',n,'states,',len(im),'images')
if sys.argv[1]=='6':
    # RAIL: insiders' plans that depend on everything seen; all 729 contents; plain counting. actions: ride, board, open, shift
    X=[(sum(int(v) for v in z[0::2])%3,sum(int(v) for v in z[1::2])%3) for z in A]; tot=collections.Counter(); syns=0; most=0
    for plan in range(150):
        seen=collections.defaultdict(set)
        for z,u in zip(A,X):
            B=[Cell(int(z[2*j]),int(z[2*j+1])) for j in range(5)]; out=[]; H=()
            for t in range(45):
                g=random.Random(hash((plan,H))); a=g.random(); v=(0,)
                if a<.62:
                    m=Mess(g.randrange(4),g.randrange(3)) if g.random()<.8 else None; o=ride_step(B,m)
                    if o is not None: v=(o.k,o.f,o.h if o.f in(0,5) else None)
                elif a<.70: j=g.randrange(5); ask(Token(g.randrange(4),g.randrange(3),g.choice([0,0,0,-1])),B[j])
                else: j=g.randrange(5); B[j].x=(B[j].x+g.randrange(3))%3; B[j].p=(B[j].p+g.randrange(3))%3
                H=hash((H,v,tuple((c.n,(c.x,c.p) if c.n else None) for c in B)))
            seen[H].add(u)
        tot[min(map(len,seen.values()))]+=1
    print('T3 RAIL 150 plans x all 729 contents, 45 steps, choices depend on what was seen: fewest values of U left ->',dict(tot))
