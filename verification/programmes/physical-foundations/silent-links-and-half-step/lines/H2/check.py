# H2: sign-free worlds against the quantum sign.  Own code; exact; no Hilbert space used except the integer phase table of the Pauli rule.
import itertools, sys, time, random
T0=time.time(); BAD=[]
def ok(name,c,info=''):
    print(('ok   ' if c else 'FAIL ')+name+(' | '+str(info) if info!='' else ''));
    if not c: BAD.append(name)
# ---------- 1. signed exchanges of the three questions: 48 acts ----------
S3=list(itertools.permutations(range(3)))
B3=list(itertools.product((0,1),repeat=3))
ALL=[(p,s) for p in S3 for s in B3]               # question i becomes question p[i], answer turned if s[i]
def mul(g,h): return (tuple(h[0][g[0][i]] for i in range(3)), tuple(g[1][i]^h[1][g[0][i]] for i in range(3)))
def par(p): return sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))%2
def flips(g): return sum(g[1])%2
def det(g): return par(g[0])^flips(g)              # 0 proper turn, 1 improper
ID=((0,1,2),(0,0,0)); X,Y,Z=0,1,2
kick={X:((0,1,2),(0,1,1)),Y:((0,1,2),(1,0,1)),Z:((0,1,2),(1,1,0))}
O=[g for g in ALL if det(g)==0]; TD=[g for g in ALL if flips(g)==0]; T=[g for g in O if flips(g)==0]; TH=[g for g in ALL if par(g[0])==0]
M=((2,1,0),(0,0,0)); H=((2,1,0),(0,0,1)); INV=((0,1,2),(1,1,1))
def closed(G): S=set(G); return all(mul(a,b) in S for a in G for b in G)
ok('cube: 24 proper turns; toy acts 24; common 12',(len(O),len(TD),len(T))==(24,24,12) and all(map(closed,(O,TD,T,TH))))
ok('mirror M is improper, order 2, in the toy group only', det(M)==1 and mul(M,M)==ID and M in TD and M not in O)
ok('half step H is a proper turn, square = kick of Y, not in the toy group', det(H)==0 and mul(H,H)==kick[Y] and H in O and H not in TD)
def rootsK(G,keep): return [g for g in G if mul(g,g)==kick[Y] and (not keep or (g[0][Y]==Y and g[1][Y]==0))]
ok('roots of the kick of Y: both groups have 2; toy roots all turn Y, quantum roots all keep Y',
   (len(rootsK(O,0)),len(rootsK(O,1)),len(rootsK(TD,0)),len(rootsK(TD,1)))==(2,2,2,0))
# exchanges in the two groups are mirror images of each other
phi=lambda g:(g[0],tuple(s^det(g) for s in g[1]))
ok('g -> det(g) g maps the toy group onto the quantum group, keeps composition, kicks and exchanges',
   sorted(map(phi,TD))==sorted(O) and all(phi(mul(a,b))==mul(phi(a),phi(b)) for a in TD for b in TD) and all(phi(k)==k for k in kick.values()))
# groups between the kicks and all 48 which have at most one parity of turned answers per exchange pattern (two joint digits fix the third)
def gen(gs):
    S={ID}; fr=[ID]
    while fr:
        n=[mul(a,g) for a in fr for g in gs]; fr=[]
        for a in n:
            if a not in S: S.add(a); fr.append(a)
    return frozenset(S)
V=list(kick.values()); subs={gen(V)}
for a in ALL:
    subs.add(gen(V+[a]))
    for b in ALL: subs.add(gen(V+[a,b]))
def bound(G): return all(len({flips(g) for g in G if g[0]==p})<=1 for p in S3)
fine=[G for G in subs if bound(G)]
full=[G for G in fine if len({g[0] for g in G})==6]
ok('groups with all six exchanges and the bound: exactly the toy group and the turns of the cube', set(full)=={frozenset(TD),frozenset(O)}, f'{len(subs)} groups, {len(fine)} within the bound')
print('     sizes within the bound', sorted(len(G) for G in fine), '; M and H together generate', len(gen(V+[M,H])), 'acts, inversion of all answers included:', INV in gen(V+[M,H]))
# ---------- 2. hidden states needed ----------
S4=[(x,(x+z)%2,z) for x in (0,1) for z in (0,1)]       # toy carrier, listed as answers (x,y,z)
KY=lambda s:(s[0]^1,s[1],s[2]^1)
r=[P for P in itertools.permutations(range(4)) if all(S4[P[P[i]]]==KY(S4[i]) for i in range(4))]
ok('toy carrier (4 states): square roots of the kick of Y = 2, every one turns Y in every state', len(r)==2 and all(S4[P[i]][1]!=S4[i][1] for P in r for i in range(4)))
S8=B3
def closure(seed,acts):
    S={seed};fr=[seed]
    while fr:
        s=fr.pop()
        for a in acts:
            t=a(s)
            if t not in S: S.add(t); fr.append(t)
    return S
