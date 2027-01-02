"""Checks of world W (world.py). 'exact' = fractions; 'float' = matrices as an independent control (1e-9)."""
import random, time, itertools, sys
import numpy as np
import world as W
from world import *
t0=time.time(); rng=random.Random(7); bad=0
def ok(n,c,x=''):
    global bad; bad+=not c; print(('ok   ' if c else 'FAIL ')+n,x,'[%.0fs]'%(time.time()-t0),flush=True)
z,x_,b1,b2=(0,0,5),(5,0,0),(3,0,4),(-3,0,4); Q=lambda d:('q',L.index(d)); T0=((1,0,0),(0,-1,0),(0,0,1))
ID=next(i for i,b in enumerate(BASES) if T0 in b); Lf,Rt=('L',),('R',)

# ---- A. the law is a function on configurations with mutual links, and keeps them mutual (complete lists, exact)
def branches(S):
    out=[]; path=[]
    while True:
        i=[0]
        def pick(x,k):
            if i[0]==len(path): path.append([j for j,n in enumerate(k) if n][::-1])
            i[0]+=1; return path[i[0]-1][-1]
        out.append(tick(S,pick))
        while path and len(path[-1])==1: path.pop()
        if not path: return out
        path[-1].pop()
def contents(n,dirs,rels):
    """all contents of places 0..n-1 with mutual links"""
    def go(x,C):
        if x==n: yield dict(C); return
        if x in C: yield from go(x+1,C); return
        yield from go(x+1,C)
        for d in dirs: yield from go(x+1,{**C,x:('d',d)})
        for y in range(x+1,n):
            if y not in C:
                for r in rels: yield from go(x+1,{**C,**linked(x,y,r)})
    yield from go(0,{})
def keep(C,cmds):
    global nb; S=(C,{},{x:(c,) for x,c in enumerate(cmds) if c},{})
    for D,R,_,_ in branches(S):
        nb+=1
        if not mutual(D) or len(D)!=len(C): return False
    return True
RS=set(REL); LS=set(L)
ok('A0 lists closed: 13,824 products of three relations, 720 turned directions; all shares whole and none negative',all(mul(mul(a,b),c) in RS for a in REL for b in REL for c in REL) and all(app(t,d) in LS and tr(t) in RS for t in REL for d in L)
   and all(50+2*dot(a,b)>=0 for a in L for b in L) and all(sum(25+dot(a,app(t,b)) for t in B)==100 and min(25+dot(a,app(t,b)) for t in B)>=0 for B in BASES for a in L for b in L))
nb=n=0; g=True
for C in contents(4,[b1],[REL[0],REL[7]]):
    for cm in itertools.product((None,Q(z),('c',ID),Lf,Rt),repeat=4):
        if any(c and x not in C for x,c in enumerate(cm)): continue
        n+=1; g&=keep(C,cm)
ok('A1 4 places, all occupations and links, all command rows: one next configuration per digit choice, links mutual',g,f'{n} rows, {nb} next configurations')
nb=n=0
for C in contents(3,L,REL):
    for cm in ((Q(b1),None,None),(('c',ID),None,Lf),(Rt,('c',ID),None)):
        n+=1; g&=keep(C,cm)
ok('A2 3 places, all 54 contents, three command rows',g,f'{n} rows, {nb} next configurations')

# ---- B. random worlds: digits given one by one, order of tests, shift of the whole world
def rworld(rng,occ,links):
    occ=list(occ); rng.shuffle(occ); C={}
    for _ in range(links):
        if len(occ)>=2: a,b=occ.pop(),occ.pop(); C.update(linked(a,b,rng.choice(REL)))
    for a in occ: C[a]=('d',rng.choice(L))
    return C
def rcmd(rng,qs):
    c=lambda: rng.choice([None,('q',rng.choice(qs)),('q',rng.choice(qs)),('c',rng.randrange(6)),('c',rng.randrange(6)),Lf,Rt])
    return ('if',c(),c()) if rng.random()<.25 else c()
def prog(rng,places,T,qs): return {p:[rcmd(rng,qs) for _ in range(T)] for p in places}
rq=lambda: [rng.randrange(30) for _ in range(3)]
g=0;N=150
for _ in range(N):
    C=rworld(rng,rng.sample(range(7),6),rng.randint(1,3)); P=prog(rng,range(7),2,rq()); full=lambda S:(tuple(sorted(S[0].items())),tuple(sorted(S[1].items())))
    a=run(C,P,2,full); orders=[lambda g:sorted(g,reverse=True),lambda g:rng.sample(sorted(g),len(g))] ; same=True
    # a random order must be fixed inside one run: use a fixed random ranking of places
    rk={p:rng.random() for p in range(-9,20)}; orders[1]=lambda g:sorted(g,key=rk.get)
    for o in orders: same&=run(C,P,2,full,o)==a
    g+=same
