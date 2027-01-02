"""The nine comparisons of section E3 in one circuit, for several worlds. All numbers exact.
A starts "yes" along 0. Way = its answer along 60 (weights 3/4, 1/4). Contact C(A,B), copy K(B,M,c) of strength s=sqrt(1-c^2), phase on B, question 0 to A.
Quantum states: psi(a,b,m,..) = r(a) u(a,b,m,..), r(yes)=sqrt 3, r(no)=1; u has entries x+iy with rational x, y. So no root is ever needed."""
import sys; from fractions import Fraction as F
OB="../../WT/al/verification/programmes/physical-foundations/alike-from-inside/"
sys.path[:0]=[OB+"NR",OB+"JT"]
Q=5                                              # bodies A B M N1 N2
def mul(z,w): return (z[0]*w[0]-z[1]*w[1],z[0]*w[1]+z[1]*w[0])
def start(): return {(0,)*Q:(F(1,2),F(0)),(1,)+(0,)*(Q-1):(F(1,2),F(0))}
def norm(u): return sum((3 if s[0]==0 else 1)*(z[0]**2+z[1]**2) for s,z in u.items())
def add(d,k,z): o=d.get(k,(F(0),F(0))); d[k]=(o[0]+z[0],o[1]+z[1])
def fl(s,j): return s[:j]+(1-s[j],)+s[j+1:]
def contact(i,j):
    def g(u):
        d={}
        for s,z in u.items(): add(d,fl(s,j) if s[i] else s,z)
        return d
    g.who=(i,j); return g
def part(i,j,c,sn,back=False):                   # if body i says no, body j is turned: blank -> c blank + sn marked
    if back: sn=-sn
    def g(u):
        d={}
        for s,z in u.items():
            if not s[i]: add(d,s,z)
            else:
                add(d,s,mul((c,F(0)),z)); add(d,fl(s,j),mul((sn if s[j]==0 else -sn,F(0)),z))
        return d
    g.who=(i,j); return g
def phase(i,cs,sn):
    def g(u): return {s:(mul((cs,sn),z) if s[i] else z) for s,z in u.items()}
    g.who=(i,); return g
def ask(u,yes=True):                             # A along 0: psi -> projection on (sqrt3/2, 1/2)
    d={}
    for s,z in u.items():
        r=s[1:]; k=F(3,4) if s[0]==0 else F(1,4)
        add(d,(0,)+r,mul((k,F(0)),z)); add(d,(1,)+r,mul((k,F(0)),z))
    if yes: return d
    e=dict(u); 
    for s,z in d.items(): add(e,s,(-z[0],-z[1]))
    return e
def look(u,j,v): return {s:z for s,z in u.items() if s[j]==v}
def lookX(u,j,v):                                # body j asked at right angles to its pointer
    d={}; h=F(1,2)
    for s,z in u.items(): add(d,s,(h*z[0],h*z[1])); t=(-h if v else h); add(d,fl(s,j),(t*z[0],t*z[1]))
    return d
def run(acts):
    u=start()
    for a in acts: u=a(u)
    return u
p=lambda acts: norm(ask(run(acts)))
# the world of logs: each body holds only {tick: act}; a contact joins the logs of those who meet. A body answers from its own log alone.
def logs(acts,extra=()):
    L=[{} for _ in range(Q)]
    for t,a in enumerate(acts):
        J={}
        for k in a.who: J.update(L[k])
        J[t]=a
        for k in a.who: L[k]=dict(J)
    return L
def plog(acts): L=logs(acts); return norm(ask(run([L[0][t] for t in sorted(L[0])])))
C=contact(0,1); K=contact(1,2); c,s=F(3,5),F(4,5)
P=part(1,2,c,s); N1=part(1,3,c,s); N2=part(1,4,c,s); iP,iN1,iN2=[part(1,j,c,s,True) for j in(2,3,4)]
rows=[("1 unmarked",[]),("1' unmarked, phase 180 on A's way",[phase(0,F(-1),F(0))]),("2 marked, device kept apart",[C]),("3 marked, device touched by nobody, run back (6)",[C,C]),
("4 marker copied, not run back",[C,K]),("5 copied, run back, copy ignored",[C,K,C]),("6 phase 53.1 (cos 3/5), run back",[C,phase(1,F(3,5),F(4,5)),C]),("6' phase 180, run back",[C,phase(1,F(-1),F(0)),C]),
("7 partial record kept (overlap 3/5), run back",[C,P,C]),("7' partial record handed back first",[C,P,iP,C]),("8 spread to two neighbours, run back",[C,N1,N2,C]),("8' one of them collected",[C,N1,N2,iN1,C]),
("8'' both collected",[C,N1,N2,iN2,iN1,C]),("9 run back with ANOTHER blank device",[C,contact(0,3)]),("9' original device, used a second time",[C,C,C,C])]
# the finite worlds of last round
import locks
from joint_laws import yes,st,R
from itertools import product
def balls(law,mk,n=3):
    def f(acts):
        t=F(0)                                   # chance of the OLD answer, starts yes and no in equal shares
        for no,xs in product((0,3),product(*[st(0 if k==0 else 1).items() for k in range(n)])):
            w=F(1,2); m=[]
            for a,b in xs: w*=b; m.append(a)
            m[0]=(m[0]+no)%6
            z=mk(m)
            for a in acts: z=a(z)
            if yes(law(z),0)==(no==0): t+=w
        return t
    return f