act=lambda g:(lambda s:tuple(s[[k for k in range(3) if g[0][k]==i][0]]^g[1][[k for k in range(3) if g[0][k]==i][0]] for i in range(3)))
ok('definite answers x,y,z closed under kicks: 4 states; with a half step: 8 states; with M instead: 4',
   (len(closure((0,0,0),[act(k) for k in V])),len(closure((0,0,0),[act(k) for k in V]+[act(H)])),len(closure((0,0,0),[act(k) for k in V]+[act(M)])))==(4,8,4))
# ---------- 3. worlds given by a sign rule: exact statistics of tests ----------
class Rule:
    def __init__(w,n,e):
        w.n=n;w.e=e;w.N=4**n;w.m=(1<<n)-1; w.pc=[bin(i).count('1') for i in range(w.N)]
        N,m,pc=w.N,w.m,w.pc
        w.om=[[(pc[(p&m)&(q>>n)]+pc[(p>>n)&(q&m)])&1 for q in range(N)] for p in range(N)]
    def ph(w,p,q):                                    # exponent of i in the product of two Pauli labels; 0 for the toy rule
        if not w.e: return 0
        n,m,pc=w.n,w.m,w.pc; r=p^q
        return (pc[(p&m)&(p>>n)]+pc[(q&m)&(q>>n)]+2*pc[(p>>n)&(q&m)]-pc[(r&m)&(r>>n)])%4
    def b(w,p,q): c=w.ph(p,q); assert c%2==0; return c//2
    def start(w): return {0:0}
    def test(w,S,p,coin):
        if p in S: return S[p],S
        k=[l for l in S if not w.om[l][p]]; R={l:S[l] for l in k}
        for l in k: R[l^p]=S[l]^coin^w.b(l,p)
        return coin,R
    def lab(w,s):
        x=z=0
        for i,c in enumerate(s):
            if c in 'XY': x|=1<<i
            if c in 'ZY': z|=1<<i
        return x|z<<w.n
def run(w,S,tests,coins):
    out=[]
    for t,c in zip(tests,coins): o,S=w.test(S,w.lab(t),c); out.append(o)
    return out,S
line={}
for e in (0,1):
    w=Rule(2,e); a=set(); d=set()
    for c in itertools.product((0,1),repeat=3):
        o,_=run(w,w.start(),['XX','ZZ','YY'],c); a.add(sum(o)%2)
        o,_=run(w,w.start(),['XZ','ZX','YY'],c); d.add(sum(o)%2)
    line[e]=(a,d)
ok('lines: toy rule even/even, Pauli rule odd/even', line=={0:({0},{0}),1:({1},{0})}, line)
# ---------- 4. the exchange made by tests alone (a twisted link and two joint tests) ----------
def by_tests(e):
    w=Rule(3,e); res=set()
    for c in itertools.product((0,1),repeat=5):
        im={}
        for q in 'XYZ':
            _,S=run(w,w.start(),['IXZ','IZX',q+'II','XXI','ZZI'],c)
            rec=(c[0],c[1],c[3],c[4])
            t={'X':'IIZ','Z':'IIX','Y':'IIY'}[q]; l=w.lab(t)
            if l not in S: return None
            im[q]=S[l]^c[2]
        res.add((rec,(im['X'],im['Y'],im['Z'])))
    par_={sum(s)%2 for _,s in res}; keepY=[s for _,s in res if s[1]==0]
    return par_,sorted(set(keepY)),len({r for r,_ in res})==len(res)
t0,t1=by_tests(0),by_tests(1)
ok('exchange by tests alone: toy gives M (or M with the kick), Pauli gives H; fixed by the records', t0==({0},[(0,0,0),(1,0,1)],True) and t1==({1},[(0,0,1),(1,0,0)],True),(t0,t1))
# ---------- 5. world E: three independent digits per carrier (sign-free, with a half step) ----------
# carrier (x,y,z); pointer reads the sum of the digits named by its test, and turns the two other digits of each visited carrier if its unknown digit h is 1
IDX={'X':0,'Y':1,'Z':2}
def Etest(s,t,h):
    m=0; s=[list(c) for c in s]
    for i,c in enumerate(t):
        if c=='I': continue
        m^=s[i][IDX[c]]
        if h:
            for j in range(3):
                if j!=IDX[c]: s[i][j]^=1
    return m,tuple(map(tuple,s))
