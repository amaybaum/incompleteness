"""The common experiment for all candidates, one law each, nothing refitted. Exact numbers a+b*sqrt3 with fractions. Own program (JT).
Quantum-like worlds: a group of bodies is a LIST OF AVERAGES, one for each word of letters I,X,Y,Z (one letter per body).  In the frame of the contact, Z = way (60 deg), body yes along 0: Z 1/2, X sqrt3/2.
Contact(i,j) = relabelling of words with signs.  No matrices or waves are used.
Finite worlds: complete sums over hidden contents."""
from fractions import Fraction as F
from itertools import product
class K:
    def __init__(s,a,b=0): s.a,s.b=F(a),F(b)
    def __add__(s,o): o=k(o); return K(s.a+o.a,s.b+o.b)
    def __mul__(s,o): o=k(o); return K(s.a*o.a+3*s.b*o.b,s.a*o.b+s.b*o.a)
    __radd__=__add__; __rmul__=__mul__
    def __neg__(s): return K(-s.a,-s.b)
    def __sub__(s,o): return s+(-k(o))
    def __rsub__(s,o): return k(o)-s
    def __eq__(s,o): o=k(o); return (s.a,s.b)==(o.a,o.b)
    def __repr__(s): return str(s.a) if s.b==0 else f"{s.a}+{s.b}r3"
    def num(s): return float(s.a)+float(s.b)*3**.5
k=lambda x:x if isinstance(x,K) else K(x)
h,r=F(1,2),K(0,F(1,2))
# ---------- lists of averages
BL={'I':1,'Z':1}                                     # blank device
DIR={0:{'I':1,'Z':h,'X':r},60:{'I':1,'Z':1},120:{'I':1,'Z':h,'X':-r}}
def group(*b):
    d={}
    for w in product(*[list(x) for x in b]):
        c=k(1)
        for l,x in zip(w,b): c=c*x[l]
        d[''.join(w)]=c
    return d
# flip j if i is no: control Z_i.  words of (i,j) -> new word, sign
CT={'II':('II',1),'IX':('IX',1),'IY':('ZY',1),'IZ':('ZZ',1),'XI':('XX',1),'XX':('XI',1),'XY':('YZ',1),'XZ':('YY',-1),
    'YI':('YX',1),'YX':('YI',1),'YY':('XZ',-1),'YZ':('XY',1),'ZI':('ZI',1),'ZX':('ZX',1),'ZY':('IY',1),'ZZ':('IZ',1)}
def contact(d,i,j):
    o={}
    for w,c in d.items():
        t,s=CT[w[i]+w[j]]; l=list(w); l[i],l[j]=t; o[''.join(l)]=c*s
    return o
def loss(d,j,v): return {w:(c*v if w[j] in 'XY' else c) for w,c in d.items()}
def turn(d,j,c,s):                                    # phase: X -> cX + sY about Z
    o={}
    for w,x in d.items():
        for l,f in ({'X':[('X',c),('Y',s)],'Y':[('Y',c),('X',-s)]}.get(w[j],[(w[j],1)])):
            u=w[:j]+l+w[j+1:]; o[u]=o.get(u,k(0))+x*f
    return o
Q={0:{'Z':h,'X':r},60:{'Z':k(1)},120:{'Z':h,'X':-r},'Z':{'Z':k(1)},'X':{'X':k(1)},'I':{'I':k(1)}}
def avg(d,*qs):
    t=k(0)
    for w in product(*[list(Q[q]) for q in qs]):
        c=d.get(''.join(w),k(0))
        for l,q in zip(w,qs): c=c*Q[q][l]
        t=t+c
    return t
def quantum(v,rejoin=None):
    """v: coherence kept between contact and tests; rejoin: what the SECOND meeting finds (None: the same v, the quantum rule)"""
    w=v if rejoin is None else rejoin
    ab=lambda x:loss(contact(group(DIR[0],BL),0,1),1,x)
    s=ab(v); R={}
    R['p']=(1+avg(contact(ab(w),0,1),0,'I'))*h
    R['phase']=[(1+avg(contact(turn(ab(w),1,F(c),F(t)),0,1),0,'I'))*h for c,t in((-1,0),(0,1),(F(3,5),F(4,5)))]
    cp=loss(contact(contact(contact(group(DIR[0],BL,BL),0,1),1,2),0,1),0,1); R['copied']=(1+avg(cp,0,'I','I'))*h
    g=contact({a+b:x*y for a,x in s.items() for b,y in DIR[0].items()},2,1)          # device used on a fresh body, which is then asked along 0
    e={(a,'H'):avg(g,a,'I',0) for a in(0,120)}; e.update({(a,q):avg(s,a,q) for a in(0,60,120) for q in 'ZX'})
    R['U']=e[0,'Z']+e[120,'Z']+e[0,'H']-e[120,'H']; R['UX']=e[0,'Z']+e[120,'Z']+e[0,'X']-e[120,'X']; R['eraser']=e[60,'Z']+e[0,'Z']+e[0,'X']-e[60,'X']
    R['own']=[avg(s,a,'I') for a in(0,60,120)]; R['e']={str(q):x for q,x in e.items()}
    return R
