# cubic cousins of SM 3.1, two values, torus 9^3: a cell c reads neighbour c+e; if that is 0 it reads c+2e (far) or the next neighbour c+e' (other)
import numpy as np, itertools as I
E=[(1,0,0),(0,1,0),(0,0,1),(-1,0,0),(0,-1,0),(0,0,-1)]; n=9
rd=lambda x,e:np.roll(x,(-e[0],-e[1],-e[2]),(1,2,3))
def step(b,x,rule):
    N=[rd(x,e) for e in E]; F=[rd(x,tuple(2*k for k in e)) for e in E] if rule=='far' else N[1:]+N[:1]
    s=b.copy()
    for a,f in zip(N,F): s^=(a|(f&(1-a)))
    return x,s
S=list(I.product((0,1),repeat=4))
for rule in('far','other'):
  for P,Q in(((-1,0,0),(1,0,0)),((-1,-1,0),(1,1,0))):
    tot=[0]*6; ex={}; cores=list(I.product((0,1),repeat=6)); O=[(0,0,0),(0,0,-1),(0,0,1)]
    unk={}
    for ci,core in enumerate(cores):
        b=np.zeros((16,n,n,n),np.uint8); x=b.copy()
        for k,(x1,p1,x2,p2) in enumerate(S): x[k][P]=x1;x[k][Q]=x2;b[k][P]=p1;b[k][Q]=p2
        for j,o in enumerate(O): x[(slice(None),)+o]=core[2*j]; b[(slice(None),)+o]=core[2*j+1]
        U=[np.array([s[i]^s[j] for s in S],np.uint8)[:,None,None,None] for i,j in((0,2),(1,3),(0,3),(1,2))]
        got=[0]*4; T=[]
        for t in range(3):
            b,x=step(b,x,rule); y=x.copy()
            for i,u in enumerate(U):
                d=(y^u); ok=(d==d[:1]).all(0); ok[P]=ok[Q]=False
                if ok.any(): got[i]=1; ex.setdefault(i,(core,t+1,tuple(int(v) for v in np.argwhere(ok)[0])))
                T.append(ok)
        for i in range(4): tot[i]+=got[i]
        tot[4]+=got[0]&got[1]; tot[5]+=got[2]&got[3]
    print(rule,P,Q,'of',len(cores),'known cores, one outside cell shows [XX,PP,XP,PX | XX&PP in one run | XP&PX in one run]:',tot,'e.g.',ex,flush=True)