LK=balls(lambda z:z[0][0],lambda m:tuple((x,)+(0,)*7 for x in m)); M6=balls(lambda z:z[0],lambda m:list(m))
AGE=balls(lambda z:z[0][0],lambda m:[(x,0) for x in m])
from joint_laws import Ag
lC,lK,l9=locks.reading(0,1,1),locks.copying(1,2),locks.reading(0,2,1)
aC,a9=Ag(1,0,1),Ag(1,0,2); mC,mK,m9=R(1,0,1),R(1,1,2),R(1,0,2)
fin={"1 ":([],[],[]),"2 ":([lC],[aC],[mC]),"3 ":([lC,lC],[aC,aC],[mC,mC]),"4 ":([lC,lK],[aC],[mC,mK]),"5 ":([lC,lK,lC],[aC,aC],[mC,mK,mC]),"9 ":([lC,l9],[aC,a9],[mC,m9]),"9'":([lC]*4,[aC]*4,[mC]*4)}
print("share of yes along 0 | quantum = world of logs? | locks, ages, lossy marks")
for n,a in rows:
    q=p(a); g=plog(a); e=fin.get(n[:2]); print(n.ljust(52),str(q).ljust(7),"same" if g==q else "DIFFERENT "+str(g), " | "+", ".join(str(f(x)) for f,x in zip((LK,AGE,M6),e)) if e else "")
print("\nchance of the old answer by start (yes, no); the table above gives the mean")
def by(law,mk,acts,n=3):
    r=[]
    for no in(0,3):
        t=F(0)
        for xs in product(*[st(0 if k==0 else 1).items() for k in range(n)]):
            w=F(1); m=[]
            for a,b in xs: w*=b; m.append(a)
            m[0]=(m[0]+no)%6; z=mk(m)
            for a in acts: z=a(z)
            if yes(law(z),0)==(no==0): t+=w
        r.append(str(t))
    return "("+", ".join(r)+")"
mkL=lambda m:tuple((x,)+(0,)*7 for x in m); mkA=lambda m:[(x,0) for x in m]
for nm,l,a,m in(("kept",[lC],[aC],[mC]),("run back",[lC,lC],[aC,aC],[mC,mC]),("copied, run back",[lC,lK,lC],[aC,aC],[mC,mK,mC]),("copy handed back, run back",[lC,lK,lK,lC],[aC,aC],[mC,mK,mK,mC]),("another blank device",[lC,l9],[aC,a9],[mC,m9])):
    print("  ",nm.ljust(27),"locks",by(lambda z:z[0][0],mkL,l)," ages",by(lambda z:z[0][0],mkA,a)," lossy marks",by(lambda z:z[0],list,m))
print("\nsorting by the copy M (run back first), groups with their share, then added up again")
u=run([C,K,C])
for nm,lk in(("M looked at",look),("M asked at right angles",lookX)):
    g=[(norm(lk(u,2,v)),norm(ask(lk(u,2,v)))) for v in(0,1)]
    print(" ",nm.ljust(24)," ; ".join(f"share {a}, yes {b/a}" for a,b in g)," | sum",g[0][1]+g[1][1])
print("\nfour averages of A and the kept copy M, after C has been run back (way = 60, int = 0)")
def av(u,A,Mq):
    t=F(0)
    for x in(0,1):
        for y in(0,1):
            w=norm((look(Mq(u,2,y),0,x)) if A=='way' else ask(Mq(u,2,y),x==0)); t+=(-1)**(x+y)*w
    return t
for nm,acts in(("copy M, C run back",[C,K,C]),("device B itself, no copy, not run back",[C])):
    u=run(acts); j=2 if len(acts)==3 else 1
    sh=lambda q:(lambda u,_,y:q(u,j,y))
    e=[av(u,'way',sh(look)),av(u,'int',sh(look)),av(u,'int',sh(lookX)),av(u,'way',sh(lookX))]
    print(" ",nm.ljust(40),"way.look",e[0]," int.look",e[1]," int.right",e[2]," way.right",e[3]," S =",e[0]+e[1]+e[2]-e[3])
print("  with overlap c=3/5 of a further partial record:",end=" ")
u=run([C,part(1,3,c,s)]); e=[av(u,'way',lambda u,_,y:look(u,1,y)),av(u,'int',lambda u,_,y:look(u,1,y)),av(u,'int',lambda u,_,y:lookX(u,1,y)),av(u,'way',lambda u,_,y:lookX(u,1,y))]; print(*e,"S =",e[0]+e[1]+e[2]-e[3])
# one observer O carries his log from M to A: joint weights from ONE log
def by(act,*who): act.who=who; return act
import random; random.seed(1)
def randact():
    k=random.random(); i=random.randrange(Q); j=random.choice([x for x in range(1,Q) if x!=i])   # A is never the one that is flipped: u's weights belong to A's way
    if k<.35: return contact(i,j)
    if k<.6: return part(i,j,c,s)
    if k<.75: return phase(i,F(3,5),F(4,5))
    v=random.randrange(2); return by((lambda i,v:(lambda u:look(u,i,v)))(i,v),i,Q) if k<.87 else by((lambda i,v:(lambda u:lookX(u,i,v)))(i,v),i,Q) if i else by((lambda v:(lambda u:ask(u,v==0)))(v),0,Q)
bad=0; cut=0; Q_=Q
for _ in range(150):
    acts=[randact() for _ in range(9)]
    L=[{} for _ in range(Q+1)]
    for t,a in enumerate(acts):
        J={}
        for k in a.who: J.update(L[k])
        J[t]=a
        for k in a.who: L[k]=dict(J)
    o=L[Q]; cut+=len(acts)-len(o)
    bad+= norm(run(acts))!=norm(run([o[t] for t in sorted(o)]))
print("\n150 drawn circuits of 9 acts, readings all noted by one observer: joint weight from his log alone wrong in",bad,"; acts missing in his log, in all:",cut)
