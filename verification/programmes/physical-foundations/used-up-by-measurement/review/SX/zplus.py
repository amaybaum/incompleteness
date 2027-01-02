# Opponent's own code for world Z and for Z+ (Z with two more contacts that obey the one-bit condition).
# A carrier: [q,p, link] ; link = None or [partner, odd] ; 'odd' = was q<->p exchanged an odd number of times since the pair was made:
# a THIRD hidden content, needed by the link, because the two bits r,r don't tell which of them was asked.
import itertools,random,collections
class Z:
    def __init__(s,cont,pairs):
        s.q=[c[0] for c in cont]; s.p=[c[1] for c in cont]; s.L=[None]*len(cont)
        for a,b in pairs: s.L[a]=[b,0]; s.L[b]=[a,0]
    def H(s,i):
        s.q[i],s.p[i]=s.p[i],s.q[i]
        if s.L[i]: s.L[i][1]^=1
    def spend(s,i,lane):                     # lane: which present bit survives (0 q, 1 p)
        if s.L[i] is None: return
        b,odd=s.L[i]; oddb=s.L[b][1]; s.L[i]=s.L[b]=None
        if lane^odd:                          # original p was asked: far original p turns over
            if oddb: s.q[b]^=1
            else: s.p[b]^=1
    def K(s,i,j): s.spend(i,0); s.spend(j,1); a,b=s.q[i],s.p[j]; s.q[i]=s.q[j]=a; s.p[i]=s.p[j]=b; return a
    def nand(s,i,j): s.spend(i,0); s.spend(j,0); v=1-(s.q[i]&s.q[j]); s.q[i]=s.q[j]=v; s.p[i]=s.p[j]=0; return v
    def ask(s,h,m):                           # the MARK of m chooses the question to h
        s.spend(m,0); y=s.q[m]; s.spend(h,y); v=s.p[h] if y else s.q[h]; s.q[h]=v; s.p[h]=0; s.p[m]=0; return v
    def do(s,t): return getattr(s,t[0])(*t[1:])
# 1. One history: settings are marks, answers are noted, the notes are judged by nand contacts inside the world.
def xor_marks(w,a,b,bl):                      # a xor b written on new carriers; a, b survive as notes. bl: blanks with mark 0
    def copy(c): d=bl.pop(); w.K(c,d); return d
    n=copy(a); m=copy(b); w.nand(n,m)         # n,m = nand(a,b)
    a2=copy(a); w.nand(a2,n); b2=copy(b); w.nand(b2,m); w.nand(a2,b2); return a2
won=tot=0
for order in (0,1):
  for sx,sy,r,*u in itertools.product((0,1),repeat=3+3):
    w=Z([(r,r),(r,r),(sx,u[0]),(sy,u[1])]+[(0,u[2]^(k&1)) for k in range(40)],[(0,1)]); bl=list(range(4,44))
    for t in ([('ask',0,2),('ask',1,3)] if order==0 else [('ask',1,3),('ask',0,2)]): w.do(t)
    nA,nB=bl.pop(),bl.pop(); w.K(0,nA); w.K(1,nB)
    x=xor_marks(w,nA,nB,bl)
    c1=bl.pop(); w.K(2,c1); c2=bl.pop(); w.K(3,c2); w.nand(c1,c2); one=bl.pop(); two=bl.pop(); w.K(c1,one); w.nand(c1,one)  # c1 = sx and sy
    z=xor_marks(w,x,c1,bl)                    # mark 0 = won
    assert w.q[0]==w.q[nA] and w.q[1]==w.q[nB] and w.q[2]==sx and w.q[3]==sy   # halves, notes and setting records agree at the end
    tot+=1; won+= w.q[z]==0
print('one history: settings as marks, notes, verdict written by contacts: won',won,'of',tot,'-> S = 8*won/tot-4 =',8*won/tot-4)
# 2. Silence, three labs, adaptive random plans, every start counted. Lab A 0..4, lab B 5..9, lab C 10..13. Links a0b5 a1b6 b7c10 a2c11.
pairs=[(0,5),(1,6),(7,10),(2,11)]; labs={'A':(0,1,2,3,4),'B':(5,6,7,8,9),'C':(10,11,12,13)}
starts=[]
for r in itertools.product((0,1),repeat=4):
  for u in itertools.product((0,1),repeat=2):
    c=[None]*14
    for (a,b),v in zip(pairs,r): c[a]=c[b]=(v,v)
    c[3]=(0,u[0]); c[4]=(0,0); c[8]=(0,u[1]); c[9]=(0,0); c[12]=(0,0); c[13]=(1,0); starts.append(c)
def act(plan,lab,lg,extra=()):                # act chosen by the plan as a fixed function of the lab's complete results
    rnd=random.Random(f'{plan}|{lab}|{lg}'); i,j=rnd.sample(labs[lab],2)
    return rnd.choice([('H',i),('K',i,j),('K',i,j),('nand',i,j),('ask',i,j),('ask',i,j)]+[(e,i,j) for e in extra])
def law(sched,plans,cls=Z,extra=()):
    c=collections.Counter()
    for st in starts:
        w=cls(st,pairs); lg={'A':(),'B':(),'C':()}
        for lab in sched:
            if plans[lab] is None: continue
            lg[lab]+=(w.do(act(plans[lab],lab,lg[lab],extra if lab=='B' else ())),)
        c[lg['B']]+=1
    return c
def trial(N,cls=Z,extra=(),seed=5):
    rnd=random.Random(seed); bad=0
    for t in range(N):
        sched=[rnd.choice('AABBC') for _ in range(18)]; pb=rnd.random(); pc=rnd.random()
        l=[law(sched,{'A':pa,'B':pb,'C':p2},cls,extra) for pa,p2 in ((None,None),(rnd.random(),pc),(rnd.random(),pc))]
        bad+= not(l[0]==l[1]==l[2])
    return bad
print('three labs, adaptive plans of 18 acts, 64 starts each: laws of B\'s complete results that differ:',trial(700),'of 700 plans')
class Zy(Z):                                   # control: one contact that reads q and spares p
    def look(s,i,j): return s.q[i]
print('control, B may also look and spare: differ',trial(300,Zy,('look','look')),'of 300')
class Zs(Z):                                   # control: overwritten p of the source goes to the sink; B also reads the sink
    def K(s,i,j): h=s.p[i]; v=super().K(i,j); return (v,h)
print('control, B may read the sink of his K: differ',trial(300,Zs),'of 300')
# 3. In Z itself (H and K only) every bit is at all times a copy of ONE starting bit: no comparison, no verdict, no decision by a mark.
