"""S4 checks. 'exact' = integers or fractions; 'float' = matrices with tolerance 1e-9 as an independent control."""
import itertools, random, sys, time
from fractions import Fraction as F
import numpy as np
from law import *
t0=time.time(); random.seed(5); bad=0
def ok(name,c,extra=''):
    global bad; bad+=not c; print(('ok   ' if c else 'FAIL ')+name,extra,'[%.0fs]'%(time.time()-t0),flush=True)
I2=np.eye(2,dtype=complex); SG=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.array([[1,0],[0,-1]],complex)]
def vec(v): return sum(v[i]*SG[i] for i in range(3))
RD={d:5*I2+vec(d) for d in L}                                   # 10 x density matrix, integer entries
RT={t:np.eye(4,dtype=complex)+sum(t[i][j]*np.kron(SG[i],SG[j]) for i in range(3) for j in range(3)) for t in REL}  # 4 x density
eq=lambda a,b: np.array_equal(a,b)                              # integers < 2^53: exact

# ---- A. the contents of world W are exactly quantum states, closed under all tests (exact)
ok('A1 24 relations are pure states, 6 comparisons are complete',all(eq(m@m,4*m) for m in RT.values()) and all(eq(sum(RT[t] for t in b),4*np.eye(4)) for b in BASES))
ok('A2 30 directions are pure states',all(eq(m@m,10*m) for m in RD.values()))
def left(P,R): # Tr_1[(P x 1) R] for 2 carriers
    return np.einsum('ab,bcad->cd',P,R.reshape(2,2,2,2))
ok('A3 test on one half: fair, far half gets the stated direction',all(eq(left(RD[d],RT[t]),2*RD[app(tr(t),d)]) for t in REL for d in L),'720 cases')
c=0
for t in REL:
    for d1 in L:
        for d2 in L: c+= round(np.einsum('ab,ba->',np.kron(RD[d1],RD[d2]),RT[t]).real)==100+4*dot(d1,app(t,d2))
ok('A4 comparison of two separate carriers: chance (25+d1.Td2)/100',c==24*900,f'{c} cases')
good=True
for t1 in REL:
    R1=RT[t1].reshape(2,2,2,2)
    for tv in REL:
        M=RT[tv].reshape(2,2,2,2)                    # on a',b'
        for d in L:
            eff=np.einsum('abcd,db->ac',M,RD[d]); out=np.einsum('xayb,ba->xy',R1,eff)
            good&=eq(out,4*RD[app(t1,app(tv,d))])
ok('A5 comparison of a half with a separate carrier: 1/4 each, far half gets T1 T d',good,'17280 cases')
good=True
for tv in REL:
    M=RT[tv].reshape(2,2,2,2)
    for t1 in REL:
        K=np.einsum('xayb,bmap->xymp',RT[t1].reshape(2,2,2,2),M)   # x,y: far partner a ; m,p: b' in/out
        for t2 in REL:
            out=np.einsum('xymp,pumv->xuyv',K,RT[t2].reshape(2,2,2,2)).reshape(4,4)
            good&=eq(out,4*RT[mul(mul(t1,tv),t2)])
ok('A6 crossing two pairs: 1/4 each, far halves get T1 T T2',good,'13824 cases')
ok('A7 comparison of a linked pair with itself',all(round(np.trace(RT[a]@RT[b]).real)==4*(1+dot(sum(map(list,a),[]),sum(map(list,b),[]))) for a in REL for b in REL),'576 cases')
ok('A8 every chance is a whole number of hundredths, none negative',all(50+2*dot(a,b)>=0 for a in L for b in L) and all(25+dot(a,app(t,b))>=0 for t in REL for a in L for b in L))

