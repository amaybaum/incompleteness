import random, time, numpy as np
from micro import *
t0=time.time(); random.seed(1); ok=[]
def say(name,good,info=''): ok.append(good); print(('ok   ' if good else 'FAIL ')+name,info,f'[{time.time()-t0:.1f}s]',flush=True)
e=(0,0)
# 1 exchange: coarse law, random link patterns, disjoint contacts in both orders
good=True
for _ in range(4000):
    c=[*range(8)];random.shuffle(c)
    L=[(c[2*k],c[2*k+1],random.choice(G)) for k in range(4)]
    i,j,k,l=random.sample(range(8),4); x=random.randrange(5); v,w=random.randrange(4),random.randrange(4)
    s=Coarse(L); a=s.copy();a.put(i,j,v); b=s.copy();b.put(k,l,w)
    p1=s.ch(x,i,j)[v]*a.ch(x,k,l)[w]; p2=s.ch(x,k,l)[w]*b.ch(x,i,j)[v]; a.put(k,l,w); b.put(i,j,v)
    good&= p1==p2 and a.key()==b.key()
say('disjoint contacts exchange (Lean: general)',good)
# 2 S for two pairs in one world, all starts counted, both pairs asked in the same run
scA=[(1,-1,1,1),(-1,1,1,1)]; scB=(1,-1,1,1)
def sett(a,b,X): return (b,a) if X else (a,b)
L2=[(p+'a1',p+'b1',(1,0)) for p in 'PQ']+[(p+'a2',p+'b2',e) for p in 'PQ']
for x,want in ((3,F(9,4)),(4,F(3))):
    E={}
    for s in itertools.product((0,1),repeat=4):
        X,Y,X2,Y2=s
        pl=[sett('Pa1','Pa2',X),sett('Qa1','Qa2',X2),sett('Pb1','Pb2',Y),sett('Qb1','Qb2',Y2)]
        D=play(L2,fixed(*pl),x)
        E[s]=(sum(w*scA[X][n[0][1]]*scB[n[2][1]] for n,w in D.items()),sum(w*scA[X2][n[1][1]]*scB[n[3][1]] for n,w in D.items()))
    sg=lambda a,b:-1 if a and b else 1
    S1={sum(sg(X,Y)*E[X,Y,o[0],o[1]][0] for X in (0,1) for Y in (0,1)) for o in itertools.product((0,1),repeat=2)}
    S2={sum(sg(X,Y)*E[o[0],o[1],X,Y][1] for X in (0,1) for Y in (0,1)) for o in itertools.product((0,1),repeat=2)}
    say(f'x={x}: S of both pairs, for all settings of the other pair',S1==S2=={want},str(want))
# 3 crossing: halves of two links brought together, A and B never shared a link before
def bestS(x,links,pre):
    c0=Coarse(links); res=defaultdict(F)
    for vs in itertools.product(range(4),repeat=len(pre)):
        c=c0.copy(); w=F(1)
        for v,(i,j) in zip(vs,pre): w*=F(c.ch(x,i,j)[v],4); c.put(i,j,v)
        if not w: continue
        M=np.zeros((2,2,4,4))
        for X,Y in itertools.product((0,1),repeat=2):
            for v in range(4):
                d=c.copy();q=d.ch(x,*sett('a1','a2',X))[v];d.put(*sett('a1','a2',X),v)
                for u,q2 in enumerate(d.ch(x,*sett('b1','b2',Y))): M[X,Y,v,u]=q*q2
        fs=np.array(list(itertools.product((1,-1),repeat=4)))
        P=np.einsum('fv,xyvu->xyfu',fs,M)
        S=(abs(P[0,0][:,None]+P[1,0][None])+abs(P[0,1][:,None]-P[1,1][None])).sum(-1).max()/16
        res[F(S)]+=w
    return dict(res)
r=bestS(3,[('a1','c1',e),('a2','c2',(1,0)),('d1','b1',e),('d2','b2',e)],[('c1','d1'),('c2','d2')])
say('crossed partners, every result of the middle contacts counted',min(r)>=2 and max(r)==F(9,4),{str(k):str(v) for k,v in r.items()})
say('best S for x = 0, 1, 2 over all start relations',all(max(bestS(x,[('a1','b1',T),('a2','b2',e)],[]))<=2 for x in (0,1,2) for T in G))
# 4 micro law = coarse law, random plans with decisions; notes of B do not depend on A
def rplan(own,depth,seed):
    def f(n):
        if len(n)>=depth: return None
        return tuple(random.Random(str((seed,n))).sample(own,2))
    return f