ok('B1 order of the tests inside a chain: single runs change, chances and final contents never',g==N,f'{g}/{N}')
s7=lambda C,k:{x+k:c for x,c in C.items()}; g=0
for _ in range(60):
    C=rworld(rng,rng.sample(range(7),5),2); P=prog(rng,range(7),3,rq()); k=rng.choice((1,-3,1000))
    u=run(C,P,2,see(range(-2,9))); v=run(s7(C,k),s7(P,k),2,see(range(-2+k,9+k))); g+=u==v
ok('B2 a world shifted by 1, -3 or 1000 places does the same',g==60)
S1=run(linked(0,4,T0),{0:[Q(z)]},1,see([0,4])); d1={}
for u in range(100):
    S=tick((linked(0,4,T0),{},{0:(Q(z),)},{}),by_digits({0:[u]},0)); h=(see([0,4])(S),); d1[h]=d1.get(h,0)+F(1,100)
ok('B3 exact chances = counting the 100 digit values',S1==d1)

# ---- C. against matrices: same visible rule, contents replaced by one density matrix (float)
SG=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.array([[1,0],[0,-1]],complex)]
RD=lambda d:(np.eye(2)+sum(d[i]*SG[i] for i in range(3))/5)/2
RT=lambda t:(np.eye(4)+sum(t[i][j]*np.kron(SG[i],SG[j]) for i in range(3) for j in range(3)))/4
def big(op,sites,n):
    rest=[i for i in range(n) if i not in sites]; k=len(sites); inv=np.argsort(list(sites)+rest)
    return np.kron(op,np.eye(2**(n-k))).reshape([2]*(2*n)).transpose(list(inv)+[n+i for i in inv]).reshape(2**n,2**n)
def qrun(C,plan,T,xs):
    xs0=sorted(C); n=len(xs0); nm={x:i for i,x in enumerate(xs0)}; r=np.eye(1); od=[]
    for x in xs0:
        if C[x][0]=='d': r=np.kron(r,RD(C[x][1])); od.append(nm[x])
        elif number(C[x][2])>0: r=np.kron(r,RT(C[x][1])); od+=[nm[x],nm[x+number(C[x][2])]]
    inv=np.argsort(od); r=r.reshape([2]*(2*n)).transpose(list(inv)+[n+i for i in inv]).reshape(2**n,2**n); out={}
    def go(r,at,rec,t,h):
        if t==T: out[h]=out.get(h,0)+np.trace(r).real; return
        cmd=commands(at,rec,{x:p[t:] for x,p in plan.items()}); te=valid(at,cmd); mv=moves(at,cmd)
        def tests(r,todo,new):
            if np.trace(r).real<1e-12: return
            if not todo:
                R={**rec,**new}; to=lambda x:mv.get(x,x); a={to(x):i for x,i in at.items()}; R2={x:v for x,v in R.items() if x not in at}
                for x in at: R2[to(x)]=R.get(x,0)
                for x in mv:
                    if x not in mv.values(): R2[x]=0
                return go(r,a,R2,t+1,h+(tuple((x in a,R2.get(x,0),(new.get(x,0),) if x in at or x in new or x in seen else ()) for x in xs),))
            x=todo[0]; c=cmd[x]
            ps=[(2,RD(L[c[1]])),(1,RD(neg(L[c[1]])))] if c[0]=='q' else [(3+v,RT(t_)) for v,t_ in enumerate(BASES[c[1]])]
            for v,p in ps: P=big(p,[at[y] for y in te[x]],n); tests(P@r@P,todo[1:],{**new,x:v})
        seen=set(xs); tests(r,sorted(te),{})
    go(r,nm,{},0,()); return {h:p for h,p in out.items() if p>1e-11}
def norm(d):
    o={}
    for h,p in d.items():
        k=tuple(tuple((a,b,c or (0,)) for a,b,c in e) for e in h); o[k]=o.get(k,0)+p
    return o
g=0;N=70
for _ in range(N):
    C=rworld(rng,rng.sample(range(6),4),rng.choice((1,2,2))); P=prog(rng,range(6),3,rq())
    a=norm(run(C,P,3,see(range(-1,7)))); q=norm(qrun(C,P,3,range(-1,7))); g+=set(a)==set(q) and all(abs(float(a[h])-q[h])<1e-9 for h in a)
ok('C1 whole programs with moves, decisions, several tests per tick = matrices (float)',g==N,f'{g}/{N}')

