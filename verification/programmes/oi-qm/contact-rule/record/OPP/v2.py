# card 2: exact checks. B, C; bounds; alike-but-dependent links
import itertools as I
from fractions import Fraction as F
import sympy as sp
# --- law B: 3 free digits, all 2^9 states of 3 cells, digits as bits
S=list(I.product((0,1),repeat=9)); ix=lambda i,q:3*i+q
def cp(s,i,j): s=list(s); s[ix(j,0)]^=s[ix(i,0)]; s[ix(i,1)]^=s[ix(j,1)]; return tuple(s)
def tn(s,i,f): s=list(s); s[ix(i,0)],s[ix(i,1)]=s[ix(i,1)],s[ix(i,0)]; s[ix(i,2)]^=f; return tuple(s)
ok=all(len({cp(s,i,j) for s in S})==512 for i in range(3) for j in range(3) if i!=j) and all(len({tn(s,i,f) for s in S})==512 for i in range(3) for f in(0,1))
z1=all(cp(s,0,1)[ix(1,0)]==s[0]^s[3] and cp(s,0,1)[0]==s[0] and cp(s,0,1)[1]==s[1]^s[4] and cp(s,0,1)[4]==s[4] for s in S)
print("B: one-to-one",ok,"| copy + Z1 with any bystander",z1,"| p1x2 after copy = p1p2x1x2:",all(cp(s,0,1)[1]^cp(s,0,1)[3]==s[0]^s[1]^s[3]^s[4] for s in S))
# --- law C: x=Z, p=X on qubits, y = own digit
Z=sp.Matrix([[1,0],[0,-1]]);X=sp.Matrix([[0,1],[1,0]]);E=sp.eye(2);k=lambda *a:sp.Matrix(sp.kronecker_product(*a))
U=sp.Matrix([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]]); new=lambda Q:U.T*Q*U   # average of Q after = average of new(Q) before
print("C: x1,x2,p2,p1 after:",new(k(Z,E))==k(Z,E),new(k(E,Z))==k(Z,Z),new(k(E,X))==k(E,X),new(k(X,E))==k(X,X),"| p1x2 after is -(ZX)(ZX), no separate question:",new(k(X,Z))==(k(X,E)*k(Z,E)*k(E,X)*k(E,Z)))
h=(X+Z)/sp.sqrt(2); print("C: turn exchanges",sp.simplify(h*X*h-Z)==sp.zeros(2),"| h has averages x=p=0.707 on its + state:",sp.simplify(((E+h)/2*Z).trace()),sp.simplify(((E+h)/2*X).trace()))
bell=sp.Matrix([1,0,0,1])/sp.sqrt(2); c,s=sp.sqrt(2+sp.sqrt(2))/2,sp.sqrt(2-sp.sqrt(2))/2; R=sp.Matrix([[c,-s],[s,c]]); v=k(E,R)*bell
e=lambda a,b:sp.simplify(sp.radsimp(sp.expand((v.T*k(a,b)*v)[0]))); M=[e(Z,Z),e(Z,X),e(X,Z),e(X,X)]; print("C: link",M,"S =",max(sp.Abs(sp.simplify(sum(q*m for q,m in zip(w,M)))) for w in((1,1,1,-1),(1,1,-1,1),(1,-1,1,1),(-1,1,1,1))))
# L fails in C: same separate tables, other y1y2 of the quantum part
Yy=(X*Z); W=k(Yy,Yy); r1=(sp.eye(4)+W/2)/4; r2=(sp.eye(4)-W/2)/4
sep=lambda r:[(r*k(a,b)).trace() for a in(E,Z,X) for b in(E,Z,X)]; print("C: same tables",sep(r1)==sep(r2),"| p1x2 after copy",(r1*new(k(X,Z))).trace(),(r2*new(k(X,Z))).trace(),"| allowed:",all(q>=0 for r in(r1,r2) for q in r.eigenvals()))
# --- alike but dependent links: half the runs link 1 is strong (S=4), half link 2; the other one is xx=pp=+1 (S=2)
st={(0,0):1,(0,1):1,(1,0):1,(1,1):-1}; we={(0,0):1,(1,1):1,(0,1):0,(1,0):0}; we={k_:F(v_) for k_,v_ in we.items()}
def lk(e): return e[0,0]+e[0,1]+e[1,0]-e[1,1]
# weak link best placed for the same signs: (1,1,0,0) i.e. u=2,v=0 and (0,0,1,-1): u=0,v=2 ; also u=v=1
W3={"u=2,v=0":{(0,0):F(1),(0,1):F(1),(1,0):F(0),(1,1):F(0)},"u=v=1":{(0,0):F(1),(0,1):F(0),(1,0):F(0),(1,1):F(-1)}}
for n,w in W3.items():
    worst=9
    def tab(a,b,t1,t2): # chance table (x2',p1',beta) average over the two sorts of runs
        A=B=0
        for l1,l2 in((st,w),(w,st)): A+=F(1,2)*l1[0,t1]*l2[0,t2]; B+=F(1,2)*l1[1,t1]*l2[1,t2]
        return A,B
    # LP by hand: exists common c=<ab> with all tables >=0, and <beta>=0, <ab beta>=g free: need |A+B|<=1+c, |A-B|<=1-c for each (t1,t2)
    lo=max(abs(sum(tab(0,0,*t)))-1 for t in I.product((0,1),repeat=2)); hi=min(1-abs(tab(0,0,*t)[0]-tab(0,0,*t)[1]) for t in I.product((0,1),repeat=2))
    print("dependent links, weak",n,": S each =",(lk(st)+lk(w))/2,"| common <ab> possible:",lo<=hi,lo,hi)