A=['a1','a2','a3','a4'];B=['b1','b2','b3','b4']
def mix(pa,pb,order):
    def f(n):
        na=tuple(z for z in n if z[0][0] in A); nb=tuple(z for z in n if z[0][0] in B)
        for o in order[len(n):]+'':
            q=pa(na) if o=='a' else pb(nb)
            return q
        return None
    return f
good=True;cnt=0
for seed in range(40):
    c=A+B;random.shuffle(c);L=[(c[2*k],c[2*k+1],random.choice(G)) for k in range(4)]
    pa=rplan(A,2,seed);pb=rplan(B,2,-seed-1)
    x=random.choice((3,4)); ref=None
    for order in ('bb','abb','bab','aabb','abab','baab'):
        D=play(L,mix(pa,pb,order),x); m=defaultdict(F)
        for n,w in D.items(): m[tuple(z for z in n if z[0][0] in B)]+=w
        ref=ref or m; good&= tv(ref,m)==0; cnt+=1
say('B silent under random plans with decisions, from all microscopic starts',good,cnt)
# 5 attacks by handled carriers
L5=[('b1','e1',e),('b2','e2',e),('x','W',e),('y','Y',e)]; prep=[('b1','b2'),('b2','x'),('x','y')]
def attack(rule,x=3,L=L5,pre=prep,bias=EV):
    sel=set(pre)|{('b1','b2')}
    return tv(seen(play(L,fixed(*pre,('b1','b2')),x,rule,bias),sel),seen(play(L,fixed(*pre,('W','Y'),('b1','b2')),x,rule,bias),sel))
got={r:attack(r) for r in ('both','left','keep','blank')}
say('used again / blanked devices',got=={'both':0,'left':0,'keep':F(3,4),'blank':F(3,4)},{k:str(v) for k,v in got.items()})
# 6 signal = distance of the deciding digit from even
Ld=[('b1','W',e),('b2','Y',e)];good=True
for _ in range(30):                  # B's two carriers have digits of a known law q, all others are even
    q=[random.randrange(1,9) for _ in range(4)];q=[F(z,sum(q)) for z in q]; x=random.choice((3,4))
    dd=[sum(q[a]*q[(k-a)%4] for a in range(4)) for k in range(4)]; P,Q_=defaultdict(F),defaultdict(F)
    for a in range(4):
        for b in range(4):
            u={'b1':(a,),'b2':(b,)}
            for n,w in play(Ld,fixed(('b1','b2')),x,up=u).items(): P[n[-1]]+=q[a]*q[b]*w
            for n,w in play(Ld,fixed(('W','Y'),('b1','b2')),x,up=u).items(): Q_[n[-1]]+=q[a]*q[b]*w
    good&=tv(P,Q_)==sum(abs(z-F(1,4)) for z in dd)/2
say('signal = distance of the deciding digit from the even law',good)
# used digit D shown beside the result: result = D for certain without A, in 1/4 of the runs with A
b=[np.mean([table(3,H[u],D)==D for u in range(4)]) for D in range(4)]
say('a reader who also sees the used digit',b==[.25]*4,'signal 3/4')
# 7 start off the even law
def conv(p,q): return np.array([sum(p[a]*q[(k-a)%4] for a in range(4)) for k in range(4)])
d_=lambda p:abs(np.array(p)-.25).sum()/2
bi=np.array([.35,.65/3,.65/3,.65/3]); rng=np.random.default_rng(0)
def learn(n):
    a=rng.choice(4,p=bi); post=bi.copy()
    for D in (a+rng.choice(4,p=bi,size=n))%4: post=post*np.array([bi[(D-k)%4] for k in range(4)]); post/=post.sum()
    return post
grow=[np.mean([d_(conv(learn(n),learn(n))) for _ in range(300)]) for n in (0,20,100,400)]
say('every digit biased by 0.1: rule both constant, rule left grows',abs(grow[0]-d_(conv(bi,bi)))<1e-9 and grow[-1]>.7,[round(float(z),4) for z in grow])
def smooth(n,ep):   # density 1+ep(2u-1): law of digit n+1 given the earlier ones, two such carriers
    tot=0;N=4**n
    P=[];W=[]
    for m in range(N):
        q=np.array([(1+ep*(2*(m+(d+.5)/4)/N-1))/(4*N) for d in range(4)]);W.append(q.sum());P.append(q/q.sum())
    P=np.array(P);W=np.array(W); idx=np.stack([np.arange(4)]*4)
    C=np.array([[ (k-a)%4 for a in range(4)] for k in range(4)])
    R=np.einsum('ma,nka->mnk',P,P[:,C])
    return float((abs(R-.25).sum(-1)/2*W[:,None]*W[None]).sum())
