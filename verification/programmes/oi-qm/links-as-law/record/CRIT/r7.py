# rebuilt law without numbering: one-to-one on its pictures x all digits? and BUILD's law: same question; receiver plans with own used turner on BUILD's program
import itertools, sys
sys.path.insert(0,'../BUILD')
from w import W
import law
def pics(n,mk,ops,do,key):
    s=mk(n); seen={key(s):s}; st=[s]
    while st:
        w=st.pop()
        for o in ops:
            y=(w.cp() if hasattr(w,'cp') else w.copy()); do(y,o,[0,0])
            if key(y) not in seen: seen[key(y)]=y; st.append(y)
    return seen
def d1(w,o,T):
    if o[0]=='t': w.turn(o[1],T)
    elif o[0]=='f': w.phase(o[1])
    else: w.pair(o[1],o[2])
    return tuple(T)
def d2(w,o,T):
    if o[0]=='t': return w.turn(o[1],T[0],T[1])
    if o[0]=='f': w.shift(o[1])
    else: w.add(o[1],o[2])
    return tuple(T)
for nm,mk,do in(('rebuilt, no numbering',W,d1),("BUILD's",law.W,d2)):
    for n in(1,2,3):
        ops=[('t',a) for a in range(n)]+[('f',a) for a in range(n)]+[('c',a,b) for a in range(n) for b in range(n) if a!=b]
        P=pics(n,mk,ops,do,lambda s:s.key()); col=0;tot=0
        for o in ops:
            im=set(); k=0
            for s in P.values():
                for x in itertools.product((0,1),repeat=n):
                    for T in itertools.product((0,1),repeat=2):
                        y=s.cp() if hasattr(s,'cp') else s.copy(); y.x=list(x); t=do(y,o,list(T)); im.add((y.key(),tuple(y.x),t)); k+=1
            tot+=k; col+=k-len(im)
        print(nm,'cells',n,'pictures',len(P),'states x contacts',tot,'collisions',col)
