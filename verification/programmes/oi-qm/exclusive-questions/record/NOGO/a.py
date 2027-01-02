# approximate joint facts under the rounded law, 6-regular tree, known/uniform digits, no outside cell known twice
from fractions import Fraction as F
from collections import defaultdict
import itertools,random,time,sys
from t import tree,ev,ball
def X(q): return max(F(len({(x+c)//3 for x in range(q)}),q) for c in range(3))
def P1(q):  # one x-channel; its other digit y unknown; region sees two p-channels
    best=0
    for c in range(3):
        for c1,c2 in((0,1),(0,2),(1,2)):
            t=defaultdict(int)
            for y in range(q):
                for p in range(q):
                    v=((y+c)//3-p)%q; t[(v+c1)//3,(v+c2)//3,p]+=1
            o=defaultdict(int)
            for (a,b,p),k in t.items(): o[a,b]=max(o[a,b],k)
            best=max(best,F(sum(o.values()),q*q))
    return best
def P2(q):  # two x-channels, one per region with its five outer neighbours; own y1 partly readable, y2 unknown
    Z={0:1}
    for _ in range(5):
        n=defaultdict(int)
        for a,k in Z.items():
            for z in range(q): n[a+z]+=k
        Z=n
    best=0
    for c in range(3):
        for c1,c2 in((0,1),(0,2),(1,2)):
            s=0
            for z,w in Z.items():
                t=defaultdict(int)
                for y1 in range(q):
                    for y2 in range(q):
                        for p in range(q):
                            v=((y1+y2+c)//3-p)%q; t[((v+z+1)//3-y1)%q,(v+c1)//3,(v+c2)//3,p]+=1
                o=defaultdict(int)
                for (a,b,d,p),k in t.items(): o[a,b,d]=max(o[a,b,d],k)
                s+=w*sum(o.values())
            best=max(best,F(s,q**3*sum(Z.values())))
    return best
for q in range(2,9):
    x=X(q);a=x*P1(q);b=x*P2(q)
    print('q',q,'x',x,'one x-channel',a if q<=4 else '-',' two x-channels',b,'~%.3f'%b,' guess',F(1,q*q),' additive ceiling (weaker region)',F(1,q))
# real dynamics, T=3, one x-channel (branch 0)
random.seed(3)
R=[[(0,0),(1,),(2,)],[(0,0,0),(3,),(4,)]]
Rd=[[((0,0),2),((1,),2),((2,),2)],[((0,0,0),3),((3,),2),((4,),2)]]
for q in (3,4):
    best=0;t0=time.time();n=0
    while time.time()-t0<9:
        n+=1
        now=defaultdict(lambda:random.randrange(q));bef=defaultdict(lambda:random.randrange(q))
        tab=[defaultdict(lambda:defaultdict(int)) for _ in R]
        for y in range(q):
            now[(0,)]=y      # the one unknown digit inside the cones of the looks
            for x in range(q):
                for p in range(q):
                    now[()]=x;bef[()]=p;m={}
                    for t,r in zip(tab,Rd): t[tuple(ev('round',q,tree,now,bef,s,tt,m) for s,tt in r)][x,p]+=1
        w=min(F(sum(max(d.values()) for d in t.values()),q**3) for t in tab)
        best=max(best,w)
    print('dynamics q',q,'T=3, weaker region, best of',n,'random known starts:',best)