sm=[smooth(n,.5) for n in range(4)]
say('smooth start: signal falls about 16-fold with each use',all(sm[i]/sm[i+1]>10 for i in range(3)),[f'{z:.1e}' for z in sm])
# 8 law with a past part: one-to-one
def tape(s,i,j,x=3):
    c,rec,up,past=s; a,b=up[i][0],up[j][0]; D=(a+b)%4
    v=table(x,c.g[i],D) if c.p[i]==j else D
    n=c.copy();n.put(i,j,v); u=dict(up);p=dict(past)
    u[i]=up[i][1:];u[j]=up[j][1:]; p[i]=((a,rec[i],c.p[i],c.g[i]),)+past[i]; p[j]=((b,rec[j],c.p[j],c.g[j]),)+past[j]
    return n,{**rec,i:v,j:v},u,p
def undo(s,i,j):
    c,rec,up,past=s; (a,ri,pi,gi),(b,rj,pj,gj)=past[i][0],past[j][0]; n=c.copy()
    for m,pm,gm in ((i,pi,gi),(j,pj,gj)): n.p[m]=pm;n.g[m]=gm;n.p[pm]=m;n.g[pm]=inv(gm)
    return n,{**rec,i:ri,j:rj},{**up,i:(a,)+up[i],j:(b,)+up[j]},{**past,i:past[i][1:],j:past[j][1:]}
good=True; again=0; N=2000
for _ in range(N):
    c=[*range(6)];random.shuffle(c); s=(Coarse([(c[2*k],c[2*k+1],random.choice(G)) for k in range(3)]),{m:random.randrange(4) for m in c},{m:tuple(random.randrange(4) for _ in range(3)) for m in c},{m:() for m in c})
    i,j=random.sample(c,2); t=tape(s,i,j); r=undo(t,i,j)
    good&= r[0].key()==s[0].key() and r[1:]==s[1:]
say('version with a past part is one-to-one',good)
# ask, note, undo, ask again: only if the law offered the reverse contact
a=b=0
for _ in range(N):
    up={m:tuple(random.randrange(4) for _ in range(2)) for m in ('b1','b2','W','Y')}
    s=(Coarse(Ld),dict.fromkeys(up,0),up,dict.fromkeys(up,())); t=tape(s,'b1','b2'); v=t[1]['b1']; s=undo(t,'b1','b2')
    a+= tape(s,'b1','b2')[1]['b1']==v; b+= tape(tape(s,'W','Y'),'b1','b2')[1]['b1']==v
say('undo offered: same result again without A, else with A',a==N and .2<b/N<.3,b/N)
# 9 x=3 is quantum: links as two-level pairs, contacts as projections
X_=np.array([[0,1],[1,0]],complex); sing=np.array([[0,1],[-1,0]],complex)/2**.5
def U(g): th=np.pi/3*g[0]; return np.diag([np.exp(-1j*th/2),np.exp(1j*th/2)]) @ (X_ if g[1] else np.eye(2))
def ket(g): return sing @ U(inv(g)).T       # (1 x U)|singlet>
def project(psi,i,j,g):
    k=ket(g); n=psi.ndim; r=np.tensordot(k.conj(),psi,((0,1),(i,j))); r=np.multiply.outer(k,r)
    rest=[m for m in range(n) if m not in(i,j)]; return np.transpose(r,np.argsort([i,j]+rest))
worst=0
for _ in range(300):
    c=[*range(6)];random.shuffle(c);L=[(c[2*k],c[2*k+1],random.choice(G)) for k in range(3)]
    psi=np.multiply.outer(np.multiply.outer(ket(L[0][2]),ket(L[1][2])),ket(L[2][2])); psi=np.transpose(psi,np.argsort(c)); s=Coarse(L)
    for _ in range(5):
        i,j=random.sample(range(6),2); ph=[project(psi,i,j,h) for h in H]; pr=[np.linalg.norm(z)**2 for z in ph]
        worst=max(worst,max(abs(p-q/4) for p,q in zip(pr,s.ch(3,i,j)))); v=random.choices(range(4),s.ch(3,i,j))[0]
        psi=ph[v]/pr[v]**.5; s.put(i,j,v)
say('x=3: 300 random histories of 5 contacts agree with matrices',worst<1e-9,f'{worst:.1e}')
print('all as expected' if all(ok) else 'NOT as expected')