# ---- D. speed of ordinary news, silence beyond it (exact)
sy=('e',None,('q',0),('c',0),Lf,Rt); seen2=set(); g=True; tab={}
for row in itertools.product(sy,repeat=6):
    C={x:('d',z) for x,c in enumerate(row) if c!='e'}; cmd={x:c for x,c in enumerate(row) if c not in ('e',None)}; te=valid(C,cmd); mv=moves(C,cmd); occ={mv.get(x,x) for x in C}
    o=tuple((x in te,x in occ) for x in range(6)); k=row[1:]
    if k in tab:
        if o[3:]!=tab[k][3:]: g=False
        if o[2]!=tab[k][2]: seen2.add(k)
    else: tab[k]=o
ok('D1 one tick, all 46,656 rows of six places: a change at place 0 is seen at 2 at most, and sometimes there',g and len(seen2)>0)
g=0;N=0
for j in range(170):
    T=rng.choice((1,2,3)); gap=2*T; near=range(0,2); far=range(2+gap,6+gap); mid=range(2,2+gap)
    occ=[0]+([1] if rng.random()<.6 else [])+[p for p in mid if rng.random()<.5][:3]+rng.sample(list(far),3 if T<3 else 2)
    C=rworld(rng,occ,rng.choice((1,2,3))); qs=rq(); B=prog(rng,range(2,6+gap),T,qs); ref=None
    for a in range(3):
        P=dict(B) if a==0 else {**B,**prog(rng,near,T,qs)}; d=run(C,P,T,see(far)); ref=ref or d; N+=1; g+=d==ref
ok('D2 acts at places 0,1; everything visible farther than 2 places per tick: no chance changes, crowded middle included',g==N,f'{N} runs')
r=[run({i:('d',z) for i in range(1,61)},{i:[c if i==1 else Lf] for i in range(1,61)},1,lambda S:tuple(p in S[0] for p in range(3,62))) for c in (None,Lf)]
ok('D3 (review E1) a full row of 60 told "left": same picture from place 3 on, in the same tick',r[0]==r[1])

# ---- E. two pairs, S, crossing; settings made inside the law by the records of other carriers (exact, every run counted)
sg=lambda r:1 if r==2 else -1
def relabel(T,b):   # which of b1,b2 (with sign) the question asked counts as, given the relation told by the sources' records
    v=app(T0,app(T,(b1,b2)[b])); return next((k,s) for k,q in ((0,b1),(1,b2)) for s in (1,-1) if v==tuple(s*i for i in q))
def Sval(rows):     # rows: (chance, a, A, b, B, relation)
    e={}
    for p,a,A,b,B,T in rows:
        k,s=relabel(T,b); y=e.setdefault((a,k),[0,0]); y[0]+=p*A*B*s; y[1]+=p
    return sum((-1 if k==(1,1) else 1)*v[0]/v[1] for k,v in e.items()),{v[1] for v in e.values()}
rel=lambda rec:BASES[ID][rec-3]
# one block of 6 places: setters at 1 and 4, pair at 2,3. A setter that leaves makes room; the half then moves and meets another question
def block(o): return {o+i:('d',z) for i in (1,2,3,4)},{o+1:[Q(x_),('if',None,Lf),None,Q(z)],o+2:[('c',ID),None,Lf,Q(x_)],o+3:[None,None,Rt,Q(b1)],o+4:[Q(x_),('if',None,Rt),None,Q(b2)]}
def read(o,h):
    fst=dict(zip(range(o,o+6),h[0])); lst=dict(zip(range(o,o+6),h[-1])); T=rel(fst[o+2][2][0])
    a=int(lst[o+2][2][0]>0); A=sg(lst[o+1+a][2][0]); b=int(lst[o+3][2][0]==0); B=sg(lst[o+3+b][2][0]); return a,A,b,B,T
C,P=block(0); C2,P2=block(6); two=run({**C,**C2},{**P,**P2},4,see(range(12)))
rows=[(p,read(0,[e[:6] for e in h]),read(6,[e[6:] for e in h])) for h,p in two.items()]
s1=Sval([(p,)+u for p,u,v in rows]); s2=Sval([(p,)+v for p,u,v in rows]); m1={};m2={};m12={}
for p,u,v in rows: m1[u]=m1.get(u,0)+p; m2[v]=m2.get(v,0)+p; m12[u,v]=m12.get((u,v),0)+p
ok('E1 two pairs side by side, settings made inside: S = 14/5 each, each pair of settings 1/4, pairs independent',s1==s2==(F(14,5),{F(1,4)}) and all(m12.get((u,v),0)==m1[u]*m2[v] for u in m1 for v in m2),f'{len(two)} histories, S = {s1[0]}, {s2[0]}')
C={i:('d',z) for i in range(1,7)}
P={1:[Q(x_),('if',None,Lf),None,Q(z)],2:[('c',ID),None,Lf,Q(x_)],3:[None,None,('c',ID)],4:[('c',ID)],5:[None,None,Rt,Q(b1)],6:[Q(x_),('if',None,Rt),None,Q(b2)]}
rows=[]
for h,p in run(C,P,4,see(range(8))).items():
    T=mul(mul(rel(h[0][2][2][0]),rel(h[2][3][2][0])),rel(h[0][4][2][0])); l=h[-1]
    a=int(l[2][2][0]>0); b=int(l[5][2][0]==0); rows.append((p,a,sg(l[1+a][2][0]),b,sg(l[5+b][2][0]),T))
