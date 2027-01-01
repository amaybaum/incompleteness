"""Supplementary exact check. Two disjoint reciprocal source-exterior edges."""
from itertools import product
samples = list(product(range(2),repeat=3))
blank = (0,0,0,0)
# Each four-bit vector is (current1,current2,previous1,previous2).
def advance(s,e):
    a,b,c,d = s
    u,v,w,z = e
    return (u^c,v^d,a,b), (a^w,b^z,u,v)
def addj(e,j):
    return (e[0]^j,)+e[1:]
def episode(sample, stock=blank, recover=True):
    x,y,j = sample
    s,e = (x,y,0,0),stock
    for tick in range(1,13):
        s,e = advance(s,e)
        if tick==1:
            assert e==(x,y,0,0) and s==(0,0,x,y)
            e=addj(e,j)
        if tick==7:
            assert s==(0,0,x,y) and e==(x^j,y,0,0)
            reply=e[0]
            if recover:
                e=addj(e,j)
    return reply,s,e

hits = [0,0]
resets = [0,0]
for sample in samples:
    x,y,j = sample
    for i in (0,1):
        ans,s,e = episode(sample,recover=bool(i))
        resets[i] += int(e==blank and s==(x,y,0,0))
    hits[j] += (ans==sample[j])
assert resets==[4,8] and hits==[4,2]
print('hits on 4 each',hits,'full resets omit, include second j on 8 each',resets)
pairs = 0
for first,second in product(samples,repeat=2):
    r,s,e=episode(first)
    assert s==first[:2]+(0,0) and e==blank
    ans,t,f=episode(second,e)
    assert t==second[:2]+(0,0) and f==blank
    assert ans==second[0]^second[2]
    pairs += 1
print('fresh ordered pairs with exact two-slice reset both times',pairs)
