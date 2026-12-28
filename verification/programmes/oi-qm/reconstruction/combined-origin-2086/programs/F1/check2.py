import itertools as it
from fractions import Fraction as Fr
# (a) F2 "any size" sentence: recorders that use both contact kinds. cells 0,1 linked; recorders 2,3
# exact state vector, integers (common factor dropped)
def cx(v,c,t): return {(k^(((k>>c)&1)<<t)):a for k,a in v.items()}
def had(v,j):
    o={}
    for k,a in v.items():
        b=k>>j&1
        for nb in (0,1):
            kk=(k&~(1<<j))|nb<<j; o[kk]=o.get(kk,0)+a*(-1 if b and nb else 1)
    return {k:a for k,a in o.items() if a}
Qc=lambda v,s,r:cx(v,s,r)
Pc=lambda v,s,r:had(cx(had(v,s),s,r),s)
v={0b0000:1,0b0011:1}
v=Qc(v,0,2); v=Pc(v,1,2); v=Pc(v,0,3); v=Qc(v,1,3)
tot=sum(a*a for a in v.values()); print('quantum: chance recorders agree',Fr(sum(a*a for k,a in v.items() if (k>>2&1)==(k>>3&1)),tot))
n=ag=0
for q,p,pr,ps in it.product((0,1),repeat=4):
    c=[[q,p],[q,p]]; R=[0,pr]; T=[0,ps]
    def Q(s,r): r[0]^=s[0]; s[1]^=r[1]
    def P(s,r): r[0]^=s[1]; s[0]^=r[1]
    Q(c[0],R);P(c[1],R);P(c[0],T);Q(c[1],T); n+=1; ag+=R[0]==T[0]
print('bits: chance recorders agree',Fr(ag,n))
# (b) one-sided limit with three questions: extreme questions = correlations of +-1 functions of independent q,p,s
L=list(it.product((1,-1),repeat=3)); S=set()
for F in it.product((1,-1),repeat=8):
    S.add(tuple(Fr(sum(f*l[i] for f,l in zip(F,L)),8) for i in range(3)))
print('max pair sum',max(abs(a)+abs(b) for t in S for a,b in it.combinations(t,2)),' (1/2,1/2,1/2) reached',(Fr(1,2),)*3 in S)
# (c) questions on one cell with a balanced / fully known helper: bits q,p (1,2) helper q',p' (4,8)
def w(u,v): return ((u&1)*(v>>1&1)+(u>>1&1)*(v&1)+(u>>2&1)*(v>>3&1)+(u>>3&1)*(v>>2&1))&1
dot=lambda f,x:bin(f&x).count('1')&1
def maxsum(known):
    best=0
    for u1,u2 in it.combinations(range(1,16),2):
        if w(u1,u2): continue
        for F in it.product((1,-1),repeat=4):
            # known helper functions are 0; helper state fair otherwise
            H=[h for h in (0,4,8,12) if all(dot(k,h)==0 for k in known)]
            c=[]
            for s in (1,2,3):
                c.append(Fr(sum(F[dot(u1,x|h)+2*dot(u2,x|h)]*(-1)**dot(s,x) for x in range(4) for h in H),4*len(H)))
            c0=Fr(sum(F[dot(u1,x|h)+2*dot(u2,x|h)] for x in range(4) for h in H),4*len(H))
            best=max(best,abs(c0)+sum(map(abs,c)))
    return best
print('largest |c0|+|cQ|+|cP|+|cR|: balanced helper',maxsum([4]),' control, fully known helper',maxsum([4,8]))
