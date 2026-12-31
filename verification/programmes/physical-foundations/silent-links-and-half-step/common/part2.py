# ==== part 2: remove the ingredients one at a time ====
def cum(ps,u):                                            # known digit u in [0,1): the answer is certain
    for k,p in enumerate(ps):
        if u<p: return k
        u-=p
U=[F(2*k+1,200) for k in range(100)]
# --- (a) digits known to the readers, law and list of contacts as in Q
def ans(W,w,op,u):
    o=W.do(w,op); k=cum([p for _,p,_ in o],u); return o[k][0],o[k][2]
def run(W,w,ops,us):
    r=()
    for op,u in zip(ops,us): a,w=ans(W,w,op,u); r+=(a,)
    return r
t=mI; w={0:('l',t,1,0),1:('l',t,0,0)}
dep=max(F(sum(run(Wq,w,[('q',0,n),('q',1,m)],(v,u))[1]!=ans(Wq,w,('q',1,m),u)[0] for u in U for v in U[::10]),1000) for n in D[::4] for m in D[::4])
ok('digits known, in Q: share of runs in which B can see that A asked',dep==F(1,2),dep)
def shown(ops,us,hs): return max(len({run(Wq,{0:('d',a,0),1:('d',h,0)},ops,u) for a in D}) for u in us for h in hs)
c1=shown([('q',0,D[0]),('q',0,D[4])],[(u,v) for u in U[::7] for v in U[::7]],[D[0]]); c2=max(shown([('c',0,1,b)],[(u,) for u in U[::3]+[F(11,200)]],D[::5]) for b in (0,1))
ok('digits known: one carrier told apart by single questions / with a known helper',(c1,c2)==(2,3),(c1,c2))
ok('digits known: signs of the lines and the half-step are untouched (they are in the list of relations)',lines(Wq)==sg['Q'] and H in Wq.acts)
# --- (b) one more contact that shows nothing and needs no digit: copy a content into an empty place (one-way)
def copy_ab(aq):
    w={0:('l',I,1,0),1:('l',I,0,0)}; tot=F(0)
    for o,p,y in (Wt.Q(w,0,aq) if aq else [(0,F(1),w)]):
        for o1,p1,y1 in Wt.Q(y,1,D[4]):
            c=y[1]; q=F(1,2) if c[0]=='l' else (1+F(dot(c[1],D[4]),25))/2       # copy of the half as it stood
            tot+=p*p1*(q if o1>0 else 1-q)
    return tot
ok('copy contact added: two copies agree if A asked z / x',(copy_ab(D[4]),copy_ab(D[0]))==(1,F(1,2)),(copy_ab(D[4]),copy_ab(D[0])))
# --- (c) ask-once world: nothing fresh is mixed in at any contact; shared even digit m, spent by asking
def once(first,x,y,m): 
    a,b=(m,(m+x*y)%2) if first=='A' else ((m+x*y)%2,m); return a,b
s4=all((sum(once(f,x,y,m)))%2==x*y for f in 'AB' for x in (0,1) for y in (0,1) for m in (0,1))
si=all(sum(once(f,x,y,m)[1] for m in (0,1))==1 and sum(once(f,x,y,m)[0] for m in (0,1))==1 for f in 'AB' for x in (0,1) for y in (0,1))
halves=[(m,x) for m in (0,1) for x in (0,1)]; cp=max(len({(m+x*y)%2 for m,x in halves}) for y in (0,1))
ok('ask-once world: S = 4, silent, two told apart, no fresh push at any contact',s4 and si and cp==2)
ok('ask-once world, m known: B sees x',once('A',1,1,0)[1]!=once('A',0,1,0)[1])
# --- (d) worlds of stored digits (one-to-one contact, unknown or known push)
def ask(c,q,h): return c[q],tuple(v^(h if k!=q else 0) for k,v in enumerate(c))       # c=(x,z,y)
def joint(c,q,h): r=c[0][q]^c[1][q]; return r,tuple(tuple(v^(h if k!=q else 0) for k,v in enumerate(d)) for d in c)
def recs(c,f,qs,push):
    out=set()
    for hs in itertools.product(push,repeat=len(qs)):
        s=c; r=()
        for q,h in zip(qs,hs): a,s=f(s,q,h); r+=(a,)
        out.add(r)
    return frozenset(out)
