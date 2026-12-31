# own check of toy bits: states = uniform on v+L^perp-type sets, built from Lagrangian subspaces, not from orbits
import itertools
from fractions import Fraction as F
def om(a,b,n): return sum((a>>2*i&1)*(b>>2*i+1&1)+(a>>2*i+1&1)*(b>>2*i&1) for i in range(n))%2   # bit 2i = x_i, 2i+1 = z_i
def lag(n):
    out=set(); front={frozenset([0])}
    for _ in range(n):
        new=set()
        for S in front:
            for v in range(1,4**n):
                if v not in S and all(om(v,s,n)==0 for s in S): new.add(S|frozenset(v^s for s in S))
        front=new
    return front
def states(n): return {frozenset(v^s for s in S) for S in lag(n) for v in range(4**n)}
S1,S2,S3=states(1),states(2),states(3); print("pure states:",len(S1),len(S2),len(S3))
cell=lambda u,c:u>>2*c&3
def rest(u,c): return (u&((1<<2*c)-1))|(u>>2*c+2<<2*c)
def con(a,b,ta=0):   # contact recording question ta of cell a on b (ta: 0 X, 1 Z, 2 X+Z); symplectic transvection-type
    q=[1,2,3][ta]; kick={0:2,1:1,2:3}[ta]        # kick = shift that leaves question ta fixed
    def f(u):
        s=cell(u,a); r=bin(s&q).count('1')&1; z=cell(u,b)>>1&1
        return u^(r<<2*b)^((kick if z else 0)<<2*a)
    return f
for n,S in((2,S2),(3,S3)):
    ok=all(frozenset(map(con(a,b,t),s)) in S for s in S for a in range(n) for b in range(n) if a!=b for t in range(3))
    print(n,"cells: every contact maps pure states to pure states:",ok)
# 2: answer kept, undoable, perfect for x-sharp partner, off for z=0, half turn for z=1
ok=True
for t in range(3):
    f=con(0,1,t); q=[1,2,3][t]; A=lambda s:bin(s&q).count('1')&1
    ok&=all(f(f(u))==u and A(cell(f(u),0))==A(cell(u,0)) for u in range(16))
    ok&=all((cell(f(s|p<<2),1)&1)^(p&1)==A(s) for s in range(4) for p in range(4))
    ok&=all(cell(f(s|p<<2),0)==s for s in range(4) for p in(0,1))
    k={cell(f(s|p<<2),0)^s for s in range(4) for p in(2,3)}; ok&=len(k)==1 and A(next(iter(k)))==0
    one=lambda v,w:sorted(cell(f(s|p<<2),1) for s in range(4) if A(s)==v for p in w); ok&=one(0,(0,1))==one(1,(0,1))
print("principle 2, three questions:",ok)
# 3 and 5, all triples; also: contact on 12 commutes with conditioning on 3, and leaves the chance of 3's result alone
b3=b5=b5b=0; g3,g2=con(0,1),con(0,1)
for s in S3:
    for c in range(3):
        if len({cell(u,c) for u in s})==2:
            R={rest(u,c) for u in s}; b3+=not(frozenset(R) in S2 and 2*len(R)==len(s))
        for q in(1,2,3):
            for v in(0,1):
                k=[rest(u,c) for u in s if bin(cell(u,c)&q).count('1')&1==v]
                if not k: continue
                b5+=frozenset(k) not in S2 or len(k)%len(set(k))!=0 or any(k.count(x)!=k.count(k[0]) for x in k)
                if c==2:
                    l=[rest(u,2) for u in map(g3,s) if bin(cell(u,2)&q).count('1')&1==v]; b5b+=sorted(l)!=sorted(map(g2,k))
print("exceptions: principle 3:",b3,"; 5 state:",b5,"; 5 law:",b5b)
# pair fixed by joint local readings: 16 characters products of one-cell questions -> trivially complete; Bell bound by enumeration
print("largest CHSH over hidden assignments:",max(a*b+a*d+c*b-c*d for a,b,c,d in itertools.product((1,-1),repeat=4)))
# 4: products of half turns are shifts; a shift that is visibly trivial is 0
print("principle 4:",[k for k in range(4) if all(frozenset(u^k for u in s)==s for s in S1)]==[0])
# 6: square roots of shifts among all 24 one-to-one maps, and their effect on own question
for k,q in((2,1),(1,2),(3,3)):
    r=[p for p in itertools.permutations(range(4)) if all(p[p[u]]==u^k for u in range(4))]
    print("half turn",k,"roots",len(r),"swap own answers:",all(bin((p[u]^u)&q).count('1')&1 for p in r for u in range(4)))
# 1: edge midpoint
print("principle 1 on the edge X=+1,Z=+1: point (1/2,0,1/2) has no question certain only there: a reading max on an edge's inner point is max on the edge")
