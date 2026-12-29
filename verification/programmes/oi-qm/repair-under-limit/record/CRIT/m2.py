import sys; sys.argv=[sys.argv[0],'0','7']+sys.argv[1:]
from m import *
import random
w=sys.argv[3]
if w=='gap':   # all 40x40 pairs of shifts, all phases, gaps 40..62
    ALL=[(j,a) for j in range(5) for a in range(8)]
    for G in (list(range(43,53)),list(range(53,63))):
        K=[(g,s,i) for g in G for s in range(32) for i in range(1600)]; K=np.array(K); g,s,i=K.T; n=len(K); A=np.array(ALL)
        b=np.zeros(n,bool)
        for rep in range(2):   # another direction each time (n=3k: direction = index mod 3)
            pm=rg.permutation(n); u1=A[i[pm]//40]; u2=A[i[pm]%40]
            b[pm]|=test(n,5,shifts(42+s[pm],u1[:,0],SH[u1[:,1]])+shifts(42+s[pm]+g[pm],u2[:,0],SH[u2[:,1]]))
        print('gap: wrong of',n//len(G),[(x,int(b[g==x].sum())) for x in G],flush=True)
if w=='long':  # is the probe fault really for good?
    for M in (3,5,12,25):
        n=1200; a=np.arange(n)//3%2+1; print('probe 1 hit between 2nd and 3rd real cell in cycle 1, question after',M,'cycles: wrong share',round(test(n,M,[(np.full(n,44),('probe',1,0),'p',a)]).mean(),2))
    n=1200; b=test(n,12,[(np.full(n,44),('probe',1,0),'p',np.arange(n)//3%2+1)]+shifts(np.full(n,150),np.arange(n)%5,SH[np.arange(n)%8])); print(' with one later shift',round(b.mean(),2))
if w=='alg':
    def gate(a,b,al,be):
        def f(z):
            z=[list(v) for v in z]; xa,pa=z[a]; xb,pb=z[b]; z[a][0]=(xa+al*xb+be*pb)%3; z[b]=[(xb+be*pa)%3,(pb-al*pa)%3]; return z
        return f
    E=[[(1,0),(0,0)],[(0,1),(0,0)],[(0,0),(1,0)],[(0,0),(0,1)]]
    tgt=[[[1,0],[0,0]],[[1,1],[0,0]],[[0,0],[1,0]],[[0,0],[0,1]]]   # x0 -> x0+p0
    gs=[(a,1-a,al,be) for a in(0,1) for al in range(3) for be in range(3) if al or be]
    def key(st): return str(st)
    lev={key(E):(E,())}; seen=set(lev)
    for L in range(1,6):
        new={}
        for st,h in lev.values():
            for g in gs:
                s2=[gate(*g)(z) for z in st]; k=key(s2)
                if k not in seen: seen.add(k); new[k]=(s2,h+(g,))
        lev=new; t=key(tgt)
        if t in new: print('x->x+p on pair 0 by',L,'gates with a second pair (any content):',new[t][1]); break
def rank(M):
    M=np.array(M,int)%3; r=0
    for c in range(M.shape[1]):
        i=np.nonzero(M[r:,c])[0]
        if not len(i): continue
        i=i[0]+r; M[[r,i]]=M[[i,r]]; M[r]=M[r]*M[r,c]%3; f=M[:,c].copy(); f[r]=0; M=(M-np.outer(f,M[r]))%3; r+=1
        if r==len(M): break
    return r
if w in('crowd','reset'):
    # digits = [value, coefficients]; coefficient places 1..10 = x0..x4,p0..p4
    NV=140
    S=[np.r_[0,[CO[k][j][0] for j in range(5)],[CO[k][j][1] for j in range(5)],[0]*(NV-11)] for k in range(4)]
    XP=[np.r_[0,[1]*5,[0]*5,[0]*(NV-11)],np.r_[0,[0]*5,[1]*5,[0]*(NV-11)]]
    r=random.Random(9)
    def run(parts,ticks,size,mod=None,reset=None):
        facts=[]
        for t in range(ticks):
            s={}
            for p in parts: s.setdefault(p['pos'],[]).append(p)
            for Sx in s.values():
                if len(Sx)<2: continue
                by={}
                for p in Sx: by.setdefault(p['ty'],[]).append(p)
                one=lambda t: by[t][0] if len(by.get(t,()))==1 else None
                c,h,qu,ad,tk,car=(one(t) for t in('cell','probe','quest','add','tok','car'))
                if h and c:
                    al,be=CO[h['i']%4][c['j']]; h['X']=(h['X']+al*c['X']+be*c['p'])%3; c['X']=(c['X']+be*h['p'])%3; c['p']=(c['p']-al*h['p'])%3
                if qu and c:
                    f=qu['c'][0]
                    if f==1: c['X'],c['p']=c['p'],-c['X']%3
                    elif f==2: c['X']=(c['X']+c['p'])%3
                if ad and c: ad['c']=ad['c'].copy(); ad['c'][0]=(ad['c'][0]+c['c'][0])%3
                pr=[p for p in Sx if p['ty'] in PAIR]
                if tk and len(pr)==1:
                    z=pr[0]
                    if tk['t']==0: facts.append(z['X'].copy()); z['c']=z['c'].copy(); z['c'][0]=(z['c'][0]+z['X'][0])%3; z['p'],tk['d']=tk['d'],z['p']
                    tk['t']+=1
                    if mod: tk['t']%=mod
                if car and h and car['m']==0:
                    X=h['X'].copy(); X[0]=(X[0]-h['c'][0])%3; h['X']=X; k='r%d'%h['i']; h['c'],car[k]=car[k],h['c']
                if car and c:
                    v=[int(car['r%d'%i][0]) for i in range(8)]; L=LK[v[0]*27+v[1]*9+v[2]*3+v[3]]
                    if v[:4]==v[4:] and L[0]==c['j']: c['X']=c['X'].copy(); c['X'][0]=(c['X'][0]-L[1])%3; c['p']=c['p'].copy(); c['p'][0]=(c['p'][0]-L[2])%3
                    car['m']+=1
            for p in parts: p['pos']=((p['pos'][0]+p['v'][0])%size[0],(p['pos'][1]+p['v'][1])%size[1])
        K=S+[np.r_[0,f[1:]] for f in facts]; return 2-(rank(K+XP)-rank(K)),len(facts)
    def mk(known_p,start,NT,NP):
        nx=[11]
        def U():
            v=np.zeros(NV,int); v[0]=r.randrange(3); v[nx[0]]=1; nx[0]+=1; return v
        def F(): v=np.zeros(NV,int); v[0]=r.randrange(3); return v
        c=SOL[r.randrange(729)]; P=[]; V=[(1,0),(-1,0),(0,1),(0,-1),(0,0)]; pos=lambda:(r.randrange(5),r.randrange(3))
        for j in range(5):
            x=np.zeros(NV,int); x[0]=c[j]; x[1+j]=1; p=np.zeros(NV,int); p[0]=c[5+j]; p[6+j]=1
            P.append(dict(ty='cell',j=j,pos=(j,0),v=(0,0),c=F(),X=x,p=p))
        for _ in range(NP): P.append(dict(ty=r.choice(['probe']*4+['quest']*3+['add']),i=r.randrange(8),pos=pos(),v=r.choice(V),c=F(),X=F(),p=F() if known_p else U()))
        for _ in range(NT): P.append(dict(ty='tok',pos=pos(),v=r.choice(V),d=U(),t=r.choice(start)))
        for _ in range(3): P.append(dict(ty='car',pos=pos(),v=r.choice(V),m=r.choice([0,-1,-2]),**{'r%d'%i:F() for i in range(8)}))
        return P
    import collections
    if w=='crowd':
        for nm,kp,md,N in(('all start conditions kept, counts from 0 to -3',False,None,500),('CONTROL count mod 2',False,2,150),('CONTROL count mod 1',False,1,150),('CONTROL p of the helpers known',True,None,300)):
            H=collections.Counter(); nf=0
            for _ in range(N):
                a,b=run(mk(kp,[0,0,-1,-3] if not md else [0],r.randint(6,22),r.randint(5,25)),30,(5,3),md); H[a]+=1; nf+=b
            print(nm,': digits of the protected pair that are facts -> number of random crowds',dict(H),'; facts per crowd',round(nf/N,1),flush=True)
    else:
        e=np.eye(NV,dtype=int); X=[e[1+j] for j in range(5)]
        for nm,K in(('all five x read',S+X),('one used token back at t=0, turn, fresh token: also p of cell 1',S+X+[e[6]])): print(nm,': facts about U',2-(rank(K+XP)-rank(K)))