# ---- B. whole histories against matrices (float, independent route)
def quantum(n,start,ops):
    dim=2**n; I=np.eye(dim).reshape([2]*(2*n))
    def big(op,sites):
        k=len(sites); rest=[i for i in range(n) if i not in sites]
        m=np.kron(op,np.eye(2**(n-k))).reshape([2]*(2*n)); o=list(sites)+rest; inv=np.argsort(o)
        return m.transpose(list(inv)+[n+i for i in inv]).reshape(dim,dim)
    out={}
    def go(r,k,rec):
        if k==len(ops): out[rec]=np.trace(r).real; return
        op=ops[k]
        pr=[(1,big(RD[op[2]]/10,[op[1]])),(-1,big(RD[neg(op[2])]/10,[op[1]]))] if op[0]=='s' else [(v,big(RT[t]/4,[op[1],op[2]])) for v,t in enumerate(BASES[op[3]])]
        for o,P in pr:
            q=P@r@P
            if np.trace(q).real>1e-12: go(q,k+1,rec+(o,))
    r=np.eye(1)
    for m in start: r=np.kron(r,m)
    go(r,0,()); return out
PHI=BASES[0][0]; ID=[b for b in BASES if ((1,0,0),(0,-1,0),(0,0,1)) in b][0]; bi=BASES.index(ID); r0=ID.index(((1,0,0),(0,-1,0),(0,0,1)))
def world(pairs,singles={}):
    w={}
    for a,b,t in pairs: w[a]=('l',t,b); w[b]=('l',tr(t),a)
    for i,d in singles.items(): w[i]=('d',d)
    return w
g=0; N=60
for _ in range(N):
    t1,t2=random.choice(REL),random.choice(REL); ops=[]
    for _ in range(random.choice((3,4,5))):
        if random.random()<.5: ops.append(('s',random.randrange(4),random.choice(L)))
        else: i,j=random.sample(range(4),2); ops.append(('c',i,j,random.randrange(6)))
    a=table(world([(0,1,t1),(2,3,t2)]),ops); q=quantum(4,[RT[t1]/4,RT[t2]/4],ops)
    g+= set(a)==set(k for k in q if q[k]>1e-11) and all(abs(float(a[k])-q[k])<1e-9 for k in a)
ok('B random histories on two pairs, all records, equal to matrices',g==N,f'{g}/{N}')

# ---- C. two pairs, S, crossing, square, silence (exact)
z,x=(0,0,5),(5,0,0); b1,b2=(3,0,4),(-3,0,4); Tp=ID[r0]
def E(tab,f): return sum(p*f(r) for r,p in tab.items())
W2=world([(0,1,Tp),(2,3,Tp)])
def S(w,a,b,cond=None,pre=()):
    s=F(0)
    for A,Bq,sg in((z,b1,1),(z,b2,1),(x,b1,1),(x,b2,-1)):
        t=table(w,list(pre)+[('s',a,A),('s',b,Bq)]); k=len(pre)
        t={r:p for r,p in t.items() if cond is None or r[:k]==cond}
        s+=sg*sum(p*r[k]*r[k+1] for r,p in t.items())/sum(t.values())
    return s
ok('C1 both independent pairs: S = 14/5 each',S(W2,0,1)==S(W2,2,3)==F(14,5) and S(W2,1,0)==S(W2,0,1),str(S(W2,0,1)))
j=table(W2,[('s',0,z),('s',2,x),('s',1,b1),('s',3,b1)]); m1=E(j,lambda r:r[0]*r[2]); m2=E(j,lambda r:r[1]*r[3])
ok('C2 the two pairs are independent in one run',E(j,lambda r:r[0]*r[1]*r[2]*r[3])==m1*m2 and all(sum(p for r,p in j.items() if (r[0],r[2])==a and (r[1],r[3])==b)==sum(p for r,p in j.items() if (r[0],r[2])==a)*sum(p for r,p in j.items() if (r[1],r[3])==b) for a in itertools.product((1,-1),repeat=2) for b in itertools.product((1,-1),repeat=2)))
best=[]
for v in range(4):   # after crossing: relation known from record v, questions turned accordingly
    r=mul(mul(Tp,ID[v]),Tp); q1,q2=app(tr(r),b1),app(tr(r),b2)
    def S2():
        s=F(0)
        for A,Bq,sg in((z,q1,1),(z,q2,1),(x,q1,1),(x,q2,-1)):
            t={k:p for k,p in table(W2,[('c',1,2,bi),('s',0,A),('s',3,Bq)]).items() if k[0]==v}; s+=sg*sum(p*k[1]*k[2] for k,p in t.items())/sum(t.values())
        return s
    best.append(S2())