s=Sval(rows); ok('E2 crossing: the far halves of two pairs, settings made inside: S = 14/5, all runs',s==(F(14,5),{F(1,4)}))
ok('E3 control 1,1,1,1/2 not among the tables',not any(dot(a,b)==dot(a,c)==dot(d,b)==25!=dot(d,c) for a in L for b in L if dot(a,b)==25 for c in L if dot(a,c)==25 for d in L))

# ---- F. the start conditions and the two prohibitions are needed; other attacks of the review
one={0:('l',T0,column(4)),4:('d',z)}; far4=lambda S:S[1].get(4,0)
r=[run(one,{0:[a],4:[None,Q(z)]},2,far4) for a in (None,Q(x_))]
ok('F1 (E2) one-way link: excluded by the start condition; it would signal',not mutual(one) and r[0]!=r[1])
def nolaw():
    try: run({0:('l',T0,column(4))},{0:[Q(x_)]},1,far4); return False
    except BadStart: return True
ok('F2 (E2) link to an empty place: excluded by the start condition; no next configuration',nolaw() and not mutual({0:('l',T0,column(4))}))
C={0:('d',z),**linked(3,7,T0)}
def walk(a,n): return run(C,{0:[None]*(n+1)+[Q(z)],3:[None]*n+[a],7:[Rt]*n},n+2,lambda S:S[1].get(0,0))[(0,)*(n+1)+(2,)]
ok('F3 (E5) a half walks 40 places: the partner stays its partner, place 0 untouched',walk(None,40)==walk(Q(x_),40)==1)
def copy(a):        # forbidden contact: B duplicates the content of his half, then asks both
    s=F(0); Cp=linked(0,5,T0)
    for u in range(0,100,2):
        S=tick((Cp,{},{0:(Q(a),)},{}),by_digits({0:[u]},0)); d=S[0][5][1]; p=F(50+2*dot(z,d),100); s+=F(1,50)*(p*p+(1-p)*(1-p))
    return s
ok('F4 (E4) a contact that copies a content would signal: agreement 1 or 1/2',(copy(z),copy(x_))==(1,F(1,2)))
def shown(act):     # forbidden contact: B is shown A's waiting digit
    s=0
    for u in range(100):
        for v in range(0,100,2):
            S=tick((linked(0,5,T0),{},{0:(Q(z),) if act else (None,),5:(None,Q(z))},{}),by_digits({0:[u]},0)); S=tick(S,by_digits({5:[v]},0)); s+=S[1][5]==(2 if u<50 else 1)
    return F(s,5000)
ok('F5 a contact that shows a waiting digit would signal: guess 1/2 or 1',(shown(0),shown(1))==(F(1,2),1))
g=n=0
for _ in range(1500):
    k=rng.choice((4,5,6))
    # places 0,1 | 4,5 | 8,9: any test on one block, any on another
    pl=[0,1,4,5,8,9][:k]; C=rworld(rng,pl,rng.randint(1,k//2)); bl=[b for b in (0,4,8) if b in C]; a,b=rng.sample(bl,2)
    cm=lambda p:('c',rng.randrange(6)) if p+1 in C and rng.random()<.6 else ('q',rng.randrange(30))
    ca,cb=cm(a),cm(b); f=lambda S:(tuple(sorted(S[0].items())),S[1].get(a,0),S[1].get(b,0)); n+=1
    u=run(C,{a:[ca],b:[None,cb]},2,f); v=run(C,{a:[None,ca],b:[cb]},2,f); w=run(C,{a:[ca],b:[cb]},1,f)
    e=lambda d:{h[-1]:sum(p for hh,p in d.items() if hh[-1]==h[-1]) for h in d}; g+=e(u)==e(v)==e(w)
ok('F6 any two tests on different carriers: first, second or same tick, same chances and final contents',g==n,f'{n} cases')
print('all as expected' if not bad else f'{bad} FAILED')
