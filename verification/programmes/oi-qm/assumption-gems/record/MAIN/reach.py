# the world that reaches 2 + 1/sqrt2, followed literally: digits, answers, change. Exact numbers a + b*sqrt2.
from fractions import Fraction as F
from itertools import product
class Q:
    def __init__(s,a,b=0): s.a,s.b=F(a),F(b)
    def __add__(s,o): o=o if isinstance(o,Q) else Q(o); return Q(s.a+o.a,s.b+o.b)
    __radd__=__add__
    def __mul__(s,o): o=o if isinstance(o,Q) else Q(o); return Q(s.a*o.a+2*s.b*o.b,s.a*o.b+s.b*o.a)
    __rmul__=__mul__
    def __eq__(s,o): o=o if isinstance(o,Q) else Q(o); return s.a==o.a and s.b==o.b
    def __repr__(s): return f"{s.a}+{s.b}*sqrt2 = {float(s.a)+float(s.b)*2**.5:.6f}"
r=Q(F(1,2),F(-1,4)); w=Q(F(1,2),F(1,4)); z=Q(0); one=Q(1); h=Q(F(1,2))
# (x wrong, p wrong) -> chance, for A's question 0 and 1; change by (digits of half 1 unequal, of half 2 unequal)
L=[(h,[{(0,0):w,(1,0):r},{(0,1):w,(1,1):r}],{(0,0):1,(0,1):1,(1,0):1,(1,1):1}),
   (Q(F(1,4)),[{(0,0):h,(1,1):h},{(0,1):one}],{(0,0):-1,(0,1):-1,(1,0):-1,(1,1):1}),
   (Q(F(1,4)),[{(0,0):one},{(0,1):h,(1,0):h}],{(0,0):1,(0,1):-1,(1,0):-1,(1,1):-1})]
S=z; sg=lambda b:-1 if b else 1
for m,q,_ in L:
    for s in (0,1):
        for (X,P),c in q[s].items(): S=S+m*c*(sg(X)+(-1)**s*sg(P))
print("S =",S)
notes={}
for s,t in product((0,1),repeat=2):
    far=z;true=z;tab={}
    for m,q,K in L:
        for (X,P),c in q[s].items():
            for (Y,R),d in q[t].items():
                for a,b in product((0,1),repeat=2):
                    x,p,y,k=a^X,a^P,b^Y,b^R; n1=sg(x^y); n2=sg(p^k)*K[(x^p,y^k)]; W=m*c*d*F(1,4)
                    far=far+W*(n2*sg(a^b)); true=true+W*(sg(p^k)*sg(a^b)); tab[n1,n2]=tab.get((n1,n2),z)+W
    print("A asks",s,t,"| note 2 with A's answers",far,"| true digits would give",true,"| same:",far==true,"| table of B's two notes",{k:str(v).split('=')[1] for k,v in sorted(tab.items())}); notes[s,t]=tab
print("silent:",all(notes[0,0][k]==notes[c][k] for c in notes for k in notes[0,0]))