def Eact(s,i,g): s=list(s); s[i]=act(g)(s[i]); return tuple(s)
from collections import Counter
def dist_E1(seq):                                      # one carrier, all contents equally likely, fresh h; seq of tests and acts
    k=sum(isinstance(a,str) for a in seq); D=Counter()
    for s0 in S8:
        for hs in itertools.product((0,1),repeat=k):
            s=(s0,);j=0;o=[]
            for a in seq:
                if isinstance(a,str): r,s=Etest(s,a,hs[j]); j+=1; o.append(r)
                else: s=Eact(s,0,a)
            D[tuple(o)]+=1
    t=sum(D.values()); return {k:v/t for k,v in D.items()}
def dist_Q1(seq):                                      # six states +-X,+-Y,+-Z with the acts of the cube; certain / fair rule only
    cur={((),None):1.0}
    for a in seq:
        nx=Counter()
        for (o,st),p in cur.items():
            if isinstance(a,str):
                q=IDX[a]
                if st and st[0]==q: nx[(o+(st[1],),st)]+=p
                else:
                    for r in (0,1): nx[(o+(r,),(q,r))]+=p/2
            else: nx[(o,None if st is None else (a[0][st[0]],st[1]^a[1][st[0]]))]+=p
        cur=nx
    D=Counter()
    for (o,_),p in cur.items(): D[o]+=p
    return dict(D)
random.seed(1); good=0; tot=0
alpha=['X','Y','Z',H,kick[X],kick[Y],kick[Z],((1,2,0),(0,0,0))]
for L in (1,2,3,4):
    for seq in itertools.product(alpha,repeat=L):
        if not any(isinstance(a,str) for a in seq): continue
        tot+=1; good+=dist_E1(seq)==dist_Q1(seq)
for _ in range(400):
    seq=tuple(random.choice(['X','Y','Z',random.choice(O)]) for _ in range(8))
    if any(isinstance(a,str) for a in seq): tot+=1; good+=dist_E1(seq)==dist_Q1(seq)
ok('world E, one carrier: every program of tests and proper turns gives the statistics of one spin-1/2 with its six standard states', good==tot, f'{tot} programs')
ok('world E: the half step is exact on all 8 states', all(act(H)(act(H)(s))==act(kick[Y])(s) and act(H)(s)[1]==s[1] and act(H)(s)[2]==s[0] for s in S8))
# compatible joint tests stay compatible and repeat, for all contents and all h; the third digit of the line
ST=list(itertools.product(S8,repeat=2)); Tests=[a+b for a in 'IXYZ' for b in 'IXYZ' if a+b!='II']
w2=Rule(2,0); rep=comp=0
for s in ST:
    for t in Tests:
        m,s1=Etest(s,t,1); rep+= Etest(s1,t,0)[0]!=m
        for u in Tests:
            ch=Etest(s1,u,0)[0]!=Etest(s,u,0)[0]; comp+= ch!=bool(w2.om[w2.lab(t)][w2.lab(u)])
ok('world E, two carriers: tests repeat; h=1 turns exactly the answers of excluded tests (all 64 contents, 15x15)', rep==0 and comp==0)
sumc=lambda s:sum(sum(c) for c in s)%2
imm=all(sumc(Etest(s,t,h)[1])==sumc(s) for s in ST for t in Tests for h in (0,1))
rd=all((Etest(s,'XX',0)[0]^Etest(s,'ZZ',0)[0]^Etest(s,'YY',0)[0])==sumc(s) for s in ST)
ok('world E: "same hand or not" is read by XX,ZZ,YY, no test changes it, one half step does', imm and rd and all(sumc(Eact(s,0,H))!=sumc(s) for s in ST))
ok('world E: M keeps the hand; three joint digits known at once, against 2 in the toy and Pauli worlds', all(sumc(Eact(s,0,M))==sumc(s) for s in ST) and len({tuple(Etest(s,t,0)[0] for t in ('XX','ZZ','YY')) for s in ST})==8)
# world T = world E with x+y+z=0 for every carrier: closed under every test
ok('toy carrier = the half of world E with x+y+z=0: closed under all tests and M, not under H', all(sum(Etest((s,),t,1)[1][0])%2==0 for s in S4 for t in 'XYZ') and all(sum(act(M)(s))%2==0 for s in S4) and all(sum(act(H)(s))%2==1 for s in S4))
# ---------- 6. toy world with carriers in separate cells and a travelling pointer that brings one bit: exact for three carriers ----------
def Tprog(n,tests):
    D=Counter()
    for s in itertools.product(S4,repeat=n):
        for hs in itertools.product((0,1),repeat=len(tests)):
            c=s;o=[]
            for t,h in zip(tests,hs): m,c=Etest(c,t,h); o.append(m)
            D[tuple(o)]+=1
    N=sum(D.values()); return {k:v/N for k,v in D.items()}
