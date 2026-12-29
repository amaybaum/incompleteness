import itertools, numpy as np
g=np.array([0,1,0,3]); rel=np.array([0,1,2,3])
def run(p,c,G,T):
    for _ in range(T):
        n=np.zeros_like(c); n[1:]+=G[c[:-1]]; n[:-1]+=G[c[1:]]; p,c=c,(n-p)%4
    return p,c
N=6000; o=N//2
def blank(): return np.zeros(N,int),np.zeros(N,int)
def R(p,c,x,v): p[x]=v; c[x+1]=v
def L(p,c,x,v): p[x]=v; c[x-1]=v
def sup(p,c): return {int(i)-o:(int(p[i]),int(c[i])) for i in np.nonzero(p|c)[0]}
print('W1 head-on collisions (positions after 60 steps)')
for G,nm in((g,'g'),(rel,'released')):
  for sep in(20,21):
    for a,b in((1,1),(1,3),(3,3)):
      p,c=blank(); R(p,c,o-10,a); L(p,c,o-10+sep,b); p,c=run(p,c,G,60); print('  ',nm,'sep',sep,(a,b),sup(p,c))
# W3
p,c=blank(); c[o]=2; out=[]
for k in range(6):
    p2,c2=p.copy(),c.copy(); R(p2,c2,o-41,1) ; p2,c2=run(p2,c2,g,120); s=sup(p2,c2); far={i:v for i,v in s.items() if abs(i)>30}; near={i:v for i,v in s.items() if abs(i)<=30}
    out.append((near,far)); 
    for i in list(far): p2[i+o]=c2[i+o]=0
    p,c=p2,c2
print('W3 successive reads:'); [print('  ',x) for x in out]
# W2 durable + erase search: record pattern hit by two pulses with every relative timing/sign
base=[]
for sep in range(2,30):
  for a in(1,3):
    for b in(1,3):
      for side in('RL','RR'):
        p,c=blank(); c[o]=2; R(p,c,o-41,a)
        if side=='RL': L(p,c,o+12+sep,b)
        else: R(p,c,o-41-sep,b)
        p,c=run(p,c,g,200); s=sup(p,c); near=[i for i in s if abs(i)<=100]
        if not near: base.append((side,sep,a,b,s))
print('W2 configurations that remove the record:',len(base),base[:4])
# Q3
q=3; T=60; W=6; Gd=2*W+3+2
pat=np.array(list(itertools.product(range(3),repeat=6)))[1:]
hit=0; ex=[]; tot=0
for f01,f02,f11,f12,f22 in itertools.product(range(3),repeat=5):
    if f01==0 and f02==0: continue
    tot+=1; F=np.array([[0,f01,f02],[f01,f11,f12],[f02,f12,f22]])
    p=np.zeros((len(pat),Gd),int); c=p.copy(); p[:,W+1:W+4]=pat[:,:3]; c[:,W+1:W+4]=pat[:,3:]
    p0,c0=p.copy(),c.copy(); alive=np.ones(len(pat),bool); rec=np.zeros(len(pat),bool)
    for t in range(T):
        l=np.zeros_like(c); r=l.copy(); l[:,1:]=c[:,:-1]; r[:,:-1]=c[:,1:]
        p,c=c,(F[l,r]-p)%3; alive&=(c[:,0]==0)&(c[:,-1]==0)
        rec|=alive&(p==p0).all(1)&(c==c0).all(1)
        if not alive.any(): break
    if rec.any(): hit+=1; ex.append(((f01,f02,f11,f12,f22),pat[rec][0].tolist()))
print('Q3 radiating q=3 laws',tot,'with an exactly recurrent bounded pattern:',hit,ex[:6])
