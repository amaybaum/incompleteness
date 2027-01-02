"""Body yes along 0, contact along 60 once or twice with one device, then asked along 0: chance of yes, in the worlds of locks and ages. Last line: a contact steered by the mark of a served ball."""
import locks as L, age as A
from fractions import Fraction as F
import itertools
from worldsB2 import cls,even,yes
f=lambda m:(m,0,0,0,0,0,0,0); R=L.reading
def lk(plan,last):
    r=F(0)
    for x,a,b,c in itertools.product(range(6),repeat=4):
        w=cls(0).get(x,0)*cls(1).get(a,0)*cls(0).get(b,0)*cls(1).get(c,0)
        if w:
            s=(f(x),f(a),f(b),f(c))
            for g in plan+[R(0,2,0)]: s=g(s)
            r+=w*(s[2][3]==0)
    return str(r)
print('locks once',lk([R(0,1,1)],0),'twice',lk([R(0,1,1)]*2,0),'copy between',lk([R(0,1,1),L.copying(1,3),R(0,1,1)],0))
def ag(n):
    r=F(0)
    for x,a,b in itertools.product(range(6),repeat=3):
        w=cls(0).get(x,0)*cls(1).get(a,0)*cls(0).get(b,0)
        if w:
            s=((x,0,0),(a,0,0),(b,0,0))
            for _ in range(n): s=A.con(s,0,1,1)
            s=A.con(s,0,2,0); r+=w*(s[2][2]==0)
    return str(r)
print('ages',[ag(n) for n in range(4)])
# contact steered by the mark of the served ball 1: ball 2 served by 3 only if that mark says yes along 120
def st(k):
    r={}
    for x,a in itertools.product(range(6),repeat=2):
        w=even(k)[x]*cls(1).get(a,0)
        if w:
            s=A.con(((x,0,0),(a,0,0),(0,0,0),(0,0,0)),0,1,1)
            if yes(s[1][0],2): s=A.con(s,2,3,0)
            r[A.see(s)]=r.get(A.see(s),0)+w
    return r
m=[st(k) for k in range(3)]; print('steered by a served mark:',[str(A.tv(m[i],m[j])) for i,j in((0,1),(0,2),(1,2))])
