"""Small exact checks for the closure condition."""
from fractions import Fraction as Q
from itertools import permutations,product
def closed(states,r,e,K,outs):                     # K(s) -> {s':chance}
    for r0 in {r(s) for s in states}:
        out={}
        for s in states:
            if r(s)==r0:
                for t,p in K(s).items(): out[t]=out.get(t,Q(0))+e(s)*p
        for r1 in {r(t) for t in outs}:
            if len({out.get(t,Q(0))/e(t) for t in outs if r(t)==r1})>1: return False
    return True
# 1. all one-to-one laws on 2x2, 2x3 and 3x2 states (readable a, hidden b): closure against "readable classes are only permuted"
for A,B in ((2,2),(2,3),(3,2)):
    st=list(product(range(A),range(B))); n=ok=agree=0
    for w in (lambda s:Q(1),lambda s:Q(s[1]+1)):
        for p in permutations(st):
            g=dict(zip(st,p)); c=closed(st,lambda s:s[0],w,lambda s:{g[s]:Q(1)},st)
            m=all(len({g[(a,b)][0] for b in range(B)})==1 for a in range(A)); n+=1; ok+=c; agree+=(not c) or m
    print(A,'x',B,'one-to-one laws (two weights):',n,'closed',ok,'closed without permuting whole classes',n-agree)
# 2. a store of hidden digits: each asking shows one digit and uses it up. Hidden spread afterwards
for n in (1,2,3,4):
    H={}
    for d in product((0,1),repeat=n): H.setdefault(d[0],[]).append(d[1:])
    print('store of',n,'digits: after one answer',{k:len(v) for k,v in H.items()},'equally likely rests; fair answers possible in all:',n)
# same with a contact that copies a hidden digit onto a hidden blank digit, then shows one
H={}
for d in product((0,1),repeat=2): t=(d[0],d[0]^0); H.setdefault(t[0],set()).add(t[1])
print('hidden digit copied onto a hidden blank, one shown: possible values of the other',{k:sorted(v) for k,v in H.items()},'-> known')
# 3. six contents with fresh digits: asking and odd comparing respect twins (equal averages x,y,z, sum and joint products)
S=(1,-1); six=list(product(range(3),S)); ODD=[o for o in product(S,repeat=3) if o[0]*o[1]*o[2]==-1]
ask=lambda c,q:{(a,(q,a)):(Q(int(a==c[1])) if c[0]==q else Q(1,2)) for a in S}
vec=lambda c:tuple(c[1] if c[0]==i else 0 for i in range(3))
def aff(f):                                        # is f(c) = k + al·vec(c)?
    k={f((i,1))+f((i,-1)) for i in range(3)}; return len(k)==1
print('asking keeps twins:',all(aff(lambda c:ask(c,q).get((a,(q,a)),Q(0))) for q in range(3) for a in S))
def comp(c,d,o):
    F=[x for x in ODD if not(c[0]==d[0] and x[c[0]]!=c[1]*d[1])]; return Q(int(o in F),len(F))
print('odd comparing keeps twins on either body, whatever the other holds:',all(aff(lambda c:comp(c,d,o)) and aff(lambda c:comp(d,c,o)) for d in six for o in ODD))
same=lambda c,d:Q(int(c[0]==d[0]))
print('contact "same question?" keeps twins:',all(aff(lambda c:same(c,d)) for d in six))
