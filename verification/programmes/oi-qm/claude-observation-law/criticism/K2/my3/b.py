import numpy as np
rng=np.random.default_rng(11)
# (1) d=3, tie rule -P (W's rule), general start: translation-invariant, time-independent, ODD quadratic sum from two different loop components
d=3;L=8;opp=[1,0,3,2,5,4]
def step(a,tie):
    A=a.sum(0);b=np.where(A%d==0,A//d-a[opp],-a[opp] if tie=='-P' else a)
    return np.stack([np.roll(b[c],1-2*(c%2),c//2) for c in range(6)])
def g(a,c,sh):return np.roll(a[c],tuple(-s for s in sh),(0,1,2))
def loops(a,i,j):  # plaquette n,n+ei,n+ei+ej,n+ej ; r1 receivers n and n+ei+ej, r2 the other two
    e=np.eye(3,dtype=int);o=(0,0,0);x=tuple(e[i]);y=tuple(e[j]);xy=tuple(e[i]+e[j])
    return g(a,2*i+1,o)-g(a,2*j,xy)+g(a,2*i,xy)-g(a,2*j+1,o), g(a,2*i,x)-g(a,2*j+1,x)+g(a,2*i+1,y)-g(a,2*j,y)
def odd(a,w):
    F=loops(a,0,1);G=loops(a,1,2)     # centres (1/2,1/2,0) and (0,1/2,1/2)
    s=lambda f,v:np.roll(f,tuple(-k for k in v),(0,1,2))
    # displacement delta=(w0-1/2,w1,w2+1/2) and minus delta
    m=(1-w[0],-w[1],-w[2]-1)
    return int(sum((f*(s(h,w)-s(h,m))).sum() for f,h in zip(F,G)))
inv=lambda a:np.roll(a[opp][:,::-1,::-1,::-1],(1,1,1),(1,2,3))
for tie in('-P','I'):
  for w in((0,0,0),(0,1,0),(1,0,0),(1,1,1)):
    a=rng.integers(-5,6,(6,L,L,L));q=odd(a,w);b=a;v=[q]
    for t in range(12):b=step(b,tie);v.append(odd(b,w))
    print('d3 tie',tie,'shift',w,'odd sum',v[:4],'constant 12 ticks',len(set(v))==1,'inverted state gives',odd(inv(a),w))
# (2) lattice gas type collision on WHOLE numbers: (p,p,r,r)->(r,r,p,p), else pass. d=2
def h(a):
    e=(a[0]==a[1])&(a[2]==a[3]);b=np.where(e,a[[2,3,0,1]],a)
    return np.stack([np.roll(b[c],1-2*(c%2),c//2) for c in range(4)]),int((e&(a[0]!=a[2])).sum())
def hb(a):
    b=np.stack([np.roll(a[c],-1+2*(c%2),c//2) for c in range(4)]);e=(b[0]==b[1])&(b[2]==b[3]);return np.where(e,b[[2,3,0,1]],b)
a=rng.integers(0,3,(4,32,32));f=lambda a:((a**2).sum(),(a[0]**2-a[1]**2).sum(),(a[2]**2-a[3]**2).sum());b=a;n=0
for t in range(200):b,k=h(b);n+=k
c=b
for t in range(200):c=hb(c)
print('gas rule on numbers: E,Px,Py',f(a),f(b),'collisions',n,'reversible',np.array_equal(c,a))
# (3) rounded rule d=3: error against the real rule for a travelling wave, amplitude scaling
L=24;X=np.indices((L,)*3)[0];k=2*np.pi/L;w=np.arccos((np.cos(k)+2)/3)
S=lambda x:sum(np.roll(x,s,j) for j in range(3) for s in(1,-1))
En=lambda u,v:float((u*u+v*v-u*S(v)/3).sum());Px=lambda u,v:float((u*(np.roll(v,-1,0)-np.roll(v,1,0))).sum())
for B in(30,300,3000):
  bg=rng.integers(-3,4,(2,L,L,L));u=np.rint(B*np.cos(k*X)).astype(int)+bg[0];v=np.rint(B*np.cos(k*X-w)).astype(int)+bg[1];E0=En(u,v);P0=Px(u,v);p,q=u*1.,v*1.;o=[]
  for t in range(1,401):
    u,v=v,(S(v)+1)//3-u;p,q=q,S(q)/3-p
    if t in(100,400):o.append((t,'E/E0 %.3f P/P0 %.4f rel.err %.4f'%(En(u,v)/E0,Px(u,v)/P0,np.linalg.norm(v-q)/np.linalg.norm(q))))
  print('R3 amplitude',B,o,flush=True)
