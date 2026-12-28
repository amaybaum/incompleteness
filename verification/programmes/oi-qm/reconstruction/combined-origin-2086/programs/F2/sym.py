# pair of bit cells: vectors (q1,p1,q2,p2) as 4-bit ints. Which one-to-one pair laws keep the restriction?
from itertools import product, combinations, permutations
from math import factorial
def om(a,b):
    a=[a>>i&1 for i in range(4)]; b=[b>>i&1 for i in range(4)]
    return (a[0]*b[1]+a[1]*b[0]+a[2]*b[3]+a[3]*b[2])%2
lag={frozenset((0,a,b,a^b)) for a in range(1,16) for b in range(1,16) if a!=b and om(a,b)==0}
pure={frozenset(x^v for x in l) for l in lag for v in range(16)}
print('Lagrangian planes',len(lag),'sharp pair states',len(pure))
lines=[l for l in lag]
# count bijections of 16 points preserving 'pure', fixing 0, by backtracking on collinearity
def count():
    cnt=0;lin=0
    order=[1,2,4,8]+[x for x in range(1,16) if x not in(1,2,4,8)]
    def rec(i,m,used):
        nonlocal cnt,lin
        if i==15:
            if all(frozenset(m[x] for x in l) in pure for l in pure):
                cnt+=1; lin+=all(m[a^b]==m[a]^m[b] for a in range(16) for b in range(16))
            return
        x=order[i]
        for y in range(1,16):
            if y in used: continue
            ok=all(om(x,z)==om(y,m[z]) for z in m if z) 
            # necessary: commuting relation (= lying in a common Lagrangian through 0) preserved
            if ok:
                m[x]=y; rec(i+1,m,used|{y}); del m[x]
    rec(0,{0:0},frozenset()); return cnt,lin
c,l=count(); print('fixing 0:',c,'of which linear',l); print('all:',16*c,'of',factorial(16),'fraction',16*c/factorial(16))
gl=0
vecs=range(1,16)
for a,b,c_,d in permutations(vecs,4):
    if len({0}|{(x*a)^(y*b)^(z*c_)^(w*d) for x,y,z,w in product((0,1),repeat=4)})==16: gl+=1
print('GL(4,2)=',gl)
# toy bits: R1-R6 as summarised
import itertools
def chance(state,f,val): # f functional as vector paired by dot
    return sum((bin(x&f).count('1')&1)==val for x in state)/len(state)
Q1,P1,Q2,P2=1,2,4,8
E=lambda st,f: sum(1-2*(bin(x&f).count('1')&1) for x in st)//1/len(st)
bell=[s for s in pure if abs(E(s,Q1|Q2))==1 and abs(E(s,P1|P2))==1]
print('linked with |QQ|=|PP|=1:',len(bell),' QQ,PP,RR signs:',sorted({(E(s,5),E(s,10),E(s,15)) for s in bell}))
prod3=0
for s in pure:
    # R2: sharp first cell -> product
    for f in(1,2,3):
        if abs(E(s,f))==1:
            for g in(4,8,12):
                for h in(1,2,3): assert E(s,h|g)==E(s,h)*E(s,g)
cn=lambda x:(x&1)|(((x>>1&1)^(x>>3&1))<<1)|(((x>>2&1)^(x&1))<<2)|(x&8)
assert {frozenset(map(cn,s)) for s in pure}==pure
start=frozenset(x for x in range(16) if not x&2 and not x&4) # p1=0,q2=0
g=frozenset(map(cn,start)); print('contact from sharp product: QQ',E(g,5),'PP',E(g,10),'RR',E(g,15),' separate cells: QQ+PP<=1')
bad=lambda x:(x&1)|(x&2)|(((x>>2&1)^(x&1))<<2)|(x&8)
print('unkicked copy keeps sharp states?',{frozenset(map(bad,s)) for s in pure}==pure)
t=(1,1,1); s=(1,1,1); u=(-1,-1,-1)
print('face questions s=(1,1,1),t=-(1,1,1) on that pair: chance',(1+sum(a*b*c for a,b,c in zip(s,t,u)))/4)
from fractions import Fraction as F
print('CHSH {Q,P} vs {Q,(3Q+4P)/5}:',F(3,5)+F(4,5)+1)
