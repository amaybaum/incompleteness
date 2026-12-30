# shortest signals when a decider is touched, all plans of one side, far side turns first or not
from layer import *
T=lambda a:('t',a)
for nm,k in(('quantum pair','q'),('S=4 link','s4')):
    w=Layer(4,start(4,[link(4,0,2,k),blank(4,1),blank(4,3)]),16)
    A=[T(2),T(3),('c',2,3),('c',3,2),('d',2,T(3)),('d',3,T(2))]
    def init(p): return [w.act(h,T(0)) if p else h for h in w.start()]
    lev=[((),init(0),init(1))]
    for L in range(1,6):
        nx=[];hit=[];wr=0;mx=0
        for pl,a,b in lev:
            for o in A:
                x=[w.act(h,o) for h in a];y=[w.act(h,o) for h in b]
                X,Y=(collections.Counter(w.shown(h)[2:] for h in z) for z in(x,y)); d=sum(abs(X[s]-Y[s]) for s in X|Y)/32
                if d>0: hit.append((pl+(o,),d)); mx=max(mx,d)
                nx.append((pl+(o,),x,y))
        print(nm,'own acts',L,'plans',len(nx),'with signal',len(hit),'largest',mx,'first',hit[:1]); lev=nx
        if L==5: break