ok('C3 far halves after crossing: S = 14/5 for each of the four records',set(best)=={F(14,5)})
ok('C4 without the record of the crossing the far halves show nothing',all(sum(p*k[1]*k[2] for k,p in table(W2,[('c',1,2,bi),('s',0,a),('s',3,b)]).items())==0 for a in (z,x) for b in (b1,b2)))
# nine-question square between two places, each holding halves of two pairs; one test per place, complete
def comp(rel): return next(i for i,b in enumerate(BASES) if rel in b)
SW=((0,0,1),(0,1,0),(1,0,0)); hb=comp(SW)
Px=lambda v,b,a1,a2: BASES[b][v][a1][a2]                       # value of letter a1 x a2 in outcome v
def alice(row):
    if row==0: return [('s',0,z),('s',2,z)],lambda r:(r[0],r[1],r[0]*r[1])          # ZI, IZ, ZZ
    if row==1: return [('s',0,x),('s',2,x)],lambda r:(r[1],r[0],r[0]*r[1])          # IX, XI, XX
    return [('c',0,2,hb)],lambda r:(Px(r[0],hb,2,0),Px(r[0],hb,0,2),Px(r[0],hb,1,1)) # ZX, XZ, YY
def bob(col):
    if col==0: return [('s',1,z),('s',3,x)],lambda r:(r[0],r[1],r[0]*r[1])          # ZI, IX, ZX
    if col==1: return [('s',1,x),('s',3,z)],lambda r:(r[1],r[0],r[0]*r[1])          # IZ, XI, XZ
    return [('c',1,3,bi)],lambda r:tuple(Px(r[0],bi,k,k) for k in (2,0,1))          # ZZ, XX, YY
win=True; naive=set()
for row in range(3):
    for col in range(3):
        oa,fa=alice(row); ob,fb=bob(col)
        for first in (0,1):
            tb=table(W2,oa+ob if first==0 else ob+oa)
            for r,p in tb.items():
                ra,rb=(r[:len(oa)],r[len(oa):]) if first==0 else (r[len(ob):],r[:len(ob)])
                A,B=fa(ra),fb(rb)
                win&= A[0]*A[1]*A[2]==1 and B[0]*B[1]*B[2]==(-1 if col==2 else 1) and A[col]==B[row]
ok('C5 nine-question square between two places: won always, all 9 question pairs, both orders',win)
lim=max(sum(a[r][c]==b[c][r] for r in range(3) for c in range(3)) for a in [[x,y,w] for x in [(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)] for y in [(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)] for w in [(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)]] for b in [[x,y,w] for x in [(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)] for y in [(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)] for w in [(-1,1,1),(1,-1,1),(1,1,-1),(-1,-1,-1)]])
ok('C6 without far influence at most 8 of 9',lim==8)

# ---- D. tests on different carriers can be exchanged: the reason for silence (exact)
def canon(w): return tuple(sorted(w.items()))
def kernel(w,op):
    d={}
    for u in range(100):
        y=dict(w); o=act(y,op,u); k=(o,canon(y)); d[k]=d.get(k,0)+1
    return d
def swap_ok(w,p,q):
    a={}; b={}
    for (o,y),n in kernel(w,p).items():
        for (o2,y2),m in kernel(dict(y),q).items(): a[o,o2,y2]=a.get((o,o2,y2),0)+n*m
    for (o,y),n in kernel(w,q).items():
        for (o2,y2),m in kernel(dict(y),p).items(): b[o2,o,y2]=b.get((o2,o,y2),0)+n*m
    return a==b
