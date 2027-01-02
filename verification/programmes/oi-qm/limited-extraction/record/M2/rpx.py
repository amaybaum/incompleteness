from rp import *
from itertools import product
c=3;V=range(-c,c+1);seen=set();cnt=0;ev=[0]*4;leg=0
def go(d,r1,l1,r2,l2,h,bo,g):
    global cnt,leg
    w=W(c);w.add((0,0),(r1,0),(l1,0),h);w.add((d,0),(r2,0),(l2,0),0)
    if bo==1:w.link(0,1,0,(g,0))
    w.step();cnt+=1;seen.add(repr(w.key()))
    for q in range(4):ev[q]+=w.ev[q]
for r1,l1,r2,l2 in product(V,repeat=4):
    for h in range(0,8):
        for d in (range(-3,12) if h<8 else ()): go(d,r1,l1,r2,l2,h,0,0)
        if h<4:
            for g in(0,1): go(5+g+l1-r2,r1,l1,r2,l2,h,1,g)
print("line, pair, c=3: states",cnt,"different images",len(seen),"events",ev)
