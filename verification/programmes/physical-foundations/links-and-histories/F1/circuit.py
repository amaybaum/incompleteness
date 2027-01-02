"""Exact rebuild of the uncopied test and of recombination from the contact. Numbers a+b*sqrt3 with fractions. Own matrices, own order of carriers: A, B, second body D."""
from fractions import Fraction as F
class K:
    __slots__=("a","b")
    def __init__(s,a=0,b=0): s.a=F(a); s.b=F(b)
    def __add__(s,o): return K(s.a+o.a,s.b+o.b)
    def __sub__(s,o): return K(s.a-o.a,s.b-o.b)
    def __mul__(s,o): return K(s.a*o.a+3*s.b*o.b,s.a*o.b+s.b*o.a)
    def __eq__(s,o): return s.a==o.a and s.b==o.b
    def __repr__(s): return str(s.a) if s.b==0 else f"{s.a}+({s.b})r3"
O,I=K(0),K(1)
def mul(A,B): 
    r=[[O]*len(B[0]) for _ in A]
    for i,Ai in enumerate(A):
        for k,x in enumerate(Ai):
            if x.a or x.b:
                for j,y in enumerate(B[k]):
                    if y.a or y.b: r[i][j]=r[i][j]+x*y
    return r
def add(A,B,s=1): return [[x+y if s>0 else x-y for x,y in zip(p,q)] for p,q in zip(A,B)]
def sc(c,A): c=c if isinstance(c,K) else K(c); return [[c*x for x in p] for p in A]
def kron(*M):
    R=[[I]]
    for B in M: R=[[x*y for x in p for y in q] for p in R for q in B]
    return R
def tr(A): 
    t=O
    for i in range(len(A)): t=t+A[i][i]
    return t
e2=[[I,O],[O,I]]; X=[[O,I],[I,O]]; Z=[[I,O],[O,K(-1)]]
# 'yes' along angle t: wave (cos t/2, sin t/2); t=0,60,120
W={0:(I,O),60:(K(0,F(1,2)),K(F(1,2))),120:(K(F(1,2)),K(0,F(1,2))),180:(O,I),240:(K(F(-1,2)),K(0,F(1,2))),300:(K(0,F(-1,2)),K(F(1,2)))}
P={t:[[x*y for y in w] for x in w] for t,w in W.items()}
Q={t:add(sc(2,P[t]),e2,-1) for t in P}      # answer +1 / -1
N=lambda M:add(e2,M,-1)
C=add(kron(P[60],e2),kron(N(P[60]),X))      # body A, device B, along 60
def pair(v):
    r=kron(P[0],P[0]); r=mul(mul(C,r),C)     # C is its own transpose and its own inverse
    ZZ=kron(e2,Z)
    return add(sc(F(1+v)/2,r),sc(F(1-v)/2,mul(mul(ZZ,r),ZZ)))
D=add(kron(e2,e2,P[60]),kron(e2,X,N(P[60])))  # second body D (third place) meets the used device
def H(r,a,start=0,ask=0): 
    w=mul(mul(D,kron(r,P[start])),D); return tr(mul(w,kron(Q[a],e2,Q[ask])))
def EZ(r,a): return tr(mul(r,kron(Q[a],Z)))
def mean(r,a): return tr(mul(r,kron(Q[a],e2)))
def undo(r,a=0): return tr(mul(mul(mul(C,r),C),kron(Q[a],e2)))
if __name__=="__main__":
    assert mul(C,C)==kron(e2,e2); print("contact is its own inverse")
    print("v | E(0,Z) E(120,Z) E(0,H) E(120,H) | S | 1+9v/8 | p | (5+3v)/8 | 3p-7/8")
    for v in (F(-1),F(0),F(1,2),F(8,9),F(1)):
        r=pair(v); e=[EZ(r,0),EZ(r,120),H(r,0),H(r,120)]; S=e[0]+e[1]+e[2]-e[3]; p=sc(F(1,2),[[I+undo(r)]])[0][0]
        print(v,"|",*e,"|",S,"|",1+F(9)*v/8,"|",p,"|",(5+3*v)/8,"|",3*p.a-F(7,8))
        assert S==K(1+F(9)*v/8) and p==K((5+3*v)/8) and mean(r,0)==mean(r,120)==K(F(1,4))
    # dephasing = a marker M that leans by overlap c: sum over M of its two Kraus parts
    # marker states m0=(1,0), m1=(c,s), c=3/5, s=4/5
    c,s=F(3,5),F(4,5); r=pair(F(1))
    K0=kron(e2,[[I,O],[O,K(c)]]); K1=kron(e2,[[O,O],[O,K(s)]])
    assert add(mul(mul(K0,r),K0),mul(mul(K1,r),K1))==pair(c); print("partial copy onto a marker with overlap 3/5 = dephasing with v = 3/5")
    # identities between readings, valid for EVERY state of the pair
    Hd=add(sc(F(1,4),e2),sc(F(3,4),X))
    full=mul(mul(D,kron(Q[0],e2,Q[0])),D)
    # averaged over D prepared yes along 0: block of D = first index
    red=[[full[2*i][2*j] for j in range(4)] for i in range(4)]
    assert red==kron(Q[0],Hd); print("second body turns the device side into H = 1/4 + 3/4 X, for every state")
    lhs=mul(mul(C,kron(Q[0],e2)),C)
    rhs=add(add(sc(F(1,3),kron(Q[0],e2)),sc(F(2,3),kron(Q[120],e2))),sc(F(2,3),kron(add(Q[0],Q[120],-1),Hd)))
    assert lhs==rhs; print("identity: 2p-1 = a0/3 + 2a120/3 + (2/3)(E(0,H)-E(120,H)) for every state of the pair, so for every kind of loss")
    # n second bodies, one after the other, answer 'all yes'
    for n in (1,2,3,4):
        q=F(1,4)**n; print("n =",n,": H_n =",q,"+",1-q,"X ; S_n = 1 +",F(3,2)*(1-q),"v ; above 2 for v >",F(2,3)/(1-q)," | body along 60 and 120 instead of 0 and 120: v >",(2-q)/(3*(1-q)))
    for v in (F(0),F(7,9),F(1)):
        r=pair(v); z=lambda a:EZ(r,a); h=lambda a:H(r,a)
        a=z(60)+z(120)+h(60)-h(120); b=z(0)+z(60)+h(0)-h(60); assert a==K((25+9*v)/16) and b==K((23+9*v)/16)
        print("v =",v,"| body along 60,120: S = (25+9v)/16 =",a,"| along 0,60: S = (23+9v)/16 =",b,"| order 60,0:",z(60)+z(0)+h(60)-h(0))
