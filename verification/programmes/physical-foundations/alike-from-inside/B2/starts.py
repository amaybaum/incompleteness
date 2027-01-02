"""Lossy marks from other starts, a linked stock, a mark read as a record, and eight lists instead of six. (Points raised by the opponent BX, counted again here.)"""
from worlds import *
def states(start,n=4):
    A=[read(i,j,t,k,1) for i in range(n) for j in range(n) if i!=j for t in range(3) for k in range(6)]
    todo=[start]; seen={frozenset(start.items())}; sharp=0
    while todo:
        m=todo.pop(); sharp=max(sharp,max(max((p for x,p in marg(m,lambda s,i=i:s[i]).items() if x is not None),default=0) for i in range(n)))
        for a in A:
            for o,x in push(m,a).items():
                T=sum(x.values()); x={s:p/T for s,p in x.items()}; k=frozenset(x.items())
                if k not in seen: seen.add(k); todo.append(x)
    return len(seen),"best known place of any mark: "+str(sharp)
d=cls(0)
print("four balls, lossy, states of knowledge: all prepared",states(prod(d,d,d,d)),"; fair body and three prepared",states(prod(flat,d,d,d)),"; all fair",states(prod(flat,flat,flat,flat)))
print("  linked stock (four balls with the same unknown mark):",states({(x,)*4:F(1,6) for x in range(6)}))
m=prod(even(0),cls(1),cls(1)); moved=F(0)
for o,x in push(m,read(0,1,1,0,0)).items():
    for o2,y in push(x,lambda s:(s[1],s)).items():
        for o3,z in push(y,read(1,2,1,0,0)).items():
            assert o3==o; moved+=sum(p for s,p in z.items() if s[1]!=o2)
print("the used device read by another ball (one-to-one, body even-0, all along 60): answer always right; its mark has moved in",moved,"of the runs")
# eight lists: spread after an answer has one free number c; chances of later answers don't depend on it
P={(0,1):F(3,4),(0,2):F(1,4),(1,0):F(3,4),(1,2):F(3,4),(2,0):F(1,4),(2,1):F(3,4)}
def after(q,s,end):
    o=[i for i in range(3) if i!=q]; u,v=[P[q,i] if s else 1-P[q,i] for i in o]; c=(max(F(0),u+v-1),min(u,v))[end]
    r={}
    for a,b,p in((1,1,c),(1,0,u-c),(0,1,v-c),(0,0,1-u-v+c)):
        l=[0]*3; l[q]=s; l[o[0]]=a; l[o[1]]=b; r[tuple(l)]=p
    return r
print("eight lists: largest difference of two spreads after the same answer with the same chances:",{(60*q,'yes' if s else 'no'):str(tv(after(q,s,0),after(q,s,1))) for q in range(3) for s in(1,0)},
  "; same chances:",all(sum(p for l,p in after(q,s,0).items() if l[t])==sum(p for l,p in after(q,s,1).items() if l[t]) for q in range(3) for s in(0,1) for t in range(3)))
