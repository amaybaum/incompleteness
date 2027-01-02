"""Own check: B compares the far half (x,p,d with x+p+d=s) with an own cell whose digits and flag are known. And: who names s+t from notes and flags."""
import itertools
from collections import defaultdict
r=1-2**-.5
def half(s): return [((1-r)/2,(a,a^s,0)) for a in(0,1)]+[(r/4,(a^1,a^s,1)) for a in(0,1)]+[(r/4,(a,a^s^1,1)) for a in(0,1)]
def guess(obs,prior,states):
    T=defaultdict(lambda:defaultdict(float))
    for lab,st in states:
        for c,z in st: T[obs(z)][lab]+=prior*c
    return sum(max(v.values()) for v in T.values())
for e in(0,1):
    st=[(s,[(c,(h,(0,0,e))) for c,h in half(s)]) for s in(0,1)]
    print('known partner with flag',e,': B names s with chance',round(guess(lambda z:(z[0][0]^z[1][0],z[0][1]^z[1][1]^(z[0][2]&z[1][2])),.5,st),4))
two=[(s^t,[(c*k,(h,g)) for (c,h),(k,g) in itertools.product(half(s),half(t))]) for s in(0,1) for t in(0,1)]
n=lambda z:(z[0][0]^z[1][0],z[0][1]^z[1][1]^(z[0][2]&z[1][2]))
for nm,o in(('notes',n),('notes + one flag',lambda z:n(z)+(z[0][2],)),('notes + both flags',lambda z:n(z)+(z[0][2],z[1][2])),('flags',lambda z:(z[0][2],z[1][2]))):
    print('two linked halves,',nm,': names s+t with chance',round(guess(o,.25,two),4))