print("1 QUANTUM THEORY WITH COHERENCE v (yardstick). H: device used on a fresh body; X: device asked at right angles")
for v in(F(1),F(8,9),F(7,8),h,F(0)):
    q=quantum(v); p=q['p'].a
    print(f"  v={v}: p={p} phases 180,90,53.1: {q['phase']} copied {q['copied']} | S: H {q['U']}  X {q['UX']}  eraser {q['eraser']} | 3p-7/8={3*p-F(7,8)} 4p-3/2={4*p-F(3,2)} 2p+1/4={2*p+F(1,4)}")
q=quantum(F(1)); print("  the averages:",q['e']," own averages 0,60,120:",q['own'])
# ---------- three bodies: one body with two partners
print("2 ONE BODY WITH TWO PARTNERS: B copied onto M or not; S of A with B, S of A with M, settings X")
def sx(d,j):
    f=lambda a,q:avg(d,a,*[q if i==j else 'I' for i in(1,2)]); return f(0,'Z')+f(120,'Z')+f(0,'X')-f(120,'X')
ab=contact(group(DIR[0],BL),0,1); full=contact(contact(group(DIR[0],BL,BL),0,1),1,2)
print("  no copy:",sx({w+x:c for w,c in ab.items() for x in 'IZ'},1),"and",sx({w+x:c for w,c in ab.items() for x in 'IZ'},2)," | full copy:",sx(full,1),"and",sx(full,2)," sum never above 4 in any silent world (D2 two_listeners; Toner)")
# ---------- world W_t: all quantum pairs, fitting lists, wrong triples
print("3 WORLD W_t plus the contact of the common experiment")
def chance(d,signs,qs):
    n=len(qs); t=k(0)
    for S in product((0,1),repeat=n):
        c=avg(d,*[q if b else 'I' for b,q in zip(S,qs)])
        for b,s in zip(S,signs): c=c*(s if b else 1)
        t=t+c
    return t*F(1,2**n)
Q['Y']={'Y':k(1)}
for t in(F(1,4),F(3,8),h):
    W={'III':k(1),'XXX':k(t),'XYY':k(-t),'YXY':k(-t),'YYX':k(-t)}
    lo=lambda d:min((chance(d,s,qs).a,s,qs) for s in product((1,-1),repeat=3) for qs in product('XYZ',repeat=3))
    a=contact(W,0,1); b=contact(a,0,2); print(f"  t={t}: least chance of three single answers: before {lo(W)[0]}, after one contact {lo(a)[0]}, after two contacts {lo(b)}")