toy=[(x,z,x^z) for x in (0,1) for z in (0,1)]; free=list(itertools.product((0,1),repeat=3))
cp=lambda S,f,push,L: max(pack({recs(c,f,qs,push) for c in S}) for k in range(1,L+1) for qs in itertools.product(range(3),repeat=k))
r=[cp(toy,ask,(0,1),3),cp(free,ask,(0,1),3),cp([(a,b) for a in free for b in free],joint,(0,1),3),cp(toy,ask,(0,),3),cp(free,ask,(0,),3)]
ok('stored digits: two-digit, three-digit carrier, pair of three-digit ones (joint) with unknown push; then the first two with known push',r==[2,2,8,4,8],r)
# --- (e) uneven supply: rates. Same e for all contacts, or for one kind of contact only
def grade(W,e,b=5,h=(3,0,4)):                              # sum over records of the best chance; one carrier, known tilted helper, pair test
    G=lambda x:x+4*e*x*(1-x); tot=0                       # (best base and helper found by a search over all 6 x 30)
    for v in range(4):
        mx=0
        for a in D:
            p=[(1+F(dot(a,app(t,h)),25))/4 for t in W.bases[b]]; c0=sum(p[:v],F(0)); mx=max(mx,G(c0+p[v])-G(c0))
        tot+=mx
    return tot
rows=[]
for e in (F(0),F(1,20),F(1,10),F(1,5)):
    X=World('',mO,O,e=e); q=sum(max(p for a in D for o,p,_ in X.Q({0:('d',a,0)},0,D[0]) if o==s) for s in (1,-1))
    rows.append((str(e),str(silent_q(X)),str(round(float(grade(Wq,e)-2),4)),str(q-2)))
ok('uneven e: signal, surplus of capacity (with helper, graded), surplus of capacity by single questions',all(F(r[1])==2*F(r[0]) and F(r[3])==0 for r in rows) and all(0<float(r[2])<3*float(F(r[0]))**2 for r in rows[1:]) and float(rows[0][2])==0,rows)
# --- (f) twin with S = 4: labels x,z,b1,b2,y ; f = table of certain relations
f5=[[1,0,1,1,0],[0,1,1,-1,0],[1,1,1,0,0],[1,-1,0,1,0],[0,0,0,0,1]]
def sp(im): return tuple(tuple((1 if im[j]>0 else -1) if abs(im[j])-1==i else 0 for j in range(5)) for i in range(5))   # column j -> im[j]
H5=sp((2,-1,-4,3,5)); Kx=sp((1,-2,4,3,-5)); M5=sp((2,1,3,-4,5)); I5=sp((1,2,3,4,5)); n5=range(5)
m5=lambda a,b: tuple(tuple(sum(a[i][k]*b[k][j] for k in n5) for j in n5) for i in n5); a5=lambda a,v: tuple(sum(a[i][k]*v[k] for k in n5) for i in n5)
Ky=m5(H5,H5); Kz=m5(Kx,Ky); V5=[I5,Kx,Ky,Kz]
f=lambda c,e: sum(c[i]*f5[i][j]*e[j] for i in n5 for j in n5)
ok('twin: half-step, its square, mirror keep the table of relations',all(f(a5(g,u),a5(g,v))==f(u,v) for g in (H5,Kx,M5) for u in I5 for v in I5) and all(sum(g[i][j] for g in V5)==0 for i in n5 for j in n5))
class Twin:
    def __init__(s,X): s.B=[tuple(V5),tuple(m5(X,v) for v in V5)]; s.G=set(s.B[0])|set(s.B[1])
    def chi(s,g): return F(int(g==I5)) if g in s.B[0] else F(1+g[4][4],4)
    def do(s,w,op):
        out=[]
        if op[0]=='q':
            _,i,n=op; c=w[i]
            for o in (1,-1):
                p=F(1,2) if c[0]=='l' else F(1+o*f(c[1],n),2); nn=tuple(o*x for x in n)
                if p:
                    y=dict(w)
                    if c[0]=='l': y[c[2]]=('d',a5(tr(c[1]),nn))
                    y[i]=('d',nn); out.append((o,p,y))
            return out
        _,i,j,b=op; c,e=w[i],w[j]
        for v,t in enumerate(s.B[b]):
            own=c[0]=='l' and c[2]==j
            p=s.chi(m5(tr(t),c[1])) if own else F(1+f(c[1],a5(t,e[1])),4) if c[0]==e[0]=='d' else F(1,4)
            if not p: continue
            y=dict(w)
            if not own:
                if c[0]=='l' and e[0]=='l': r=m5(m5(tr(c[1]),t),e[1]); y[c[2]]=('l',r,e[2]); y[e[2]]=('l',tr(r),c[2])
                elif c[0]=='l': y[c[2]]=('d',a5(tr(c[1]),a5(t,e[1])))
                elif e[0]=='l': y[e[2]]=('d',a5(tr(e[1]),a5(tr(t),c[1])))
            y[i]=('l',t,j); y[j]=('l',tr(t),i); out.append((v,p,y))
        return out
    tree=World.tree; table=World.table
