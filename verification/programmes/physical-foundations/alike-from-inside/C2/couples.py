"""C2, exact: three theories whose tables of single answers are quantum (or real quantum) and which hold more.
Quaternions are 4-tuples of fractions; a complex number uses the first two places."""
from fractions import Fraction as F
from itertools import product
def qm(a,b):
    a0,a1,a2,a3=a; b0,b1,b2,b3=b
    return (a0*b0-a1*b1-a2*b2-a3*b3, a0*b1+a1*b0+a2*b3-a3*b2, a0*b2-a1*b3+a2*b0+a3*b1, a0*b3+a1*b2-a2*b1+a3*b0)
def qa(a,b): return tuple(x+y for x,y in zip(a,b))
O=(F(0),)*4; I1=(F(1),F(0),F(0),F(0)); i=(F(0),F(1),F(0),F(0)); j=(F(0),F(0),F(1),F(0)); k=(F(0),F(0),F(0),F(1))
def neg(a): return tuple(-x for x in a)
def cj(a): return (a[0],-a[1],-a[2],-a[3])
def mm(A,B): 
    n=len(A); R=[[O]*n for _ in range(n)]
    for r in range(n):
        for c in range(n):
            t=O
            for m in range(n): t=qa(t,qm(A[r][m],B[m][c]))
            R[r][c]=t
    return R
def dag(A): n=len(A); return [[cj(A[c][r]) for c in range(n)] for r in range(n)]
def tr(A): return sum(A[r][r][0] for r in range(len(A)))
def kron(A,B): n=len(B); return [[qm(A[r//n][c//n],B[r%n][c%n]) for c in range(len(A)*n)] for r in range(len(A)*n)]
def sc(A,f): return [[tuple(f*x for x in e) for e in r] for r in A]
def add(A,B): return [[qa(x,y) for x,y in zip(r,s)] for r,s in zip(A,B)]
Id=[[I1,O],[O,I1]]; X=[[O,I1],[I1,O]]; Y=[[O,neg(i)],[i,O]]; Z=[[I1,O],[O,neg(I1)]]; P={'1':Id,'X':X,'Y':Y,'Z':Z}
W={a+b:kron(P[a],P[b]) for a in P for b in P}
def proj(v,norm): return [[tuple(x/norm for x in qm(a,cj(b))) for b in v] for a in v]
print("A. COUPLES WITH A HIDDEN PARTNER (quaternion entries). J asks a couple for one of four alternatives:")
J={'00+j11':proj([I1,O,O,j],2),'00-j11':proj([I1,O,O,neg(j)],2),'01+j10':proj([O,I1,j,O],2),'01-j10':proj([O,I1,neg(j),O],2)}
S=[[O]*4 for _ in range(4)]
for p in J.values(): S=add(S,p)
print("   each is a projector of weight 1:",all(mm(p,p)==p and dag(p)==p and tr(p)==1 for p in J.values()),"; they exclude one another and add up to everything:",all(mm(p,q)==[[O]*4]*4 for a,p in J.items() for b,q in J.items() if a!=b) and S==W['11'])
tab={n:{w:tr(mm(p,W[w])) for w in W} for n,p in J.items()}
print("   the four preparations are told apart with certainty by J; different tables of single answers among them:",len({tuple(t.values()) for t in tab.values()}))
print("   table of 00±j11:",{w:str(v) for w,v in tab['00+j11'].items() if v},"- equal:",tab['00+j11']==tab['00-j11'])
low=[]
for r in range(4):
    for c in range(r,4):
        for u in (j,k):
            if r<c: M=[[O]*4 for _ in range(4)]; M[r][c]=u; M[c][r]=cj(u); low.append(M)
print("   hidden directions of a couple:",len(low),"; none shows in any of the 16 averages:",all(tr(mm(M,W[w]))==0 for M in low for w in W))
S1=[[I1,O],[O,i]]; Had=[[I1,I1],[I1,neg(I1)]]
gens=[kron(g,Id) for g in (X,Z,S1,Had)]+[kron(Id,g) for g in (X,Z,S1,Had)]+[add(W['11'],sc(W[w],F(s))) for w in ('XX','YY','ZZ','Z1','1Z','X1','1X') for s in (1,-1)]
ok=all(all(e[0]==0 and e[1]==0 for r in mm(mm(g,M),dag(g)) for e in r) for g in gens for M in low)
print("   all ordinary acts (turns, single readings, comparisons) keep hidden directions hidden:",ok)
bell=sc(add(add(W['11'],W['XX']),add(sc(W['YY'],F(-1)),W['ZZ'])),F(1,4))
print("   J on ordinary couples: linked pair",[str(tr(mm(bell,p))) for p in J.values()],"; independent fair bodies",[str(tr(mm(sc(W['11'],F(1,4)),p))) for p in J.values()],"- no negative chance")
print("   Any test of the couple: an alternative that is certain for one of its states has weight at least 1, all weights add up to 4: at most four alternatives.")
print("B. REAL QUANTUM THEORY: single questions X, Z only")
a=sc(add(W['11'],W['YY']),F(1,4)); b=sc(add(W['11'],sc(W['YY'],F(-1))),F(1,4)); T=['11','1X','1Z','X1','Z1','XX','XZ','ZX','ZZ']
print("   YY = + and YY = -: tables of X, Z answers equal:",all(tr(mm(a,W[w]))==tr(mm(b,W[w])) for w in T),"; YY tells them apart:",tr(mm(a,W['YY'])),tr(mm(b,W['YY'])),"; XX·YY·ZZ = -1:",mm(mm(W['XX'],W['YY']),W['ZZ'])==sc(W['11'],F(-1)))
print("   YY is not the product of single answers: Y isn't a question here (its matrix isn't real).")
print("C. ALL LINKS THAT SINGLE QUESTIONS ALLOW (even link XX = YY = ZZ = +1 on bodies with a full ball)")
print("   smallest chance of two single answers: (1 - 1)/4 =",F(0),"; one odd full comparison of the pair, pattern (-,-,-): (1-1-1-1)/4 =",F(1-3,4),"- such links and odd comparisons exclude each other")
