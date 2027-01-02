#!/usr/bin/env python3
"""Exact rational checks of the pair tables (quantum control, W)."""
from fractions import Fraction as F
from itertools import product
I,X,Z=[[1,0],[0,1]],[[0,1],[1,0]],[[1,0],[0,-1]]
# Y = i*J with J real; YY = -J⊗J, words with one Y vanish on real states
J=[[0,-1],[1,0]]
def kron(a,b): return [[a[i][j]*b[k][l] for j in range(2) for l in range(2)] for i in range(2) for k in range(2)]
def mul(a,b): return [[sum(a[i][k]*b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def tr(a): return sum(a[i][i] for i in range(len(a)))
def table(rho):
    L=[I,X,J,Z]; t=[[F(0)]*4 for _ in range(4)]
    for i,j in product(range(4),repeat=2):
        v=tr(mul(rho,kron(L[i],L[j])))
        t[i][j]=F(-v) if (i,j)==(2,2) else (F(0) if 2 in (i,j) else F(v))
    return t
XX,YY,ZZ=kron(X,X),[[-v for v in r] for r in kron(J,J)],kron(Z,Z)
print("quantum control: XX.YY = -ZZ:", mul(XX,YY)==[[-v for v in r] for r in ZZ])
W=[[F(1,2),0,0,F(1,4)],[0,F(1,4),0,0],[0,0,F(1,4),0],[F(1,4),0,0,0]]
v=[2,0,0,-1]; V=[[F(a*b,5) for b in v] for a in v]
f=[1,0,0,-2]
tw,tv=table(W),table(V)
show=lambda t:{f"{i}{j}":str(t[i][j]) for i in range(4) for j in range(4) if t[i][j]}
print("W:",show(tw)," trace",tr(W)," value on (1,0,0,-2)/√5:",F(sum(f[i]*W[i][j]*f[j] for i in range(4) for j in range(4)),5))
print("V:",show(tv))
sq=lambda t:sum(x*x for r in t for x in r)
print("sum of squares of the 16 words: W",sq(tw),"V",sq(tv),"(limit 4)")
odd=[(a,b,-a*b) for a in(1,-1) for b in(1,-1)]
def chances(s,t): return [F(sum(((1,)+p)[i]*((1,)+q)[j]*s[i][j]*t[i][j] for i in range(4) for j in range(4)),16) for p in odd for q in odd]
for n,s,t in(("W,W",tw,tw),("V,V",tv,tv),("W,V",tw,tv)):
    c=chances(s,t); print(f"two comparisons on {n}: 16 chances, sum {sum(c)}, least {min(c)}")
# W with Y renamed on carrier 2: mixture of |00> and (|01>+|10>)/√2, half each
M=[[F(1,2),0,0,0],[0,F(1,4),F(1,4),0],[0,F(1,4),F(1,4),0],[0,0,0,0]]
m=table(M); print("½|00⟩ + ½(|01⟩+|10⟩)/√2:",show(m)," equals W with YY reversed:",all(m[i][j]==(-tw[i][j] if (i,j)==(2,2) else tw[i][j]) for i in range(4) for j in range(4)))