AX15=[d for d in L if d>neg(d)]
R8=[mul(ID[r0],v) for v in V]+[SW,ID[0]]
cnt=all(swap_ok(world([(0,1,t)]),('s',0,a),('s',1,b)) for t in REL for a in AX15 for b in AX15); ok('D1 question/question on one pair, all 24 x 225',cnt)
g=0;N=0
for _ in range(1500):
    t1,t2=random.choice(REL),random.choice(REL)
    w,p,q=random.choice([
      (world([(0,1,t1)],{2:random.choice(L)}),('s',0,random.choice(L)),('c',1,2,random.randrange(6))),
      (world([(0,1,t1),(2,3,t2)]),('s',0,random.choice(L)),('c',1,2,random.randrange(6))),
      (world([(0,1,t1),(2,3,t2)]),('c',0,2,random.randrange(6)),('c',1,3,random.randrange(6))),
      (world([(0,1,t1)],{2:random.choice(L),3:random.choice(L)}),('c',0,2,random.randrange(6)),('c',1,3,random.randrange(6))),
      (world([(0,1,t1),(2,3,t2),(4,5,random.choice(REL))]),('c',1,2,random.randrange(6)),('c',3,4,random.randrange(6)))])
    N+=1; g+=swap_ok(w,p,q)
ok('D2 all other patterns, random contents',g==N,f'{g}/{N}')

# ---- E. the twin world: same structure, any odd table f (exact). S = 4 and the control table are silent too
def twin(f):
    lab=[0,1,2,3]                                # a1,a2,b1,b2 ; content ('d',s,label) or ('l',r,partner)
    def Q(w,i,n):
        c=w[i]; out=[]
        for o in (1,-1):
            y=dict(w); p=F(1,2) if c[0]=='l' else (1+o*c[1]*f[c[2]][n])/2
            if c[0]=='l': y[c[2]]=('d',o*c[1],n)
            y[i]=('d',o,n)
            if p: out.append((o,p,y))
        return out
    def C(w,i,j):
        c,e=w[i],w[j]; out=[]
        for s in (1,-1):
            y=dict(w)
            if c[0]=='l' and c[2]==j: p=F(int(c[1]==s))
            elif c[0]=='d' and e[0]=='d': p=(1+s*c[1]*e[1]*f[c[2]][e[2]])/2
            else:
                p=F(1,2)
                if c[0]=='l' and e[0]=='l': y[c[2]]=('l',c[1]*s*e[1],e[2]); y[e[2]]=('l',c[1]*s*e[1],c[2])
                elif c[0]=='l': y[c[2]]=('d',c[1]*s*e[1],e[2])
                else: y[e[2]]=('d',e[1]*s*c[1],c[2])
            y[i]=('l',s,j); y[j]=('l',s,i)
            if p: out.append((s,p,y))
        return out
    A=lambda w,op: Q(w,op[1],op[2]) if op[0]=='s' else C(w,op[1],op[2])
    def tab(w,ops):
        d={():(F(1),w)}; d=[((),F(1),w)]
        for op in ops: d=[(r+(o,),p*q,y) for r,p,v in d for o,q,y in A(v,op)]
        t={}
        for r,p,y in d: k=(r,canon(y)); t[k]=t.get(k,0)+p
        return t
    conts=lambda i,j:[('d',s,l) for s in (1,-1) for l in lab]
    P=lambda ps,ss={}:{**{a:('l',r,b) for a,b,r in ps},**{b:('l',r,a) for a,b,r in ps},**ss}
    com=True
    def cm(w,p,q):
        a=tab(w,[p,q]); b=tab(w,[q,p]); return a=={((k[0][1],k[0][0]),k[1]):v for k,v in b.items()}
    for r in (1,-1):
        for a in lab:
            for b in lab: com&=cm(P([(0,1,r)]),('s',0,a),('s',1,b))
            for d in conts(0,0): com&=cm(P([(0,1,r)],{2:d}),('s',0,a),('c',1,2))
            com&=cm(P([(0,1,r),(2,3,1)]),('s',0,a),('c',1,2))
        com&=cm(P([(0,1,r),(2,3,1)]),('c',0,2),('c',1,3)); com&=cm(P([(0,1,r),(2,3,1),(4,5,-1)]),('c',1,2),('c',3,4))
        for d in conts(0,0):
            for e in conts(0,0): com&=cm(P([(0,1,r)],{2:d,3:e}),('c',0,2),('c',1,3))
    def Ex(a,b,pre=()):
        t=tab(P([(0,1,1),(2,3,1)]),list(pre)+[('s',0,a),('s',3 if pre else 1,b)]); return sum(p*np.prod(k[0]) for k,p in t.items())
    e1=[[Ex(a,b) for b in (2,3)] for a in (0,1)]; e2=[[Ex(a,b,[('c',1,2)]) for b in (2,3)] for a in (0,1)]
    return com,e1,e2
