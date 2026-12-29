# independent dictionary code; the 3-unit sign reader, d=2, and the d=1 real-valued balance of the released rule
from collections import defaultdict
C=[(1,0),(-1,0),(0,1),(0,-1)]
def step(a):
    cells=defaultdict(dict)
    for (x,y,c),v in a.items(): cells[x,y][c]=v
    r={}
    for (x,y),n in cells.items():
        S=sum(n.values())
        for c in C:
            v=n.get(c,0)
            if S%2==0: v=S//2-n.get((-c[0],-c[1]),0)
            if v: r[x+c[0],y+c[1],c]=v
    return r
dev={(0,0,(1,0)):-1,(1,1,(0,1)):-2,(2,2,(0,-1)):1}
for s in(1,-1):
    a=dict(dev);a[-1,1,(1,0)]=s;tr=[]
    for t in range(1,201):
        a=step(a)
        if t<=6:tr.append((t,a.get((-1+t,1,(1,0)),0)))
        if t==6:print(sorted(a.items()))
    print('value',s,'carrier slot by step',tr,'at t=200',a[199,1,(1,0)],'device',sorted((c,x-200*c[0],y-200*c[1],v) for (x,y,c),v in a.items() if (x,y)!=(199,1)))
import random
random.seed(1);q=5;L=40;x0=[0]*L;x1=[0]*L
for i in range(15,25):x0[i]=random.randrange(q);x1[i]=random.randrange(q)
o=[]
for t in range(200):
    o.append(sum((x1[i]-x0[i-1])%q!=0 for i in range(L)));x0,x1=x1,[(x1[(i+1)%L]+x1[i-1]-x0[i])%q for i in range(L)]
print('d=1 integer-valued conserved count',set(o))