def Rprog(w,tests):
    cur=[((),w.start(),1.0)]
    for t in tests:
        nx=[]
        for o,S,p in cur:
            l=w.lab(t)
            if l in S: nx.append((o+(S[l],),S,p))
            else:
                for c in (0,1): r,R=w.test(S,l,c); nx.append((o+(r,),R,p/2))
        cur=nx
    D=Counter()
    for o,S,p in cur: D[o]+=p
    return dict(D)
g=0;K=150; w0=Rule(3,0)
for _ in range(K):
    ts=[''.join(random.choice('IXYZ') for _ in range(3)) for _ in range(5)]; ts=[t for t in ts if t!='III']
    g+=Tprog(3,ts)==Rprog(w0,ts)
ok('toy law with parted carriers = sign-free rule, three carriers (random programs of 5 joint tests, all contents)', g==K)
ghz=['XXX','XYY','YXY','YYX']
q=[sum(k)%2 for k in Rprog(Rule(3,1),ghz)]; t=[sum(k)%2 for k in Rprog(w0,ghz)]
ok('three-party line XXX,XYY,YXY,YYX: Pauli odd, toy even (own digits per carrier always give even)', set(q)=={1} and set(t)=={0})
# ---------- 7. opposite pairs ----------
def pair_all(w,i,j,v):                                # is there a state with X,Y,Z of carriers i,j all opposite (v=1) / all equal (v=0)?
    n=w.n; f=lambda c:''.join(c if k in(i,j) else 'I' for k in range(n))
    return any(run(w,w.start(),[f('X'),f('Z')],(v,v))[1][w.lab(f('Y'))]==v for _ in (0,))
prs=[(0,1),(0,2),(1,2)]
ok('opposite in all three questions: Pauli all three pairs; toy none. Equal in all three: toy all, Pauli none',
   all(pair_all(Rule(3,1),i,j,1) for i,j in prs) and not any(pair_all(w0,i,j,1) for i,j in prs) and all(pair_all(w0,i,j,0) for i,j in prs) and not any(pair_all(Rule(3,1),i,j,0) for i,j in prs))
best={v:max(sum((c[i]^c[j])==v for i,j in prs) for c in itertools.product((0,1),repeat=3)) for v in (0,1)}
ok('toy carriers of two hands: at most 2 of the 3 pairs can be all-opposite, all 3 can be all-equal', best=={1:2,0:3}, best)
# ---------- 8. two carriers: does composition alone see the sign? ----------
def group(e):
    w=Rule(2,e); n=2; gens=[1,2,4,8]                    # X1,X2,Z1,Z2
    om=w.om
    def word(im,sg,p):                                 # image of label p: product of images of generators, phases counted
        r=0;c=0
        for k in range(4):
            if p>>k&1: c+=w.ph(r,im[k])+2*sg[k]; r^=im[k]
        if e: # p itself as product of generators has phase
            r0=0;c0=0
            for k in range(4):
                if p>>k&1: c0+=w.ph(r0,gens[k]); r0^=gens[k]
            c-=c0
        c%=4; assert c%2==0
        return r,c//2
    G=[]
    for im in itertools.product(range(1,16),repeat=4):
        if all(om[im[i]][im[j]]==om[gens[i]][gens[j]] for i in range(4) for j in range(i)):
            tab=[word(im,(0,0,0,0),p) for p in range(16)]
            G.append(tab)
    return G,om