def tabf(e): 
    f=[[F(int(i==j)) for j in range(4)] for i in range(4)]
    for a in (0,1):
        for b in (0,1): f[a][2+b]=f[2+b][a]=F(e[a][b])
    return f
sys.path.insert(0,__import__('os').path.join(__import__('os').path.dirname(__import__('os').path.abspath(__file__)),'..','..','control')); 
try: from qcompat import exact_reject, correlators
except Exception: exact_reject=None
for nm,e in (('S=4',[[1,1],[1,-1]]),('control 1,1,1,1/2',[[1,1],[1,F(1,2)]])):
    com,e1,e2=twin(tabf(e)); ok('E '+nm+': silent, crossing keeps it, both pairs',com and e1==[[F(v) for v in r] for r in e]==e2)
    if exact_reject: ok('E '+nm+' has no quantum description',exact_reject(e))
if exact_reject: ok('E W passes the necessary test',correlators([[.8,.8],[.6,-.6]])[0])
# would the control fit W? three certain answers force equal directions
ok('E W cannot hold the control',not any(dot(a,app(Tp,b))==25==dot(a,app(Tp,c))==dot(d,app(Tp,b)) and dot(d,app(Tp,c))!=25 for a in L for b in L for c in L for d in L if dot(a,app(Tp,b))==25))

# ---- F. world T: list of relations, against matrices
LET=[I2]+SG
def ptab(n,ops):
    out={}
    def go(t,k,p,rec):
        if k==len(ops): out[rec]=out.get(rec,0)+p; return
        P=ops[k](rec) if callable(ops[k]) else ops[k]
        a=t.copy(); o,used=a.test(P,0)
        if used: b=t.copy(); b.test(P,1); go(a,k+1,p/2,rec+(0,)); go(b,k+1,p/2,rec+(1,))
        else: go(a,k+1,p,rec+(o,))
    go(T(n),0,F(1),()); return out
def pq(n,ops):
    r=np.zeros((2**n,2**n),complex); r[0,0]=1; out={}
    def go(r,k,rec):
        if k==len(ops): out[rec]=np.trace(r).real; return
        m=np.eye(1)
        for j in range(n): m=np.kron(m,LET[ops[k].get(j,0)])
        for o in (0,1):
            P=(np.eye(2**n)+(-1)**o*m)/2; q=P@r@P
            if np.trace(q).real>1e-9: go(q,k+1,rec+(o,))
    go(r,0,()); return out
g=0
for _ in range(150):
    n=random.choice((2,3,4)); ops=[{j:random.randint(1,3) for j in random.sample(range(n),random.choice((1,2,2)))} for _ in range(8)]
    a,q=ptab(n,ops),pq(n,ops); g+= set(a)==set(q) and all(abs(float(a[k])-q[k])<1e-9 for k in a)