# ---------- finite worlds with own contents: marks at six places
yes=lambda m,t:(m-t//60+1)%6<=2
st=lambda t:{(t//60)%6:F(1,2),(t//60+1)%6:F(1,4),(t//60-1)%6:F(1,4)}
def read(world,s,i,j,t):
    """ball i read by ball j. ball = [mark, last partner, spent?, pointer, stored mark, stored key]"""
    x,d=s[i],s[j]
    if world=='lossy':
        a=0 if yes(x[0],t) else 3; x[0]=(d[0]+a)%6; d[0]=(t//60+a)%6; d[3]=a//3; return
    if not d[2]:
        a=0 if yes(x[0],t) else 1; d[4],d[5]=x[0],x[1]; x[0]=(d[0]+3*a)%6; x[1]=j; d[2],d[3]=1,a; return
    if world=='locks' and x[1]==j and d[1] is None: x[0],x[1]=d[4],d[5]; d[2]=d[3]=0      # keys untouched: runs back
def copy(world,s,j,m): s[m][3]=s[j][3]; s[j][1]=m
def sums(world,acts,f,stock=(0,60,60,60),sure=None):
    t=F(0)
    for ms in product(*[st(x).items() for x in stock]):
        if sure and sure==-1: pass
        s=[[m,None,0,0,0,None] for m,_ in ms]; w=F(1)
        for _,c in ms: w*=c
        if sure==-1: s[0][0]=(s[0][0]+3)%6
        for a in acts:
            if a[0]=='r': read(world,s,*a[1:])
            else: copy(world,s,*a[1:])
        t+=w*f(s)
    return t
sg=lambda s,i,t:1 if yes(s[i][0],t) else -1; pt=lambda s,j:1-2*s[j][3]
def marks(world):
    C=('r',0,1,60); R={}
    R['p']=[sums(world,[C,C],lambda s:F(1+e*sg(s,0,0),2),sure=e) for e in(1,-1)]
    R['copied']=[sums(world,[C,('c',1,2),C],lambda s:F(1+e*sg(s,0,0),2),sure=e) for e in(1,-1)]
    H=[C,('r',3,1,60)]; stk=(0,60,60,0)
    eZ=lambda a:sums(world,[C],lambda s:sg(s,0,a)*pt(s,1)); eH=lambda a:sums(world,H,lambda s:sg(s,0,a)*sg(s,3,0),stock=stk)
    R['U']=eZ(0)+eZ(120)+eH(0)-eH(120); R['avg']=[str(x) for x in(eZ(0),eZ(120),eH(0),eH(120))]
    # bag test: couple against the sorted mixture: 3/4 yes along 60 with pointer up, 1/4 no with pointer down, each pair made without the other, devices spent on a stranger
    def bag(f,more=(),third=60,again=False):
        t=F(0)
        for c,y in((F(3,4),1),(F(1,4),-1)):
            # stranger (ball 2) sure yes/no along 60 serves device 1; ball 0 is made sure along 60
            for ms in product(st(60 if y==1 else 240).items(),st(60).items(),st(60 if y==1 else 240).items(),st(third).items()):
                s=[[m,None,0,0,0,None] for m,_ in ms]; w=c
                for _,x in ms: w*=x
                read(world,s,2,1,60)
                for a in more: read(world,s,*a)
                if again: read(world,s,0,1,60)
                t+=w*f(s)
        return t
    U=(3,1,60); d=[]
    for a in(0,60,120):
        d.append(abs(bag(lambda s:sg(s,0,a)*pt(s,1))-sums(world,[C],lambda s:sg(s,0,a)*pt(s,1))))
        for b in(0,120): d.append(abs(bag(lambda s:sg(s,0,a)*sg(s,3,b),[U],0)-sums(world,H,lambda s:sg(s,0,a)*sg(s,3,b),stock=stk)))
    R['bag']=(max(d),bag(lambda s:F(1+sg(s,0,0),2),again=True),R['p'][0]); return R
print("4 FINITE WORLDS. p: start yes, start no | copied | S of the uncopied test | bag test: largest difference apart; share of old answer after meeting again: sorted mixture, couple")
for w in('locks','ages','lossy'):
    R=marks(w); print(f"  {w}: p={[str(x) for x in R['p']]} copied={[str(x) for x in R['copied']]} averages {R['avg']} S={R['U']} bag: {[str(x) for x in R['bag']]}")
m=loss(contact(group(DIR[0],BL),0,1),1,F(0)); c=contact(group(DIR[0],BL),0,1)
print("  quantum bag: difference apart (0 against X):",avg(c,0,'X')-avg(m,0,'X'),"rejoined: mixture",(1+avg(contact(m,0,1),0,'I'))*h,"couple",(1+avg(contact(c,0,1),0,'I'))*h)
# reciprocal two-valued matter: (q,p); contact notes q and kicks p; only 0 and 90 degrees exist
def rec(acts,f):
    t=F(0)
    for a,b,c in product((0,1),repeat=3):
        s=[[a,0],[0,b],[0,c]]                       # body: partner letter known (yes along A), q unknown; devices blank, partner unknown
        for i,j in acts: s[j][0]^=s[i][0]; s[i][1]^=s[j][1]
        t+=F(f(s),8)
    return t
L=[lambda s:1-2*s[0][0],lambda s:1-2*s[0][1]]; M=[lambda s:1-2*s[1][0],lambda s:1-2*s[1][1]]; tab=[[rec([(0,1)],lambda s:x(s)*y(s)) for y in M] for x in L]
import itertools
best=max(sum(e[i]*tab[i//2][i%2] for i in range(4)) for e in product((1,-1),repeat=4) if e[0]*e[1]*e[2]*e[3]==-1)
print("  reciprocal matter (90 degrees only): way fair; p uncopied",rec([(0,1),(0,1)],lambda s:s[0][1]==0),"copied",rec([(0,1),(1,2),(0,1)],lambda s:s[0][1]==0),"table",[[str(x) for x in r_] for r_ in tab],"S",best)
# ways with positive weights; waves; logs with two readers who throw their own dice
print("  positive ways: p=5/8 always; S of the uncopied test = quantum value at v=0:",quantum(F(0))['U'])
o=[quantum(F(1))['own'][i].a for i in(0,2)]; print("  logs, two readers, own dice, common log: S =",o[0]*h+o[1]*h+o[0]*F(1,4)-o[1]*F(1,4)," waves (products of mean energies): the same; best of any own contents 2")
# ---------- dial worlds: tables and return set separately
print("5 DIAL WORLDS: q sets the link, w sets the return. Same single-body counts, silent. (p, S with H, S with X)")
for w in(F(0),F(1)):
    for q_ in(F(0),F(1)): R=quantum(q_,w); print(f"  w={w} q={q_}: p={R['p']} S_H={R['U']} S_X={R['UX']} own averages {R['own']}")
# ---------- ceilings from silence alone, given the calibrated averages (complete search over the extreme tables: closed form checked by search on a grid of counts)
def top(a0,a1,N=16):
    """max of E(0,W)-E(120,W) over all silent tables with given averages, W any two-valued question; counts out of N"""
    b=-9
    for m in range(-N,N+1,2):
        e0=1-abs(a0-F(m,N)); e1=-(1-abs(a1+F(m,N))); b=max(b,e0-e1)
    return b
print("6 SILENCE ALONE, averages 1/4 and 1/4: E(0,W)-E(120,W) <=",top(F(1,4),F(1,4)),"so S <=",1+top(F(1,4),F(1,4)),"; quantum with X:",quantum(F(1))['UX'],"; own contents 2")
print("  other start angles, cos=c (c, ceiling 2c+2-2c^2, quantum 2c+2s^2):",[(str(c),str(2*c+top(c*c,c*c,50)),str(2*c+2*(1-c*c))) for c in(F(0),F(3,5),F(4,5))])
# ---------- three ways
print("7 THREE WAYS, all open, marks only, all runs counted: open - (one marked) + 2(all marked)")
def amp(w,sig,blocks): N=sum(x*x for x in w); return sum(sum(sig[i]*w[i]*w[i] for i in b)**2 for b in blocks)/F(N*N)
part3=[[(0,1,2)],[(0,),(1,2)],[(1,),(0,2)],[(2,),(0,1)],[(0,),(1,),(2,)]]
for w in((1,1,1),(1,2,3)): print("  quantum, logs, waves, amounts",w,[str(amp(w,s,part3[0])-sum(amp(w,s,b) for b in part3[1:4])+2*amp(w,s,part3[4])) for s in product((1,-1),repeat=3)][:4])
key=lambda mk:F(1) if not mk else h; print("  key world:",key(())-3*key((0,))+2*key((0,1,2)))
# ---------- worlds with S = 4 written as families of unitaries
def mm(A,B): return [[sum(x*y for x,y in zip(p,c)) for c in zip(*B)] for p in A]
def had(n): return [[(-1)**bin(a&b).count('1') for b in range(n)] for a in range(n)]
H4=had(4); V=[[z*x for x in row] for z,row in zip((1,1j,1j,1),H4)]
Ux=lambda x,y:[H4[i^(x&y)] for i in range(4)]
LITU=lambda x,y:[[((-1)**((i>>1)&(j>>1)) if (i&1)==((i>>1)^(j>>1)^(j&1)^(x&y)) else 0) for j in range(4)] for i in range(4)]
def look(U,psi):
    o=[abs(sum(a*b for a,b in zip(row,psi)))**2 for row in U]; n=sum(o); return [F(round(x),round(n)) for x in o]
def report(name,U,start,second):
    S=0
    for x,y in product((0,1),repeat=2): o=look(U(x,y),start); S+=(-1)**(x&y)*(o[0]+o[3]-o[1]-o[2])
    R=lambda o:o[0]+o[2]                               # chance that the right side shows 0
    sig=[[str(R(look(second(x,y),start))) for x in(0,1)] for y in(0,1)]
    basis=all(R(look(U(x,y),[int(i==j) for i in range(4)]))==h for x in(0,1) for y in(0,1) for j in range(4))
    print(f"  {name}: S={S}; right side fair from every configuration: {basis}; right side shows 0, for y=0 then y=1, each x=0,x=1: {sig}")
print("8 WORLDS WITH S=4 AS FAMILIES OF ACTS")
start=[row[0] for row in V]
report("control V,U; act done twice after V",Ux,start,lambda x,y:mm(Ux(x,y),Ux(x,y)))
start0=[1,0,0,0]
report("control, configuration 00 as start (S is then that of one act); act done twice",Ux,start0,lambda x,y:mm(Ux(x,y),Ux(x,y)))
report("16x16 example; act done twice",LITU,start0,lambda x,y:mm(LITU(x,y),LITU(x,y)))
report("16x16 example; act on a linked start 00+11",LITU,[1,0,0,1],LITU)

# ---------- a deterministic world with S=4 (law of D2's folder, rewritten): body = [name, r, h, state 0 open 1 locked 2 spent]
print("9 DETERMINISTIC WORLD OF NAMES AND CALLS (D2's law, own program)")
def meet(w,n): r_=w[0][1]^w[1][1]; h_=w[0][2]^w[1][2]; w[0][:]=[n,r_,h_,0]; w[1][:]=[n,r_,h_,0]
def askc(w,i,a):
    b=w[i]; o=b[1]^(a&b[2]); nm=b[0]; b[1:]=[o,b[2],2]
    for j,c in enumerate(w):
        if j!=i and c[3]==0: c[1]^=a&c[2]; c[2]=a; c[3]=int(c[0]==nm)
    return o
def calls(meetings,a,b):
    out=[]
    for r0,r1 in product((0,1),repeat=2):              # unknown digits; h blank
        w=[[0,r0,0,0],[1,r1,0,0]]
        for n in range(meetings): meet(w,2+n)
        x=askc(w,0,a); out.append((x,askc(w,1,b)))
    return out
for m in(1,2):
    S=sum((-1)**(a&b)*sum(F((-1)**(x^y),4) for x,y in calls(m,a,b)) for a,b in product((0,1),repeat=2))
    print(f"  met {m}x: S={S}; second partner asked 1 shows 1 in", [str(sum(F(y,4) for x,y in calls(m,a,1))) for a in(0,1)],"of the runs for a=0, a=1")
# ---------- lists with S above 2: the couple may have ANY average y for the pair YY, which the four settings don't show; C and quarter turns act on the couple
print("10 FAIR COUPLE WITH S=4t (averages ZZ=ZX=XZ=t, XX=-t) plus an unknown average y of YY: which y keep all chances >= 0 after plans of n acts")
def quarter(d,i): return {w[:i]+{'X':'Z','Z':'X','Y':'Y','I':'I'}[w[i]]+w[i+1:]:(-c if w[i]=='Y' else c) for w,c in d.items()}
ACTS={'C':lambda d:contact(d,0,1),'C back to front':lambda d:contact(d,1,0),'turn 1':lambda d:quarter(d,0),'turn 2':lambda d:quarter(d,1)}
def least(d): return min(chance(d,s,q).num() for s in product((1,-1),repeat=2) for q in product('XZ',repeat=2))
def window(t,depth):
    """y must satisfy c0 + c1*y >= 0 for every plan of at most `depth` acts and every pair of answers"""
    two=[{'II':k(1),'ZZ':k(t),'ZX':k(t),'XZ':k(t),'XX':k(-t),'YY':k(y)} for y in(0,1)]
    lo,hi=F(-1),F(1); todo=[((),two)]; seen=set(); res=[]
    for n in range(depth+1):
        new=[]
        for pl,(x0,x1) in todo:
            for q in product('XYZ',repeat=2):
                for s_ in product((1,-1),repeat=2):
                    a=chance(x0,s_,q).a; b=chance(x1,s_,q).a-a
                    if b>0: lo=max(lo,-a/b)
                    elif b<0: hi=min(hi,-a/b)
                    elif a<0: lo,hi=F(1),F(-1)
            for nm,f in ACTS.items():
                y=(f(x0),f(x1)); ky=tuple(sorted((w,str(c)) for z in y for w,c in z.items() if c!=0))
                if ky not in seen: seen.add(ky); new.append((pl+(nm,),y))
        res.append((str(lo),str(hi)) if lo<=hi else 'none'); todo=new
    return res
for t in(F(1),F(4,5),F(3,4),F(5,7),F(7,10),F(2,3),h): print(f"  t={t}, S={4*t}: y allowed after 0,1,2,3 acts:",window(t,3))
print("   the same couple, one partner also asked along 60 deg from Z: chance of (yes, no) = (1 - t*(1+sqrt3)/2)/4, negative for S =4t >",round(8/(1+3**.5),4),"; any direction: for S > 2sqrt2")
print("11 TIE  S = 3p - 7/8 (F1: a couple that meets again counts like a weighted mixture of unlinked couples)")
for n,p,S in(("quantum theory, v=1",F(1),F(17,8)),("quantum theory, v=0; ages; positive ways",F(5,8),F(1)),("locks; dial w=1 q=0",F(1),F(1)),("dial w=0 q=1",F(5,8),F(17,8))): print(f"  {n}: p={p} S={S} predicted from p: {3*p-F(7,8)}",3*p-F(7,8)==S)
print("12 AFTER CRITICISM: own recount of worlds named by the opponents")
# coin world (IC): body = mark; device = pointer and hidden digit c; contact writes the way, and mirrors the mark about 60 deg if c is set
def cm(m,d): return ((2-m)%6 if d[1] else m),(d[0]^(0 if yes(m,60) else 1),d[1])
def coin(f): return sum(w*w2*f(m,c,n)/2 for m,w in st(0).items() for n,w2 in st(0).items() for c in(0,1))
val=lambda m,t:1 if yes(m,t) else -1
def one(t,q):
    def f(m,c,n):
        a,d=cm(m,(0,c)); return val(a,t)*((1-2*d[0]) if q=='Z' else val(cm(n,d)[0],0))
    return coin(f)
e=[one(0,'Z'),one(120,'Z'),one(0,'H'),one(120,'H')]; S=e[0]+e[1]+e[2]-e[3]
def back(m,c,n): a,d=cm(m,(0,c)); return F(1+val(cm(a,d)[0],0),2)
def backc(m,c,n): a,d=cm(m,(0,c)); return sum(F(1+val(cm(a,(d[0],k_))[0],0),4) for k_ in(0,1))
own=[coin(lambda m,c,n,t=t:val(cm(m,(0,c))[0],t)) for t in(0,60,120)]; p=coin(back)
print("  coin world: averages",[str(x) for x in e],"S =",S,"p =",p,"copied (c redrawn)",coin(backc),"own averages",[str(x) for x in own],"| general tie gives",e[0]+e[1]+F(3,2)*(2*p-1)-own[0]/2-own[2],"; 3p-7/8 =",3*p-F(7,8))
# quantum device whose blank is a fair mixture: letter Z of the blank is 0
m=contact(group(DIR[0],{'I':1}),0,1); g=contact({a+b:x*y for a,x in m.items() for b,y in DIR[0].items()},2,1)
print("  mixed blank: p =",(1+avg(contact(m,0,1),0,'I'))*h,"S =",avg(m,0,'Z')+avg(m,120,'Z')+avg(g,0,'I',0)-avg(g,120,'I',0))
# note about the last partner (DX): half turn of the body about the axis at an immediate second meeting; 'third meeting' variant: at the third
def nt(n,at):
    d=group(DIR[0],BL)
    for i in range(1,n+1):
        d=contact(d,0,1)
        if i==at: d=turn(d,0,F(-1),F(0))
    return (1+avg(d,0,'I'))*h
print("  note at the 2nd meeting: p after 2, 4 contacts",nt(2,2),nt(4,2),"| at the 3rd:",nt(2,3),nt(4,3),"; S is quantum (17/8): the test has one contact of the couple")
# names and calls: records kept (DX): couples 0-1, 2-3; ask 0 and 2; 1 and 3 meet for the FIRST time; stranger 4 is asked a; then 1 is asked 1
good=[]
for s0,s2 in product((0,1),repeat=2):
    res={0:set(),1:set()}
    for a in(0,1):
        for rs in product((0,1),repeat=5):
            w=[[10+i,rs[i],0,0] for i in range(5)]
            meet([w[0],w[1]],20); meet([w[2],w[3]],21); x=askc(w,0,s0); y=askc(w,2,s2)
            meet([w[1],w[3]],22); askc(w,4,a); z=askc(w,1,1)
            res[a].add(z^x^y)
    if len(res[0])==len(res[1])==1 and res[0]!=res[1]: good.append((s0,s2))
print("  names and calls, no pair meets twice: the far choice a is read for certain with settings of the two earlier questions in",good)
