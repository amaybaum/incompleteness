"""OL: independent checks of law L (DA2). Own code; DA2's law.py/micro.py are only compared with it."""
import sys, os, itertools, random, time
from fractions import Fraction as F
from collections import defaultdict
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'depth', 'DA2'))
import law
t0=time.time(); ok=[]; random.seed(5)
def say(n,g,i=''): ok.append(bool(g)); print(('ok   ' if g else 'FAIL ')+n, i, f'[{time.time()-t0:.1f}s]', flush=True)
# group as pairs (k,f)=r^k s^f
def mul(a,b): return ((a[0]+(-b[0] if a[1] else b[0]))%6, a[1]^b[1])
def inv(a): return a if a[1] else ((-a[0])%6,0)
G=[(k,f) for f in (0,1) for k in range(6)]; H=[(1,0),(4,0),(5,1),(2,1)]; e=(0,0)
def wt(x,g): return 0 if g[1] else [4,x,4-x,0,4-x,x][g[0]]
def wts(x,g): return [wt(x,mul(inv(h),g)) for h in H]
def tab(x,g,d):
    c=0
    for v,w in enumerate(wts(x,g)):
        c+=w
        if d<c: return v
say('same table as DA2', all(set(H)==set(law.H) and [law.weights(x,g)[law.H.index(h)] for h in H]==wts(x,g) for x in range(5) for g in G), H==law.H)
H=law.H  # numbering of results as in DA2
def link(L):
    s={}
    for i,j,g in L: s[i]=(j,g); s[j]=(i,inv(g))
    return s
def put(s,i,j,v):
    t=dict(s)
    if s[i][0]!=j:
        a,b=s[i][0],s[j][0]; g=mul(mul(inv(s[i][1]),H[v]),s[j][1]); t[a]=(b,g); t[b]=(a,inv(g))
    t[i]=(j,H[v]); t[j]=(i,inv(H[v])); return t
def ch(x,s,i,j): return wts(x,s[i][1]) if s[i][0]==j else [1]*4
# --- 1 whole-world plans: acts outside the reader's ordinary past, carriers change hands, decisions on all records
def world(x,s0,plan,n):
    """exact chances of complete histories. plan(history)-> (who,(i,j)); who='hid' or 'vis'"""
    out=defaultdict(F); st=[((),s0,F(1))]
    while st:
        h,s,w=st.pop(); a=plan(h)
        if a is None: out[h]+=w; continue
        for v,c in enumerate(ch(x,s,*a[1])):
            if c: st.append((h+((a,v),),put(s,*a[1],v),w*F(c,4)))
    return out
def vis(D):
    o=defaultdict(F)
    for h,w in D.items(): o[tuple(z for z in h if z[0][0]=='vis')]+=w
    return o
good=True; moved=0
for seed in range(150):
    c=list(range(8)); random.shuffle(c); s0=link([(c[2*k],c[2*k+1],random.choice(G)) for k in range(4)]); x=random.choice((3,4))
    order=[random.choice('hv') for _ in range(5)]
    def mk(hidden,seed=seed):
        def plan(h):
            vi=[z for z in h if z[0][0]=='vis']; seq=order if hidden else [o for o in order if o=='v']
            if len(h)>=len(seq): return None
            keep=[8,6,5,4,3,3][len(vi)]            # the reader still uses 0..keep-1; the others were given away
            if seq[len(h)]=='v': return ('vis',tuple(random.Random(str((seed,'v',vi))).sample(range(keep),2)))
            return ('hid',tuple(random.Random(str((seed,'h',h))).sample(range(keep,8),2)))
        return plan
    if order[0]=='h': order[0]='v'
    A=vis(world(x,s0,mk(True),5)); B=vis(world(x,s0,mk(False),5))
    moved+=1; good&= A==B