ok('F1 list world equals Pauli theory, 8 tests in a row',g==150,f'{g}/150')
ghz=[{0:1},{1:1},{2:1},{0:3,1:3},{1:3,2:3}]; good=True
for st in itertools.product((1,2),repeat=3):
    for r,p in ptab(3,ghz+[{j:st[j]} for j in range(3)]).items():
        # signs left by the preparation are read from its records
        sX=(r[0]+r[1]+r[2]); par=sum(r[5:])%2; ny=st.count(2)
        if ny==0: good&= par==sX%2
        if ny==2:
            j=[i for i in range(3) if st[i]==2]; zz={(0,1):r[3],(1,2):r[4],(0,2):r[3]+r[4]}[tuple(j)]
            good&= par==(sX+1+zz)%2
ok('F2 three laboratories: certain relations of the quantum table, supplied by one contact each',good)
sq=[[{0:3},{1:3},{0:3,1:3}],[{1:1},{0:1},{0:1,1:1}],[{0:3,1:1},{0:1,1:3},{0:2,1:2}]]; good=True
for lines,vals in ((sq,[0,0,0]),([list(c) for c in zip(*sq)],[0,0,1])):
    for ln,v in zip(lines,vals):
        for o in itertools.permutations(ln):
            for pre in ({0:1},{0:2,1:3}): good&=all(sum(r[1:4])%2==v and r[4]==r[1] for r in ptab(2,[pre]+list(o)+[o[0]]))
ok('F3 nine-question square in one place, any order, first answer repeats',good)
good=True   # review X7: two groups, one pointer passes both; three pointers XX,ZZ,YY; product must be -1
for r in ptab(4,[{0:1,1:1},{2:3,0:3}]+[{0:c,1:c} for c in (1,3,2)]): good&= sum(r[2:])%2==1
ok('F4 the case that killed the built world of the last round: records multiply to -1',good)
# S for Pauli questions on any two-carrier state of T
P9=list(itertools.product((1,2,3),repeat=2)); mx=0
for _ in range(400):
    t=T(4)
    for _ in range(8): t.test({j:random.randint(1,3) for j in random.sample(range(4),random.choice((1,2)))},random.randint(0,1))
    c={}
    for a,b in P9:
        q=t.copy(); o0,u=q.test({0:a,1:b},0); c[a,b]=0 if u else 1-2*o0
    for a,a2 in itertools.product((1,2,3),repeat=2):
        for b,b2 in itertools.product((1,2,3),repeat=2): mx=max(mx,abs(c[a,b]+c[a,b2]+c[a2,b]-c[a2,b2]))
ok('F5 Pauli questions only: S at most 2',mx==2)

# ---- G. what breaks it
def signal(prepdigit):  # B knows the digit that A's test will use
    p=[]
    for act_ in (0,1):
        s=F(0)
        for u in range(100):
            for u2 in range(0,100):
                w=world([(0,1,Tp)])
                if act_: single(w,0,z,u)
                s+= (single(w,1,z,u2)==(1 if u<50 else -1))
        p.append(s/10**4)
    return p
ok('G1 a digit known beforehand: guess right 1/2 without, 1 with the far act',signal(0)==[F(1,2),F(1)])
p=[]                    # ring: digit returns after its first use on another linked half whose record is known
for act_ in (0,1):
    s=0
    for u in range(100):
        for u2 in range(100):
            w=W2.copy(); r=single(w,2,z,u)          # old test at A's place, record told to B
            if act_: single(w,0,z,u)                # same digit comes back
            s+= single(w,1,z,u2)==r
    p.append(F(s,10**4))
ok('G2 a used digit that returns (closed ring): the same signal',p==[F(1,2),F(1)])
def refuse(w,i): return w[i][0]=='l'
w0=world([(0,1,Tp)]); w1=dict(w0); single(w1,0,z,3)
ok('G3 a test refused on linked halves only would show the far act at once',refuse(w0,1)!=refuse(w1,1))
# digit-free contact: record = function of content; silent only if constant on directions and links
ok('G4 a contact without a fresh digit that shows anything signals',all((a+b==2*l)<=(a==b==l) for a in (0,1) for b in (0,1) for l in (0,1)))
# growth: S>2 questions + parity test
od=F(4); vals=[]
for k in range(12): vals.append(od/(1+od)); od*=4
psi=np.array([2,1.])/5**.5; f=psi.copy(); num=[]
for k in range(12):
    num.append(f[0]**2); g_=np.kron(f,psi)*np.array([1,0,0,1]); g_/=np.linalg.norm(g_); f=np.array([g_[0],g_[3]]) ; f/=np.linalg.norm(f)