def orders(G,om):
    tot=Counter(); mins=Counter()
    for tab in G:
        perm=[a for a,_ in tab]
        q=list(range(16)); k=0
        while True:
            q=[perm[a] for a in q]; k+=1
            if q==list(range(16)): break
        good=0
        for a in range(16):                            # lift = tab followed by the kick a
            t=[(r,s^om[a][r]) for r,s in tab]
            c=0
            for g0 in (1,2,4,8):
                r=g0;s=0
                for _ in range(k): r,ds=t[r]; s^=ds
                c|=s
            tot[k*(2 if c else 1)]+=1; good+= c==0
        mins[(k,good>0)]+=1
    return dict(sorted(tot.items())),dict(sorted(mins.items()))
G0,om=group(0);G1,_=group(1)
o0,m0=orders(G0,om);o1,m1=orders(G1,om)
ok('two carriers: 720 exchanges x 16 kicks in both worlds', len(G0)==len(G1)==720)
print('     acts by order, toy  ',o0); print('     acts by order, Pauli',o1)
print('     exchanges (order k, some realisation returns after k rounds): toy',m0,' Pauli',m1)
ok('two carriers: acts of each order are equally many in both worlds', o0==o1)
sys.path.insert(0,__import__('os').path.join(__import__('os').path.dirname(__import__('os').path.abspath(__file__)),'work'))
import split
def three(e):                                          # the steps about XX, YY, ZZ: can all three undo themselves and commute?
    N,om,step=split.mk(2,e); c=split.comp; one=[(q,0) for q in range(N)]
    L=[[t for t in (step(v,a) for a in range(N)) if c(t,t)==one] for v in (3,15,12)]
    return sum(c(p,q)==c(q,p) and c(p,r)==c(r,p) and c(q,r)==c(r,q) for p in L[0] for q in L[1] for r in L[2]),[len(l) for l in L]
h0,h1=three(0),three(1)
ok('two carriers: three exchanges about XX,YY,ZZ, each undone by repetition, order irrelevant: toy possible, Pauli impossible', h0[0]>0 and h1[0]==0,(h0,h1))
def splits(n,e):
    ed=[(i,i+1) for i in range(k_[n]-1)]; v=split.find(n,ed,k_[n]); om=split.mk(n,e)[1]
    return split.test(n,e,v,split.coxrel(v,om))
k_={1:2,2:5}
ok('exchanges can be realised without left-over kicks: toy n=1,2 yes; Pauli n=1 yes, n=2 no', [splits(n,e) for e in (0,1) for n in (1,2)]==[True,True,True,False])
# ---------- 8b. the exchange by three questions with ONE helper: helper Z, joint YY, helper X ----------
P3=['IZ','YY','IX']
def protocol(e,prog,recs):                             # what the programme does to X,Y,Z of carrier 1 for given records (coins)
    w=Rule(2,e); im={}
    for q in range(3):
        st={0:0}; _,st=w.test(st,w.lab('XYZ'[q]+'I'),0)
        for t,c in zip(prog,recs):
            r,st=w.test(st,w.lab(t),c)
            if r!=c: return None                       # these records cannot occur
        g=[(u,st[w.lab('XYZ'[u]+'I')]) for u in range(3) if w.lab('XYZ'[u]+'I') in st]
        if len(g)!=1: return None
        im[q]=g[0]
    return tuple(im[q][0] for q in range(3)),tuple(im[q][1] for q in range(3))
R={e:{protocol(e,P3,c) for c in itertools.product((0,1),repeat=3)} for e in (0,1)}
ok('three questions with one helper exchange X and Z and keep Y: one answer of X,Z turned in total for Pauli, none or both for toy',
   R=={0:{((2,1,0),(0,0,0)),((2,1,0),(1,0,1))},1:{((2,1,0),(0,0,1)),((2,1,0),(1,0,0))}},R)
tw={e:{protocol(e,P3+P3,c+c) for c in itertools.product((0,1),repeat=3)}-{None} for e in (0,1)}
ok('the same twice with equal records: toy nothing, Pauli = the disturbance of Y', tw=={0:{((0,1,2),(0,0,0))},1:{((0,1,2),(1,0,1))}},tw)
seen=set()
for s in ST:                                           # world E: X of carrier 1 before and after, runs with equal records
    x=s[0][0]
    for hs in itertools.product((0,1),repeat=6):
        c=s;o=[]
        for t,h in zip(P3+P3,hs): m_,c=Etest(c,t,h); o.append(m_)
        if o[:3]==o[3:]: seen.add((x^c[0][0],s[0][1]^c[0][1],s[0][2]^c[0][2]))
