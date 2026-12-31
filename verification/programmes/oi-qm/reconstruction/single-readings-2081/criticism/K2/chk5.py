from fractions import Fraction as F
def ap(M,v): return tuple(sum(a*b for a,b in zip(r,v)) for r in M)
T=lambda M:[list(c) for c in zip(*M)]
out=lambda p,q:tuple(a*b for a in p for b in q)
z=(0,0,1);R=[[0,0,1],[0,1,0],[-1,0,0]];a=ap(R,z) # a=(1,0,0)
rho=[[1,0,0],[0,F(3,5),F(-4,5)],[0,F(4,5),F(3,5)]]
g=lambda s:(ap(R,s[2]),s[1],ap(T(R),s[0]))
def loc(s):
    k=s[2][2];return tuple(k*x for x in s[0]),tuple(k*x for x in s[1]),out(s[0],s[1])
L=lambda s:g((lambda t:(ap(rho,t[0]),t[1],t[2]))(g(s)))
V=[(F(3,5),F(4,5),0),(0,F(3,5),F(4,5)),(F(2,3),F(1,3),F(2,3)),(F(-6,7),F(2,7),F(3,7)),(1,0,0),(0,1,0),(0,0,1)]
S=[(A,B,C) for A in V for B in V for C in V]
print("a",a,"5.4 all local readings kept:",all(loc(L(s))==loc(s) for s in S)," shown after one more contact:",sum(loc(g(L(s)))!=loc(g(s)) for s in S),"of",len(S))
# step 4-5 in T: visible part of g(x*y) = e_a(x) a*y + (1-e_a(x)) a'*y'
ok=True
for x in V:
    for y in V:
        s=g((x,y,z));e=(1+sum(p*q for p,q in zip(a,x)))/F(2);d=2*e-1
        ok&=loc(s)==(tuple(d*t for t in a),tuple(d*t for t in y),out(a,y))
print("universal contact in T gives only mixtures of products:",ok)
# lemma in quantum pair: CNOT, n=X on cell 1, recorder: X*I -> X*X (one blank axis)