say('acts of a second party on carriers the reader gave away, decisions on all records: silent',good and moved>100,moved)
# --- 2 simultaneous contacts: the chances need no order, the deterministic results do
diff=0; tot=0
s0=link([('a1','b1',(1,0)),('a2','b2',e)])
def det(s,x,i,j,D): return tab_(x,s[i][1],D) if s[i][0]==j else D
def tab_(x,g,d):
    c=0
    for v,w in enumerate(wts(x,g)):
        c+=w
        if d<c: return v
for Da in range(4):
    for Db in range(4):
        va=Da; vb=det(put(s0,'a1','a2',va),3,'b1','b2',Db); ub=Db; ua=det(put(s0,'b1','b2',ub),3,'a1','a2',Da)
        tot+=1; diff+= (va,vb)!=(ua,ub)
say('same digits, two orders of far contacts: results differ',diff>0,f'{diff} of {tot} digit pairs')
# --- 3 S: settings from records of further carriers, both pairs in one run, all runs counted
sA=[(1,-1,1,1),(-1,1,1,1)]; sB=(1,-1,1,1)
def S_free(x,gs):
    # one side: carriers c1..c4 (two contacts give two settings), other side d1..d4; links of c with d on purpose
    s=link([(p+a,p+b,g) for p in 'PQ' for a,b,g in (('a1','b1',(1,0)),('a2','b2',e))]+[(f'c{k}',f'd{k}',gs[k]) for k in range(4)])
    tot=[defaultdict(F),defaultdict(F)]; st=[(s,(),F(1))]
    while st:
        q,r,w=st.pop(); n=len(r)
        if n==8:
            for p in (0,1):
                X,Y=r[p]%2,r[2+p]%2; tot[p][X,Y,'n']+=w; tot[p][X,Y,'E']+=w*sA[X][r[4+p]]*sB[r[6+p]]
            continue
        P='PQ'[n%2]
        c= [('c0','c1'),('c2','c3'),('d0','d1'),('d2','d3')][n] if n<4 else ((P+'a1',P+'a2')[::-1 if r[n-4]%2 else 1] if n<6 else (P+'b1',P+'b2')[::-1 if r[n-4]%2 else 1])
        for v,k in enumerate(ch(x,q,*c)):
            if k: st.append((put(q,*c,v),r+(v,),w*F(k,4)))
    if any(not t[X,Y,'n'] for t in tot for X in (0,1) for Y in (0,1)): return None
    return [sum((-1 if X and Y else 1)*t[X,Y,'E']/t[X,Y,'n'] for X in (0,1) for Y in (0,1)) for t in tot], [sorted(set(t[X,Y,'n'] for X in (0,1) for Y in (0,1))) for t in tot]
res={3:[],4:[]}; never=0
for x in (3,4):
    for _ in range(12):
        r=S_free(x,[random.choice(G) for _ in range(4)])
        if r: res[x].append(r)
        else: never+=1
uneven=[r for r in res[3] if any(z!=[F(1,4)] for z in r[1])]
say('S per setting pair, settings = records of far-linked further carriers, both pairs in one run: 9/4 and 3 where all four occur',
    all(r[0]==[F(9,4)]*2 for r in res[3]) and all(r[0]==[3,3] for r in res[4]) and res[3] and res[4],(len(res[3]),len(res[4])))
say('... but then the two settings can depend on each other',uneven and never>0,(f'{never} of 24: some setting pair never occurs',[list(map(str,z)) for z in uneven[0][1]]))
# --- 4 can a reader make the pairs? relation a-b from three noted contacts, start links unknown
rel=defaultdict(F)
for h1,h2,v in itertools.product(range(4),repeat=3):
    s=link([('a','x',e),('c','y',e),('b','z',e),('d','w',e)])
    for (i,j,r) in (('a','c',h1),('d','b',h2),('c','d',v)): s=put(s,i,j,r)
    rel[s['a'][1]]+=F(1,64)
