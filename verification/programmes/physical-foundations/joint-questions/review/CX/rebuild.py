import numpy as np, itertools
from fractions import Fraction as Q
rng=np.random.default_rng(1)
# T4 search: maximise arcsine sum
best=(-9,)
for K in np.linspace(0,1,21):
  n=150000
  p=rng.uniform(0,1,(n,4)); p[:,3]*=-1   # E0X,E0Z,E1X,E1Z
  m=rng.uniform(size=n)<.3; p[m,0]=1
  a,b,c,d=p.T
  def ok(u,v): return (abs(u+v)<=1+K)&(abs(u-v)<=1-K)
  g=ok(a*a,b*b)&ok(c*c,d*d)&ok(a*c,b*d)
  s=np.arcsin(a)+np.arcsin(b)+np.arcsin(c)-np.arcsin(d)
  s=np.where(g,s,-9);i=s.argmax()
  if s[i]/np.pi>best[0]: best=(s[i]/np.pi,K,p[i])
print("max arcsine sum/pi",best)
# T1: UPB numbers
s0=np.array([1,0]);s1=np.array([0,1]);P=np.array([1,1])/2**.5;M=np.array([1,-1])/2**.5
k3=lambda a,b,c:np.kron(np.kron(a,b),c)
V=[k3(s0,s1,P),k3(s1,P,s0),k3(P,s0,s1),k3(M,M,M)]
Pi=sum(np.outer(v,v) for v in V)
# min on maxent(12) x c , maxent = real quaternion; and on product
def minprod(N=40000):
  q=rng.normal(size=(N,3,2))+1j*rng.normal(size=(N,3,2));q/=np.linalg.norm(q,axis=2,keepdims=True)
  v=np.einsum('na,nb,nc->nabc',q[:,0],q[:,1],q[:,2])
  return q,v
best=9
q=None
for _ in range(40):
  x=[rng.normal(size=2)+1j*rng.normal(size=2) for _ in range(3)];x=[a/np.linalg.norm(a) for a in x]
  T=Pi.reshape(2,2,2,2,2,2)
  for it in range(40):
    for j in range(3):
      o=[y for i,y in enumerate(x) if i!=j]
      sub={0:'abcdef,b,c,e,f->ad',1:'abcdef,a,c,d,f->be',2:'abcdef,a,b,d,e->cf'}[j]
      H=np.einsum(sub,T,o[0].conj(),o[1].conj(),o[0],o[1]);w,u=np.linalg.eigh(H);x[j]=u[:,0]
  best=min(best,w[0])
print("min Pi on products",best)
mb=9
for _ in range(60):
  h=rng.normal(size=4);h/=np.linalg.norm(h);c=rng.normal(size=2)+1j*rng.normal(size=2);c/=np.linalg.norm(c)
  B=[np.eye(2),1j*np.array([[0,1],[1,0]]),1j*np.array([[0,-1j],[1j,0]]),1j*np.diag([1,-1])]
  B=np.array([b.reshape(4)/2**.5 for b in B])
  T=Pi.reshape(4,2,4,2)
  for it in range(40):
    H=np.einsum('abcd,b,d->ac',T,c.conj(),c);H=(B.conj() @ H @ B.T).real;w,u=np.linalg.eigh(H);h=u[:,0]
    f=h @ B;H=np.einsum('abcd,a,c->bd',T,f.conj(),f);w,u=np.linalg.eigh(H);c=u[:,0]
  mb=min(mb,w[0])
print("min Pi on maxent x single",mb)
# T1 example: random ring networks with W_t
X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);I=np.eye(2)
t=.5;W=(np.eye(8)+t*(k3(X,X,X)-k3(X,Y,Y)-k3(Y,X,Y)-k3(Y,Y,X)))/8
T=W.reshape([2]*6)
def G(N): # random pure pair op as matrix V: edge
  return rng.normal(size=(2,2))+1j*rng.normal(size=(2,2))
def net(edges,nv):
  # vertices legs (v,i); contraction of T's with |V>><<V|
  args=[];
  for v in range(nv): args+= [T,[v*3,v*3+1,v*3+2,100+v*3,101+v*3,102+v*3]]
  L={}
  lab=list(range(52));m={}
  def l(x): return m.setdefault(x,len(m))
  a=[]
  for v in range(nv): a+=[T,[l(('k',v,i)) for i in range(3)]+[l(('b',v,i)) for i in range(3)]]
  nrm=1
  for (p,r) in edges:
    v=G(0);
    if rng.random()<.5: v=np.linalg.qr(v)[0]
    v=v/np.linalg.norm(v)
    a+=[v.conj(),[l(('k',)+p),l(('k',)+r)],v,[l(('b',)+p),l(('b',)+r)]]
  return np.einsum(*a,[],optimize='greedy').real
nets={'theta':([((0,0),(1,0)),((0,1),(1,1)),((0,2),(1,2))],2),
'dumbbell':([((0,0),(0,1)),((0,2),(1,2)),((1,0),(1,1))],2),
'K4':([((0,0),(1,0)),((0,1),(2,0)),((0,2),(3,0)),((1,1),(2,1)),((1,2),(3,1)),((2,2),(3,2))],4)}
for n,(e,v) in nets.items():
  print(n,"min chance*16^edges",min(net(e,v) for _ in range(400 if v<4 else 200))*8**v)
