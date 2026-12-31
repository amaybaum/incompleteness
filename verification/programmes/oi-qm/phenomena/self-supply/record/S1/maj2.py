from ca import *
import itertools
S2=([(0,1,1)],[(1,0,0),(1,2,2)])
a,b=set(S2[0]),set(S2[1])
for i in range(122):a,b=b,step(a,b)
a={r for r in a if abs(r[2])<110};b={r for r in b if abs(r[2])<110}
print('columns used',sorted({r[:2] for r in b|a}))
for i,t in enumerate(range(4)): pass
def run(tr,Q,T):
    p,q=set(a),set(b)
    for j,(x,y,w) in enumerate(tr):
        if x:q.add((0,3,-26-Q*j));p.add((0,3,-27-Q*j))
        if y:q.add((2,3,-26-Q*j));p.add((2,3,-27-Q*j))
        if w:q.add((1,4,28+Q*j));p.add((1,4,29+Q*j))
    F=[]
    for t in range(1,T):
        for r in q:
            if r[:2]==(1,3) and abs(r[2])<15:F.append((t,r[2]))
        p,q=q,step(p,q)
    return F,p,q
for tr in itertools.product((0,1),repeat=3):
    F,p,q=run([tr],0,75);print(tr,F[:8],len(F))
# two successive uses
for Q in (24,32,48):
  ok=0;bad=[];
  base={}
  for t2 in itertools.product((0,1),repeat=3):
    for t1 in itertools.product((0,1),repeat=3):
      F,p,q=run([t1,t2],Q,40+Q)
      f1=any(20<t<34 for t,z in F);f2=any(20+Q-2<t<34+Q for t,z in F)
      good=f1==(sum(t1)>=2) and f2==(sum(t2)>=2); ok+=good
      if not good:bad.append((t1,t2))
  print(Q,ok,'of 64',bad[:6])
