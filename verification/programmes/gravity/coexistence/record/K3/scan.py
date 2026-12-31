# every tested single flip during the second period of the refreshing memory; compare with a bare mover on the same flips
from refresh import *
import random
from collections import Counter
rng=random.Random(5);n=3;F,st=build(n)
c1,r1,t1=st[1];c2,r2,t2=st[2];c3,r3,t3=st[3]
base={}
def region():
    while True:
        x=rng.randint(c2[0]-2,c1[0]+2);y=rng.randint(c2[1]-2,c1[1]+3);t=rng.randint(t1,t2-1);z=r1+t+rng.randint(-8,8)
        if (x+y+z+t)%2==0: return t,(x,y,z)
N=1200;res=Counter();bare=Counter()
for i in range(N):
    t,cell=region();o=[]
    b=[]
    for msg in(0,1):
        P,C=run(msg,F,t3,{t:[cell]});o.append(has(P,C,t3,c3,r3)==bool(msg))
        P,C=evolve(*place([(c1,r1,1)]*msg),t3,{t:[cell]});b.append(has(P,C,t3,c1,r1)==bool(msg))
    res[tuple(o)]+=1;bare[tuple(b)]+=1
print('flips',N,'refreshing memory (0 right,1 right)',dict(res));print('bare mover, same flips',dict(bare))
