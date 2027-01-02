"""The control with S = 4, rebuilt without the Lean file (own small complex arithmetic, whole numbers), and the division numbers of both experiments."""
from fractions import Fraction as F
from itertools import product
h=[[1,1],[1,-1]]
HH=[[h[i>>1][j>>1]*h[i&1][j&1] for j in range(4)] for i in range(4)]
V=[[ (1j if i in(1,2) else 1)*HH[i][j] for j in range(4)] for i in range(4)]                     # x2
U=lambda x,y:[HH[i^(x&y)] for i in range(4)]                                                     # x2
mul=lambda A,B:[[sum(A[i][k]*B[k][j] for k in range(4)) for j in range(4)] for i in range(4)]
sq=lambda z:int(round(z.real*z.real+z.imag*z.imag)) if isinstance(z,complex) else z*z
def table(M,n): return [[F(sq(z),n) for z in r] for r in M]
assert all(x==F(1,4) for M in [V]+[U(x,y) for x in(0,1) for y in(0,1)] for r in table(M,4) for x in r); print("all single chances 1/4")
par=lambda i:(i>>1)^(i&1)
def S(tab): E=lambda t:sum((1-2*par(i))*t[i] for i in range(4)); return E(tab[0,0])+E(tab[0,1])+E(tab[1,0])-E(tab[1,1])
W={(x,y):table(mul(U(x,y),V),16) for x in(0,1) for y in(0,1)}
for s in range(4):
    col={k:[t[i][s] for i in range(4)] for k,t in W.items()}
    own=all(c[0]+c[1]==c[2]+c[3]==c[0]+c[2]==c[1]+c[3]==F(1,2) for c in col.values())
    print("start",format(s,'02b'),"| chance of agreeing answers at xy=0, xy=1:",col[0,0][0]+col[0,0][3],col[1,1][0]+col[1,1][3],"| S =",S(col),"| own side 1/2 for all settings:",own)
print("fixed H x H: S =",S({k:[W[0,0][i][0] for i in range(4)] for k in W}))
div={k:[sum(F(1,4)*F(1,4) for _ in range(4)) for i in range(4)] for k in W}; print("chances multiplied (division in between): S =",S(div))
for v in (F(1),F(1,2),F(1,4),F(0)):
    t={k:[v*W[k][i][0]+(1-v)/4 for i in range(4)] for k in W}; r=v+(1-v)/4
    print("v =",v,": S =",S(t),"; first step run backwards, share back at the start r =",r,"; S = (16r-4)/3:",(16*r-4)/3)
for x in (0,1): print("second step used twice, y = 1, x =",x,": side B flips with chance",[sum(F(sq(z[0]),16) for i,z in enumerate([[q] for q in [mul(U(x,1),U(x,1))[j][0] for j in range(4)]]) if i&1)][0])
print("sides with different settings in the two uses, y=1, x then x':",{(x,xx):[F(sq(mul(U(xx,1),U(x,1))[i][0]),16) for i in range(4)] for x in(0,1) for xx in(0,1)})
print("uncopied test: share back after a division at the pointer: 3/4*3/4 + 1/4*1/4 =",F(3,4)**2+F(1,4)**2,"; p - 5/8 = 3v/8 ; S - 1 = 3(p - 5/8)")