ok('world E (all hands): the same twice with equal records changes nothing', seen=={(0,0,0)},seen)
short=[(k,pr) for k in (1,2) for pr in itertools.product(Tests,repeat=k) if any((lambda r:r and r[0]==(2,1,0) and r[1][1]==0)(protocol(1,pr,c)) for c in itertools.product((0,1),repeat=k))]
ok('with one helper of unknown content, one or two questions never do it', not short)
# ---------- 8c. world E': a question on one carrier turns the two excluded digits separately (two unknown digits) ----------
def Ftest(s,t,h,g):
    m,r=Etest(s,t,h); sup=[i for i in (0,1) if i<len(t) and t[i]!='I']
    if len(sup)==1:
        i=sup[0]; o=[j for j in range(3) if j!=IDX[t[i]]]; r=[list(c) for c in r]
        r[i][o[1]]^=h^g; r=tuple(map(tuple,r))
    return m,r
def dist_F1(seq):
    k=sum(isinstance(a,str) for a in seq); D=Counter()
    for s0 in S8:
        for hs in itertools.product((0,1),repeat=2*k):
            s=(s0,);j=0;o=[]
            for a in seq:
                if isinstance(a,str): r,s=Ftest(s,a,hs[2*j],hs[2*j+1]); j+=1; o.append(r)
                else: s=Eact(s,0,a)
            D[tuple(o)]+=1
    t=sum(D.values()); return {k:v/t for k,v in D.items()}
sq=[q for L in (1,2,3) for q in itertools.product(alpha,repeat=L) if any(isinstance(a,str) for a in q)]
ok("world E': one carrier again exactly like one spin-1/2 with six states, half step included", all(dist_F1(q)==dist_Q1(q) for q in sq), f'{len(sq)} programs')
bad=0; ch=0
for s in ST:
    for t in Tests:
        for h in (0,1):
            for g_ in (0,1):
                r=Ftest(s,t,h,g_)[1]; ch+=sumc(r)!=sumc(s)
                bad+=any(Etest(r,u,0)[0]!=Etest(s,u,0)[0] for u in Tests if not w2.om[w2.lab(t)][w2.lab(u)])
ok("world E': compatible questions never disturb each other; the hand is no immune digit (some questions change it)", bad==0 and ch>0)
seen=set()
for s in ST:
    for hs in itertools.product((0,1),repeat=6):
        for gs in itertools.product((0,1),repeat=6):
            c=s;o=[]
            for t,h,g_ in zip(P3+P3,hs,gs): m_,c=Ftest(c,t,h,g_); o.append(m_)
            if o[:3]==o[3:]: seen.add((s[0][0]^c[0][0],s[0][1]^c[0][1]))
ok("world E': three questions twice with equal records: X sometimes returns, sometimes turned (never surely turned)", {a for a,_ in seen}=={0,1},seen)
# ---------- 8d. a disturbance cut into m equal steps that keep Y: a clock is enough ----------
def step_m(m):
    def R(s): x,z,t=s; return (x,z,t+1) if t<m-1 else (x^1,z^1,0)
    return R
def power(R,m,s):
    for _ in range(m): s=R(s)
    return s
ok('toy carrier with a clock digit of m values: the kick of Y is m equal steps, each keeps Y (m = 2..9)',
   all(power(step_m(m),m,(x,z,t))==(x^1,z^1,t) and (lambda u:u[0]^u[1])(step_m(m)((x,z,t)))==x^z for m in range(2,10) for x in (0,1) for z in (0,1) for t in range(m)))
# turning everything together is invisible: relative hands stay
ok('one quarter turn of ALL carriers keeps every relative hand; of one carrier alone it changes it', all(sumc(Eact(Eact(s,0,H),1,H))==sumc(s) and sumc(Eact(s,0,H))!=sumc(s) for s in ST))
# ---------- 9. exact half step in the room with stored context (CO, one carrier: 3 contexts x 4 contents) ----------
def rootset(n,K,keep):
    return [P for P in itertools.permutations(range(n)) if all(P[P[i]]==K[i] for i in range(n)) and all(keep[P[i]]==keep[i] for i in range(n))]
ok('contents with Y certain, 4 per room, K exchanges them in pairs inside each answer: no exact half step; 8 contents: yes',
   len(rootset(4,[1,0,3,2],[0,0,1,1]))==0 and len(rootset(8,[1,0,3,2,5,4,7,6],[0]*4+[1]*4))==4)
print('time %.1f s'%(time.time()-T0)); print('all as expected' if not BAD else 'NOT as expected: '+str(BAD)); sys.exit(bool(BAD))
