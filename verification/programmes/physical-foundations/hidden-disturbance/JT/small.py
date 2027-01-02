"""Three small counts: where world J breaks C1's sum rule; waves and the nine comparisons; the fair start in counts."""
import sys; sys.dont_write_bytecode=True
from battery import *
w=worldP(-1,1,2000); st=((X,1),)*3
for p in ((0,1),(0,2)):
    o=3-sum(p)
    for tu in (1,3):
        pre=[c(1,2,Z)]+[t(0)]*tu; f=lambda r:r[0]*r[-1]
        full=mean(law(w,st,pre+[c(p[0],p[1],k) for k in range(3)]+[s(o,Y)],lambda r:r[0]*r[2]*r[4])); alone=mean(law(w,st,pre+[c(p[0],p[1],Y),s(o,Y)],lambda r:r[0]*r[1]*r[2])); sing=mean(law(w,st,pre+[s(p[0],Y),s(p[1],Y),s(o,Y)],lambda r:r[0]*r[1]*r[2]*r[3]))
        print('world J, X+ each, ZZ23 read, body 1 turned %d quarter(s), pair %d%d: note.YY.Y of the third body: read inside XX,YY,ZZ %.2f; alone %.2f; from singles %.2f'%(tu,p[0]+1,p[1]+1,full,alone,sing))
# waves of three bodies reached by the nine comparisons, singles and turns from axis starts: how many of the nine comparisons can they follow?
L=Ledger(); nine=[c(i,j,k) for i,j in ((0,1),(1,2),(0,2)) for k in range(3)]; acts=nine+[s(i,k) for i in range(3) for k in range(3)]
words={q:mul((let(q[1],q[3]),1),(let(q[2],q[4]),1))[0] for q in nine}
seen=set(L.init(st)); todo=list(seen)
while todo:
    g=todo.pop()
    for a in acts:
        for _,_,h in L.act(g,a):
            if h not in seen: seen.add(h); todo.append(h)
cnt=[sum(any(v==words[q] for v,_ in g) for q in nine) for g in seen]
print('waves reached:',len(seen),'; each can directly follow at most',max(cnt),'of the nine comparisons, so it lacks at least',9-max(cnt))
kept=0
for q in nine:
    D={}
    for g in seen:
        for p,_,h in L.act(g,q): D[h]=D.get(h,0)+p
    kept+=all(D.get(g,0)==1 for g in seen)
print('even spread over these waves kept by',kept,'of 9 comparisons')
