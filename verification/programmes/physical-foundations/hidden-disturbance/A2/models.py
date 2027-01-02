# A2: small exact worlds and controls.  Integers and fractions only.
from itertools import product, permutations
from fractions import Fraction as F
L='XYZ'; PM=(1,-1)
def head(t): print('\n== '+t)
# ---------- 1 halfway knot
head('1. labels +-1 on contents 0..n-1 or on a ring, product depends only on the difference')
def relonly(vals,diff):
    out=[]
    for lab in product(PM,repeat=len(vals)):
        g={};ok=True
        for i,a in enumerate(vals):
            for j,b in enumerate(vals):
                d=diff(a,b); v=lab[i]*lab[j]
                if g.setdefault(d,v)!=v: ok=False;break
            if not ok:break
        if ok: out.append(lab)
    return out
for n in (5,7,9):print(f'line of {n} steps:',len(relonly(range(n),lambda a,b:a-b)),'labels (2 constant, 2 alternating)')
for n in (4,5,7,8):print(f'ring of {n}:',len(relonly(range(n),lambda a,b:(a-b)%n)),'labels')
print('contents a, halfway, b with relation(a,h)=relation(h,b): ends always equal:',all(l[0]==l[2] for l in relonly(range(3),lambda a,b:a-b)))
# half-integer steps: q=k/2, k odd, here k mod 8
K=(1,3,5,7); chi=lambda k:(-1)**(((k%8)-1)//2)
print('half-integer steps: opposite reverses the label:',all(chi(-k)==-chi(k) for k in K),
 '| integer steps: opposite keeps it:',all((-1)**(k%4)==(-1)**(-k%4) for k in range(4)))
S=list(product(K,K)); x=lambda s:chi(s[0]); y=lambda s:chi(s[1]); z=lambda s:x(s)*y(s)
R=lambda s:(s[1],-s[0]%8)
print('phase-plane quarter turn on half-integer bodies: X->Y->-X:',all(x(R(s))==y(s) and y(R(s))==-x(s) for s in S),
 '| Z kept:',all(z(R(s))==z(s) for s in S),'| Z reversed:',all(z(R(s))==-z(s) for s in S))
ok=True
for a in S:
    for b in S:
        for kick in (0,2,4,6):   # reading q1-q2 shifts p1 by +kick, p2 by -kick (units 1/2)
            a2=(a[0],(a[1]+kick)%8); b2=(b[0],(b[1]-kick)%8)
            ok&= y(a2)*y(b2)==y(a)*y(b) and x(a2)*x(b2)==x(a)*x(b)
print('reading q1-q2 with any reciprocal kick changes neither XX nor YY, in every run:',ok)
print('a single reading of q1 changes Y1 for some kick:',any(chi(a+2)!=chi(a) for a in K))
# ---------- 2 carried answers
head('2. carried answers, constant product, quarter turn')
for d in (2,3,4,5,6):
    # any contents: triples (x,y,z) in Z_d with x+y+z=0, turned triple (y,-x,z) must sum to 0 too
    good=[t for t in product(range(d),repeat=3) if sum(t)%d==0 and (t[1]-t[0]+t[2])%d==0]
    print(f'answers in Z_{d}: contents surviving a turn that keeps Z:',len(good),'of',d*d,'| X-values left:',sorted({t[0] for t in good}))
d=3; r=lambda q,p:(-(q+p))%d
print('three-valued reciprocal body, turn q->p->-q: third quantity kept:',all(r(p,-q%d)==r(q,p) for q in range(d) for p in range(d)),
 '| reversed:',all(r(p,-q%d)==-r(q,p)%d for q in range(d) for p in range(d)))
B=list(product(PM,repeat=2)); tri=lambda b:(b[0],b[0]*b[1],b[1])   # reciprocal bit, Y=XZ
prop=imp=0
for perm in permutations(range(4)):
    f=lambda i:tri(B[perm[i]])
    if all(f(i)[:2]==(tri(B[i])[1],-tri(B[i])[0]) for i in range(4)):
        prop+=all(f(i)[2]==tri(B[i])[2] for i in range(4)); imp+=all(f(i)[2]==-tri(B[i])[2] for i in range(4))
print('reciprocal bits, all 24 rearrangements of contents: quarter turns keeping Z:',prop,'| reversing Z:',imp)
signed=[(pi,e) for pi in permutations(range(3)) for e in product(PM,repeat=3)]
par=lambda pi:(-1)**sum(pi[i]>pi[j] for i in range(3) for j in range(i+1,3))
rot=[(pi,e) for pi,e in signed if par(pi)*e[0]*e[1]*e[2]==1]
okk=[(pi,e) for pi,e in rot if e[0]*e[1]*e[2]==1]
print('24 turns of a cube; compatible with carried answers of constant product:',len(okk),'(itself, 3 half turns about X Y Z, 8 third turns); quarter turns among them:',sum(pi[i]==i and pi!=(0,1,2) for pi,e in okk for i in range(3)))
C=list(product(PM,repeat=3)); f=lambda c:c[0]*c[1]*c[2]
worst=min(F(sum(1 for a in sa for b in sb if f(a)*f(b)!=-1),len(sa)*len(sb)) for k in range(1,9) for sa in __import__('itertools').combinations(C,k) for sb in [sa])
print('odd sign, two like independent bodies, evenly spread over any set of carried answers: smallest share of runs with a wrong product:',worst)
# a world that reaches 1/2 and has all right averages: contents = (letter of preparation, x,y,z)
def prep(A,s):return [(A,c) for c in C if c[A]==s]
def contact(m,n):  # shows products; if their product isn't -1, reverses one letter that neither preparation made certain
    (A,c),(B_,e)=m,n; v=[c[i]*e[i] for i in range(3)]; wrong=v[0]*v[1]*v[2]!=-1
    if wrong:
        k=[i for i in range(3) if i not in(A,B_)][0]; v[k]*=-1
    return v,wrong
allok=True;w=set()
for A,B_ in product(range(3),repeat=2):
    for s,t in product(PM,repeat=2):
        P=[contact(m,n) for m in prep(A,s) for n in prep(B_,t)]
        allok&=all(v[0]*v[1]*v[2]==-1 for v,_ in P)
        for i in range(3): allok&= F(sum(v[i] for v,_ in P),len(P))==(s if A==i else 0)*(t if B_==i else 0)
        w.add(F(sum(k for _,k in P),len(P)))
print('world with a mark of the preparation: odd sign and sum rule for all 36 pairs of preparations:',allok,'| share of wrong products:',w)
# ---------- 3 partners
head('3. partners: bodies 1,3 compared, 2 linked with 1, 4 linked with 3')
tests=[(0,0,1),(1,1,1),(2,2,1),(1,0,1),(0,1,-1),(2,2,1)]  # far letters and sign; first three straight, last three turned
def best(s):
    m=9
    for p in C:
        for q in C:
            for st in C:
                if f(st)!=s: continue
                e1=sum(st[i]!=p[i]*q[i] for i in range(3))
                for tu in C:
                    if f(tu)!=s: continue
                    e2=sum(tu[i]!=tests[3+i][2]*p[tests[3+i][0]]*q[tests[3+i][1]] for i in range(3)); m=min(m,e1+e2)
    return m
print('fewest failures among the six tests over all settled lists: even',best(1),'odd',best(-1))
# quantum control: Pauli words on 4 bodies, exact (phase i^k, x-bits, z-bits)
def mul(a,b): return ((a[0]+b[0]+2*sum(i&j for i,j in zip(a[2],b[1])))%4,tuple(i^j for i,j in zip(a[1],b[1])),tuple(i^j for i,j in zip(a[2],b[2])))
def word(w,k=0):
    o=(k,(0,)*4,(0,)*4)
    for i,c in w.items():
        e=tuple(int(j==i) for j in range(4)); o0=(0,)*4
        o=mul(o,{'X':(0,e,o0),'Z':(0,o0,e),'Y':(1,e,e)}[c])
    return o
gens=[word({0:'X',1:'X'}),word({0:'Z',1:'Z'}),word({2:'X',3:'X'}),word({2:'Z',3:'Z'})]
G={word({})}
for g in gens: G|={mul(h,g) for h in G}
ok=True
tau={'X':1,'Y':-1,'Z':1}
for (a,b) in (('X','X'),('Y','Y'),('Z','Z'),('Y','X'),('X','Y'),('Z','Z')):
    sg=tau[a]*tau[b]; ok&=word({0:a,2:b,1:a,3:b},0 if sg==1 else 2) in G
def const(ws):
    o=word({})
    for w,k in ws:o=mul(o,word(w,k))
    return {0:1,2:-1}[o[0]] if not any(o[1]+o[2]) else None
print('quantum theory passes all six tests:',ok,'| straight product:',const([({0:c,2:c},0) for c in L]),
 '| turned product (YX, -XY, ZZ):',const([({0:'Y',2:'X'},0),({0:'X',2:'Y'},2),({0:'Z',2:'Z'},0)]))
# ---------- 4 one premise dropped at a time (own contents throughout)
head('4. own-contents worlds, one premise dropped at a time')
prods={tri(a)[0]*tri(b)[0]*tri(a)[1]*tri(b)[1]*tri(a)[2]*tri(b)[2] for a in B for b in B}
# same with the comparisons read one after the other, with the reciprocal kicks: reading X (Z) exchanges the other quantity on both bodies or on neither
seq=True
for a in B:
    for b in B:
        for k1 in PM:
            for k2 in PM:
                u,v=list(a),list(b); r1=u[0]*v[0]; u[1]*=k1; v[1]*=k1; r3=u[1]*v[1]; u[0]*=k2; v[0]*=k2; r2=u[0]*v[0]*u[1]*v[1]
                seq&= (r1,r2,r3)==(tri(a)[0]*tri(b)[0],tri(a)[1]*tri(b)[1],tri(a)[2]*tri(b)[2])
print('a) no turn that keeps Z (see part 2): reciprocal bits, partners with equal contents. constant product:',prods,'; XX, ZZ, YY read in turn with kicks show the partners\' products in every run:',seq)
turn=lambda c:(c[1],-c[0],c[2])
print('b) no constant product: eight corners. turn is a rearrangement:',len({turn(c) for c in C})==8,'; comparisons show products; products seen:',sorted({f(a)*f(b) for a in C for b in C}))
ax=[tuple(s*(i==j) for j in range(3)) for i in range(3) for s in PM]
pat=[p for p in C if f(p)==-1]
tab=lambda n,m:[F(1+sum(p[i]*n[i]*m[i] for i in range(3)),4) for p in pat]
ok=all(min(tab(n,m))>=0 and sum(tab(n,m))==1 and all(sum(t*p[i] for t,p in zip(tab(n,m),pat))==n[i]*m[i] for i in range(3)) for n in ax for m in ax)
pyth=[(F(a),F(b),F(c)) for a,b,c in [(1,0,0),(F(3,5),F(4,5),0),(F(1,3),F(2,3),F(2,3)),(F(2,7),F(3,7),F(6,7)),(F(-6,7),F(2,7),F(3,7)),(F(-2,3),F(2,3),F(-1,3))]]
ok2=all(min(tab(n,m))>=0 for n in pyth for m in pyth)
lk=max(sum(abs(n[i]*m[i]) for i in range(3)) for n in ax+pyth for m in ax+pyth)
print('c) no linked partners: arrows, answers made by the device. odd sign and sum rule at every content:',ok,'; also for tilted arrows:',ok2,'; |XX|+|YY|+|ZZ| at most',lk,'(linked partners need 3)')
# d) no sum rule beside partners: contents (mark or none, corners); unmarked bodies get a fair odd pattern
def full(m,n):
    if m[0] is None or n[0] is None: return [(F(1,4),p) for p in pat]
    return [(F(1),tuple(contact(m,n)[0]))]
un=[(None,c) for c in C]; good=True
for P in [prep(A,s) for A in range(3) for s in PM]+[un]:
    for Q in [prep(A,s) for A in range(3) for s in PM]+[un]:
        for i in range(3):
            l=F(sum(sum(w*p[i] for w,p in full(m,n)) for m in P for n in Q),len(P)*len(Q)); rr=F(sum(m[1][i] for m in P),len(P))*F(sum(n[1][i] for n in Q),len(Q)); good&= l==rr
def turnm(m): return (m[0] if m[0] in(None,2) else 1-m[0], turn(m[1]))
keeps=all(sorted(map(str,map(turnm,prep(A,s))))==sorted(map(str,prep(*{0:(1,-s),1:(0,s),2:(2,s)}[A]))) for A in range(3) for s in PM)
bes=sum(sum(w*p[0] for w,p in full(m,n))*m[1][0]*n[1][0] for m in un for n in un)/64
print('d) sum rule only for independent bodies: holds for all',7*7,'pairs of preparations:',good,'; odd; turn keeps the class of preparations:',keeps,'; XX times both partners:',bes,'instead of 1')
