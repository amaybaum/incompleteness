# World Z, complete law with its far link, all starts counted. See REPORT, section 3.
import itertools, collections, random
from fractions import Fraction as F
# carrier i: [q,p]. link: for a linked carrier i: partner, orientation bit (turned by H an odd number of times), twist g of the pair.
class W:
    def __init__(s,c,links):
        s.c=[list(x) for x in c]; s.l={}
        for a,b,g in links: s.l[a]=[b,0,g]; s.l[b]=[a,0,g]
    def H(s,i):
        s.c[i].reverse()
        if i in s.l: s.l[i][1]^=1
    def used(s,i,lane):            # first contact of a linked carrier: lane = the bit of i that survives
        if i in s.l:
            b,o,g=s.l.pop(i); _,ob,_=s.l.pop(b)
            t=lane^o                # the question in the original names: 0 = q, 1 = p
            if t and g: s.c[b][1^ob]^=1   # the far act: the far half's original p turns over
    def K(s,i,j):                   # both get (q_i,p_j); q_j and p_i are overwritten
        s.used(i,0); s.used(j,1)
        s.c[i]=s.c[j]=[s.c[i][0],s.c[j][1]]; s.c[i]=list(s.c[i]); s.c[j]=list(s.c[j]); return s.c[i][0]
def run(word,start,links):
    w=W(start,links); rec={}
    for st in word:
        if st[0]=='H': w.H(st[1])
        else: rec[len(rec)]=(st[1],w.K(st[1],st[2]))
    return w,rec
# Bell test: a=0, b=1, blanks 2,3; each side: (H if setting 1), K(half, blank)
def S(g):
    s=0
    for x in (0,1):
        for y in (0,1):
            for order in (0,1):
                e=0
                for r,u,v in itertools.product((0,1),repeat=3):
                    A=[('H',0)]*x+[('K',0,2)]; B=[('H',1)]*y+[('K',1,3)]
                    w,rec=run(A+B if order==0 else B+A,[(r,r),(r,r),(0,u),(0,v)],[(0,1,g)])
                    assert w.c[2][0]==w.c[0][0] and w.c[3][0]==w.c[1][0]   # lasting, repeatable marks
                    e+=(-1)**(w.c[2][0]^w.c[3][0])
                if order==0: e0=e
                else: assert e==e0                                          # statistics don't depend on the order
            s+=(-1 if x&y else 1)*F(e,8)
    return s
print('S with twisted links',S(1),', with untwisted links',S(0))
# B's lab: two halves b1,b2 and two carriers of his own. All of B's words; A acts before, between or never.
# The complete list of B's results is compared. Carriers 0,1 = a1,a2; 2,3 = b1,b2; 4 = blank; A's blanks 5,6.
mv=[('H',i) for i in (2,3,4)]+[('K',i,j) for i in (2,3,4) for j in (2,3,4) if i!=j]
Aplans={'none':[], '00':[('K',0,5),('K',1,6)],'10':[('H',0),('K',0,5),('K',1,6)],'11':[('H',0),('H',1),('K',0,5),('K',1,6)],
        'crossed':[('H',0),('K',0,1)],'twice':[('K',0,5),('H',0),('K',0,6)]}
starts=[([(r1,r1),(r2,r2),(r1,r1),(r2,r2),(0,u),(0,0),(0,0)],[(0,2,1),(1,3,1)]) for r1,r2,u in itertools.product((0,1),repeat=3)]
def law(word,pos,plan):
    c=collections.Counter()
    for st,l in starts:
        w=W(st,l); out=[]
        for k,m in enumerate(word+(None,)):
            if k==pos:
                for a in plan: w.H(a[1]) if a[0]=='H' else w.K(a[1],a[2])
            if m is None: break
            if m[0]=='H': w.H(m[1])
            else: out.append(w.K(m[1],m[2]))
        c[tuple(out)]+=1
    return c
n=bad=0
for L in range(1,5):
    for word in itertools.product(mv,repeat=L):
        ref=law(word,0,Aplans['none'])
        for name,p in Aplans.items():
            if name=='none': continue
            for pos in range(L+1):
                n+=1; bad+= law(word,pos,p)!=ref
print('B\'s words up to 4 contacts x A\'s plans x times compared:',n,', different laws of B\'s complete results:',bad)
# where the digits are: the whole reachable set of B's lab, symbols only (q of half, p of half)
def reach(Kfun,nc=3):
    st0=(('q','p'),)+tuple((0,'u%d'%i) for i in range(1,nc)); seen={st0}; todo=[st0]; both=0
    while todo:
        s=todo.pop(); regs={r for c in s for r in c}
        if s!=st0 and {'q','p'}<=regs and not any(set(c)=={'q','p'} for c in s): both+=1
        for i in range(nc):
            t=list(s); t[i]=(s[i][1],s[i][0]); t=tuple(t)
            if t not in seen: seen.add(t); todo.append(t)
            for j in range(nc):
                if i!=j:
                    t=list(s); t[i],t[j]=Kfun(s[i],s[j]); t=tuple(t)
                    if t not in seen: seen.add(t); todo.append(t)
    return len(seen),both
print('K of world Z: lab states',*reach(lambda a,b:((a[0],b[1]),(a[0],b[1]))),' (second number: states in which both digits of the half live apart)')
print('same, but the overwritten digit goes to the other carrier:',*reach(lambda a,b:((a[0],b[1]),(a[0],a[1]))))
print('same, but the source keeps its own hidden bit:',*reach(lambda a,b:((a[0],a[1]),(a[0],b[1]))))
# opposite controls: one contact more
def control(extra,word):
    res=[]
    for x in (0,1):
        c=collections.Counter()
        for r,u in itertools.product((0,1),repeat=2):
            w=W([(r,r),(r,r),(0,u),(0,0),(0,0)],[(0,1,1)])
            if x: w.H(0)
            w.K(0,4); out=[]
            for m in word:
                if m[0]=='H': w.H(m[1])
                elif m[0]=='K': out.append(w.K(m[1],m[2]))
                else: out.append(extra(w,m[1],m[2]))
            c[tuple(out)]+=1
        res.append(dict(c))
    return res
def look(w,i,j): return w.c[i][0]                     # a look without contact
def C(w,i,j): w.c[j][0]^=w.c[i][0]; w.c[i][1]^=w.c[j][1]; return w.c[j][0]
print('control, look without contact then H and K:',control(look,[('X',1,2),('H',1),('K',1,2)]))
print('control, plain C with a blank whose p is known (H on a blank):',control(C,[('X',1,3),('H',1),('K',1,2)]))
