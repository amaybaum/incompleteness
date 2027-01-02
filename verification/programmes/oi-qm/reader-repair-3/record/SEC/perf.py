# the 'column crystal': value = (x+y mod 2) xor h(t), h=0,0,1,1. now-cells at tick t: x+y+z+t even; tick 0 'before' cells hold h(-1)=1
import sys,json,random;sys.path.insert(0,'SEC');from leave import *
C=[(x,y,z) for x in range(2) for y in range(2) for z in range(2)]
cell=[c for c in C if (c[0]+c[1]+(0 if sum(c)%2==0 else 1))%2]
S=[(x,y,z) for x in range(2) for y in range(2) for z in range(2)]
d=dict(a=[2,2,2],T=4,o=0,CR=[2,2,2],CELL=cell,A=cell,B=cell);json.dump(d,open('SEC/column_crystal.json','w'))
main('SEC/column_crystal.json')
m=Med(d);print('counts n of the updated cells',{m.n[t][p] for t in range(4) for p in C if (sum(p)+t)%2})
random.seed(2);bad=lb=0
for i in range(200):
    X={tuple(random.randrange(5) for _ in range(3)) for _ in range(random.randrange(1,40))};D=set(X);hs=[]
    for t in range(16):
        dn={}
        for q in D:
            if (sum(q)+t)%2==0:
                for e in N6: p=tuple(q[j]+e[j] for j in range(3));a=dn.setdefault(p,[0,0]);a[e[2]==0]+=1
        X=m.step(X,t)
        for p,(a,b) in dn.items():
            if a>b or b>=a+3: D.symmetric_difference_update((p,))
        lb+=D!=X
        hs.append((max(p[2] for p in X),min(p[2] for p in X)))
    bad+=not all(hs[k+1][0]==hs[k][0]+1 and hs[k+1][1]==hs[k][1]-1 for k in range(8,15))
print('damage law wrong in',lb,'steps; clouds whose top or bottom does not run away at one cell per tick (ticks 9-16):',bad,'of 200')