N5=list(I5); D5=[tuple(s*x for x in v) for v in I5 for s in (1,-1)]
lk=lambda *P:{k:v for i,j,g in P for k,v in ((i,('l',g,j)),(j,('l',tr(g),i)))}
res={}
for nm,X in (('half-step',H5),('mirror',M5)):
    W=Twin(X); G=sorted(W.G); good=all(m5(a,b) in W.G for a in G for b in G) and all(m5(m5(g,k),tr(g)) in W.G and W.chi(m5(m5(g,k),tr(g)))==W.chi(k)==W.chi(tr(k)) for g in G for k in G); n=0
    P=[(lk((0,1,g)),('q',0,a),('q',1,b)) for g in G for a in N5 for b in N5]
    P+=[({**lk((0,1,g)),2:('d',d)},('q',0,a),('c',1,2,b)) for g in G for d in D5[::3] for a in N5 for b in (0,1)]
    P+=[(lk((0,1,g),(2,3,k)),('q',0,a),('c',1,2,b)) for g in G for k in G for a in N5 for b in (0,1)]
    P+=[(lk((0,1,g),(2,3,k)),('c',0,2,a),('c',1,3,b)) for g in G for k in G for a in (0,1) for b in (0,1)]
    P+=[({**lk((0,1,g)),2:('d',d),3:('d',e)},('c',0,2,a),('c',1,3,b)) for g in G for d in D5[::3] for e in D5[1::3] for a in (0,1) for b in (0,1)]
    P+=[(lk((0,1,G[1]),(2,3,k),(4,5,g)),('c',1,2,a),('c',3,4,b)) for g in G for k in G for a in (0,1) for b in (0,1)]
    P+=[({**lk((0,1,g),(2,3,k)),4:('d',d)},('c',1,2,a),('c',3,4,b)) for g in G for k in G for d in D5[::3] for a in (0,1) for b in (0,1)]
    for p in P: n+=swap_ok(W,*p)
    E=lambda a,b: sum(p*r[0]*r[1] for r,p in W.table(lk((0,1,I5)),[('q',0,N5[a]),('q',1,N5[b])]).items())
    cs=[{0:('d',a),1:('d',b)} for a in D5 for b in D5]+[lk((0,1,g)) for g in G]
    T1=[('c',0,1,0),('c',0,1,1)]+[('q',i,v) for i in (0,1) for v in N5]
    cc=max(pack(supports(W,cs,list(o))) for k in (1,2) for o in itertools.product(T1,repeat=k)); c1=max(pack({frozenset(W.table({0:('d',a)},[('q',0,u),('q',0,v)])) for a in D5}) for u in N5 for v in N5)
    l1={g[0][0]*g[1][1]*g[4][4] for g in G if g[0][0]}; l2={g[0][1]*g[1][0]*g[4][4] for g in G if g[0][1]}
    res[nm]=(good and n==len(P),E(0,2)+E(0,3)+E(1,2)-E(1,3),c1,cc,l1,l2)
ok('twin with half-step: silent, S = 4, told apart 2 and 4, lines',res['half-step']==(True,4,2,4,{1},{-1}),res['half-step'])
ok('twin with mirror: the same, lines',res['mirror']==(True,4,2,4,{1},{1}),res['mirror'])
print('time',round(time.time()-T0,1))
