# S above 2 inside the layer world with one decision per side, decider not touched afterwards; then after a long life
from layer import *
import itertools
T=lambda a:('t',a); C_=lambda a,b:('c',a,b)
A=[T(0),T(1),C_(0,1),C_(1,0),('f',0),('f',1)]; obs={}
pre=[()]; seen=set(); fr=[()]
def ky(M): 
    i=np.argmax(abs(M.ravel())>1e-6); return (np.round(M*abs(M.ravel()[i])/M.ravel()[i]*100)+0).tobytes()
Ms={():np.eye(4)}; seen={ky(np.eye(4))}
while fr and len(pre)<12000:
    nx=[]
    for p in fr:
        for o in A:
            M=U(2,o) @ Ms[p]; k=ky(M)
            if k not in seen: seen.add(k); q=p+(o,); Ms[q]=M; nx.append(q); pre.append(q)
    fr=nx
print('ordinary openings on two cells',len(pre))
fs=[np.array(f) for f in itertools.product((1,-1),repeat=4)]
for p in pre:
    for dec in((),(('d',0,T(1)),)):
        V=(U(2,dec[0]) if dec else np.eye(4)) @ Ms[p]
        for f in fs:
            O=V.conj().T @ np.diag(f) @ V; k=(np.round(O*1000)+0).tobytes()
            if k not in obs: obs[k]=(O,p+dec,tuple(f),bool(dec))
L=list(obs.values()); Z=np.array([o[0].ravel() for o in L]); print('questions',len(L))
def best(Z):
    G=(Z.conj() @ Z.T).real/4; b=(0,)
    for i in range(len(Z)):
        s=(G[i]+G).max(1)+(G[i]-G).max(1); j=s.argmax()
        if s[j]>b[0]+1e-9: b=(s[j],i,j,(G[i]+G[j]).argmax(),(G[i]-G[j]).argmax())
    return b
b=best(Z); print('largest S with one decision per side',round(b[0],4)); I=[i for i,o in enumerate(L) if not o[3]]; print('CONTROL without decisions',round(best(Z[I])[0],4))
W2=start(4,[link(4,0,2,'q'),link(4,1,3,'q')]); w=Layer(4,W2,16)
sh=lambda o:('d',o[1]+2,sh(o[2])) if o[0]=='d' else (o[0],)+tuple(c+2 for c in o[1:])
def bar(p):   # other side uses the mirror image: phase replaced by three phases
    R=[]
    for o in p: R+=[sh(o)]*(3 if o[0]=='f' else 1)
    return R
def S(life):
    t=0;E=[]
    for (x,y,sg) in((0,0,1),(0,1,1),(1,0,1),(1,1,-1)):
        a,bb=L[b[1+x]],L[b[3+y]]; r=run(w,life+list(a[1])+bar(bb[1])); e=sum(p*a[2][2*s[0]+s[1]]*bb[2][2*s[2]+s[3]] for s,p in r.items()); E.append(e); t+=sg*e
    return t,E
print('plans',[L[k][1:3] for k in b[1:]]); print('layer world S',S([]))
rng=random.Random(2); life=[rng.choice([T(c) for c in range(4)]+[C_(*rng.sample(range(4),2))]) for _ in range(5000)]; print('after 10000 acts S',S(life+life[::-1])[0],'labels',len(w.L))
r={}
for x in(0,1): r[x]=marg(run(w,list(L[b[1+x]][1])+bar(L[b[3]][1])),(2,3))
print('far choice seen by the other side:',tv(r[0],r[1]))
