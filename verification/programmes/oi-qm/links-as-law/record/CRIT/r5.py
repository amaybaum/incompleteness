import sys, random, itertools
sys.path.insert(0,'../BUILD')
import w, w2
from w import W
from w2 import A
import law
# A. BUILD's own program: three-cell paradox with the sign term removed
def ghz(cls,q,sign):
    bad=0; t=1+3
    for co in itertools.product((0,1),repeat=t):
        g=cls(3); g.sign=sign; co=list(co)
        g.turn(0,co[0],0); g.add(0,1); g.add(0,2)
        for i,c in enumerate(q):
            if c=='Y': g.shift(i)
            g.turn(i,co[1+i],0)
        bad+=sum(g.x)%2
    return bad/2**t
for s in(True,False): print("BUILD's law, sign term",s,{q:ghz(law.W,q,s) for q in('XXX','XYY','YXY','YYX')})
# B. BUILD's own program: receiver undoes his own turn with the same turner, far side acts in between or not
for act in(None,'turn','ask'):
    c=[0,0]
    for co in itertools.product((0,1),repeat=3):
        g=law.W(3); g.turn(0,co[0],0); g.add(0,1); T=(co[1],0)
        T=g.turn(0,*T)
        if act=='turn': g.turn(1,co[2],0)
        if act=='ask': g.add(1,2)
        T=g.turn(0,*T); c[g.x[0]]+=1
    print("BUILD's law: turn, far",act,", turn back with the same turner -> digits 0/1:",c)
# B2 with a fresh one
for act in(None,'turn','ask'):
    c=[0,0]
    for co in itertools.product((0,1),repeat=4):
        g=law.W(3); g.turn(0,co[0],0); g.add(0,1); g.turn(0,co[1],0)
        if act=='turn': g.turn(1,co[2],0)
        if act=='ask': g.add(1,2)
        g.turn(0,co[3],0); c[g.x[0]]+=1
    print('  CONTROL fresh turner: far',act,c)
