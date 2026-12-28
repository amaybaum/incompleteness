# own exact checks. 1) T, D=2,3: twin states g(x*y), g(x'*y) of C step 3 agree locally, differ in a block. 2) pair laws of T2 (SO(2) by order-4 frames): NC by brute force
from fractions import Fraction as F
import itertools
def T_(M): return [list(c) for c in zip(*M)]
def ap(M,v): return tuple(sum(a*b for a,b in zip(r,v)) for r in M)
out=lambda p,q: tuple(a*b for a in p for b in q)
def blocks(s): A,B,C=s; return (out(A,C),out(B,C),out(A,B))
def loc(s,z):
    A,B,C=s; k=sum(a*b for a,b in zip(C,z)); return (tuple(k*a for a in A),tuple(k*b for b in B),out(A,B))
def g(s,R): A,B,C=s; return (ap(R,C),B,ap(T_(R),A))
for D,z,R,x,y in ((2,(0,1),[[0,1],[-1,0]],(F(0),F(1)),(F(3,5),F(4,5))),(3,(0,0,1),[[0,0,1],[0,1,0],[-1,0,0]],(F(0),F(3,5),F(4,5)),(F(3,5),F(4,5),F(0)))):
    a=ap(R,z); assert sum(p*q for p,q in zip(a,x))==0
    s=g((x,y,z),R); t=g((tuple(-c for c in x),y,z),R)
    print("D",D,"alike",loc(s,z)==loc(t,z),"different",blocks(s)!=blocks(t))
# 2) finite subgroup of T2: turns by quarter, contacts in both roles; action on (A,B,C) from quarter circle unit vectors; close the group
P=lambda k:[[ [1,0],[0,1] ],[[0,-1],[1,0]],[[-1,0],[0,-1]],[[0,1],[-1,0]]][k]
# a law: (perm p, rotations r): slot i gets rot^r[i] of slot p[i]
def comp(L,M): # L after M
    p,r=L;q,s=M; return (tuple(q[p[i]] for i in range(3)),tuple((r[i]+s[p[i]])%4 for i in range(3)))
gens=[((0,1,2),(1,0,0)),((0,1,2),(0,1,0))]+[((2,1,0),(k,0,(-k)%4)) for k in range(4)]+[((0,2,1),(0,k,(-k)%4)) for k in range(4)]
G={((0,1,2),(0,0,0))};todo=list(G)
while todo:
    L=todo.pop()
    for h in gens:
        N=comp(h,L)
        if N not in G: G.add(N);todo.append(N)
q=[(1,0),(0,1),(-1,0),(0,-1),(F(3,5),F(4,5)),(F(-5,13),F(12,13))]; z=(0,1)
act=lambda L,s: tuple(ap(P(L[1][i]),s[L[0][i]]) for i in range(3))
ret=[L for L in G if all(blocks(act(L,(A,B,z)))==blocks((A,B,z)) for A in q for B in q)]
cov=[L for L in ret if any(blocks(act(L,(A,B,C)))!=blocks((A,B,C)) for A in q for B in q for C in q)]
print("laws",len(G),"return all products",len(ret),"of these covert",len(cov))
sq={comp(L,L) for L in G}; print("contact is a square of a law:",any(h in sq for h in gens[2:]))