ok('G5 tilted + parity + fresh carriers: chances 4^k/(4^k+1), all different',len(set(vals))==12 and all(abs(float(a)-b)<1e-12 for a,b in zip(vals,num)))
fm=[4**(2**m)+1 for m in range(1,9)]
from math import gcd
ok('G6 their denominators at k=2^m share no prime: no digit alphabet serves all',all(gcd(a,b)==1 for i,a in enumerate(fm) for b in fm[:i]))
# three parties + tilted question + crossing: the same chances
gh=np.zeros((2,2,2)); gh[0,0,0]=gh[1,1,1]=2**-.5; tl=np.array([2,1.])/5**.5
pr=np.einsum('abc,a->bc',gh,tl); pr/=np.linalg.norm(pr); cur=pr.copy(); num=[]
for k in range(8):
    num.append((cur[0]**2).sum()); cur=np.einsum('ab,bc->ac',cur,pr); cur/=np.linalg.norm(cur)   # crossing with record 'equal, plus'
ok('G7 three parties + tilted question + crossing: again 4^k/(4^k+1)',all(abs(float(a)-b)<1e-12 for a,b in zip(vals,num)))
# far influence: how often B's record depends on what A asked, same hidden digits
p=[]; un=set()
for q in ((3,0,4),(-3,0,4)):
    n=0
    for u in range(100):
        for u2 in range(100):
            o=[]
            for A in ((0,0,5),(5,0,0)): w=world([(0,1,Tp)]); single(w,0,A,u); o.append(single(w,1,q,u2))
            n+=o[0]!=o[1]
            if o[0]!=o[1]: un.add((u,u2))
    p.append(F(n,10**4))
ok('G8 runs in which B\'s record depends on A\'s question: 1/10, 7/10, together 7/10 (needed: at least (S-2)/2 = 2/5)',p==[F(1,10),F(7,10)] and F(len(un),10**4)==F(7,10))
# one digit out of balance in one entry of the table
ok('G9 one entry off by 1/100: signal 1/200',abs(F(50+40+1,200)+F(50-40,200)-F(1,2))==F(1,200))
# ---- H. fair two-valued digits are enough: directions with dyadic products, S = 11/4
D8=[(s*8 if i==k else 0) for k in range(3) for s in (1,-1) for i in range(3)]
dirs=[((s*8 if i==0 else 0),0,(s*8 if i==2 else 0)) for i in (0,2) for s in (1,-1)]
dirs+=[(a*5,b,c*6) for a in (1,-1) for b in (1,-1) for c in (1,-1)]+[(a*6,b,c*5) for a in (1,-1) for b in (1,-1) for c in (1,-1)]  # middle entry in units sqrt 3
dt=lambda a,b:a[0]*b[0]+3*a[1]*b[1]+a[2]*b[2]
G8=[m for v in V for m in (mul(ID[r0],v),mul(SW,v))]
cl=all(app(m,d) in dirs for m in G8 for d in dirs) and all(mul(mul(a,b),c) in G8 for a in G8 for b in G8 for c in G8)
Sd=F(2*(dt((0,0,8),(5,1,6))+dt((8,0,0),(5,1,6))),64)
S_=F(dt((0,0,8),(5,1,6))+dt((0,0,8),(-5,1,6))+dt((8,0,0),(5,1,6))-dt((8,0,0),(-5,1,6)),64)
ok('H 20 directions, 8 relations, 8 fair coins per test: closed, S = 11/4',cl and all(dt(a,a)==64 for a in dirs) and S_==F(11,4) and all(abs(dt(a,b))<=64 for a in dirs for b in dirs))
print('all as expected' if not bad else f'{bad} FAILED')