say('preparable from any start by noted contacts: relation 60 (one contact, 1/4) and 0 (three contacts)',rel[e]>0 and s['a'][0]=='b',f'chance of 0: {rel[e]}')
def bestS(x,g1,g2):
    M={}
    for X,Y in itertools.product((0,1),repeat=2):
        s=link([('a1','b1',g1),('a2','b2',g2)]); a=('a1','a2')[::-1 if X else 1]; b=('b1','b2')[::-1 if Y else 1]
        M[X,Y]=[[F(k,16) for k in ch(x,put(s,*a,v),*b)] for v in range(4)]
    best=0
    for f0,f1 in itertools.product(itertools.product((1,-1),repeat=4),repeat=2):
        E=lambda Y,X,f:[sum(f[v]*M[X,Y][v][u] for v in range(4)) for u in range(4)]
        A0,A1,B0,B1=E(0,0,f0),E(0,1,f1),E(1,0,f0),E(1,1,f1)
        best=max(best,sum(abs(A0[u]+A1[u])+abs(B0[u]-B1[u]) for u in range(4)))
    return best
allS={x:defaultdict(int) for x in (3,4)}
for x in (3,4):
    for g1 in G: allS[x][bestS(x,g1,e)]+=1
say('best S over the relative relation, x=3 and 4',max(allS[3])==F(9,4) and max(allS[4])==3,{x:{str(k):n for k,n in d.items()} for x,d in allS.items()})
cr=[]
for v1,v2 in itertools.product(range(4),repeat=2):
    s=link([('a1','c1',e),('a2','c2',(1,0)),('d1','b1',e),('d2','b2',e)]); s=put(put(s,'c1','d1',v1),'c2','d2',v2)
    cr.append(bestS(3,s['a1'][1],s['a2'][1]))
say('crossed partners, all 16 middle results: mean of the best S',sum(cr)/16==F(17,8) and set(cr)=={2,F(9,4)},str(sum(cr)/16))
# --- 5 ANY leak of the used digit beside v signals
rk=[]
for phi in itertools.product((0,1),repeat=4):
    if len(set(phi))==1: continue
    # B's own contact, links to A with relation 0. Without A: v=D. With A: v=table(h_u,D), u even
    rk.append(sum(F(1,16) for u in range(4) for D in range(4) if phi[tab_(3,H[u],D)]!=phi[D]))
say('result plus any two-valued function of the used digit: chance of a pair impossible without A',min(rk)>0,f'{min(rk)} to {max(rk)}')
# --- 6 counterexample to "D not even => signal" and to "known strings: full signal"
def dead(x,odd,n=6,cap=20000):
    """all digits 0 for ever, start links odd turns: every reachable pattern, every contact"""
    c=range(n); seen=set(); res=set(); todo=[]
    for g in itertools.product(odd,repeat=n//2): todo.append(link([(2*k,2*k+1,g[k]) for k in range(n//2)]))
    while todo and len(seen)<cap:
        s=todo.pop(); k=tuple(sorted(s.items()))
        if k in seen: continue
        seen.add(k)
        for i,j in itertools.permutations(c,2):
            v=det(s,x,i,j,0); res.add(v); todo.append(put(s,i,j,v))
    return res,len(seen),not todo
a=dead(3,[(1,0),(3,0),(5,0)]); b=dead(3,[(0,0)])
say('law L, all digits 0 and known, odd turns: every result 0 for every pattern, so silent',a[0]=={0} and a[2],a)
say('same digits, links with relation 0: some result changes',b[0]!={0},b)
# --- 7 correlated digits: B's digit known, A's too: signal of theorem 5 can vanish or be full
full=[(u,d) for u in range(4) for d in range(4) if tab_(3,H[u],d)==d]
say('known far digit u: B\'s result unmoved for these (u,d)',len(full)==4,full)
# --- 8 twin: nonnegative chances, sum 1, all g, and real x
say('x=0..4: weights >= 0, sum 4 for every relation',all(min(wts(x,g))>=0 and sum(wts(x,g))==4 for x in range(5) for g in G))
curve=[(F(k,4),bestS(F(k,4),(1,0),e)) for k in range(8,17)]
say('S against x (x need not be whole with finer digits)',curve[4][1]==F(9,4) and curve[-1][1]==3,[(str(a),float(b)) for a,b in curve])
print('all as expected' if all(ok) else 'NOT as expected')
