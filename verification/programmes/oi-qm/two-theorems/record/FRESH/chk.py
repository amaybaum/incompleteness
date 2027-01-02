import numpy as np, itertools as it
L='IXPY'; ix={a+b:4*i+j for i,a in enumerate(L) for j,b in enumerate(L)}
pi={'II':'II','XI':'XI','PI':'PP','IP':'IP','PP':'PI','IX':'XX','XX':'IX','XP':'XP','YI':'YP','YP':'YI','IY':'XY','XY':'IY','YX':'PY','PY':'YX','PX':'YY','YY':'PX'}
def M(e,ep,u,v):
    s={'YI':e,'YP':e,'IY':ep,'XY':ep,'PX':u,'YY':u,'YX':v,'PY':v}
    m=np.zeros((16,16))
    for r,q in pi.items(): m[ix[r],ix[q]]=s.get(r,1)
    return m
def T(eps): 
    t=np.zeros((4,4)); t[0,0]=t[1,2]=t[2,1]=1;t[3,3]=eps; return t
def C(s,m,i,j):
    n=s.ndim; m4=m.reshape(4,4,4,4)
    r=np.tensordot(m4,s,axes=([2,3],[i,j])); return np.moveaxis(r,[0,1],[i,j])
def Tu(s,t,i): return np.moveaxis(np.tensordot(t,s,axes=([1],[i])),0,i)
def cell(q,a=1): v=np.zeros(4);v[0]=1;v[L.index(q)]=a;return v
def prod(*c):
    s=c[0]
    for d in c[1:]: s=np.multiply.outer(s,d)
    return s
# chance map per cell: 6 effects
Ef=np.array([[.5 if k==0 else (.5*a if k==q else 0) for k in range(4)] for q in (1,2,3) for a in (1,-1)])
def mn(s):
    for i in range(s.ndim): s=np.moveaxis(np.tensordot(Ef,s,axes=([1],[i])),0,i)
    return s.min()
runs=[('YY','C01 T0 C01'),('PY','C01 T0 C10'),('PXX','C01 C02 C12'),('PXP','C01 C02 C01')]
def run(st,acts,m,t):
    s=prod(*[cell(q) for q in st]); w=0
    for a in acts.split():
        s=C(s,m,int(a[1]),int(a[2])) if a[0]=='C' else Tu(s,t,int(a[1])); w=min(w,mn(s))
    return w
print('step7')
fails=[set() for _ in runs]
for eps in (1,-1):
  for sg in it.product((1,-1),repeat=4):
    w=[run(a,b,M(*sg),T(eps)) for a,b in runs]
    for k in range(4):
        if w[k]<0: fails[k].add(w[k])
    e,ep,u,v=sg
    rel=[u==eps*ep*v,u==eps*e*v,v==1,e==1]
    # lines 3,4 as claimed
    if any((w[k]>=0)!=rel[k] for k in range(4)): print('mismatch',eps,sg,w,rel)
    if min(w)>=0: print('survive eps',eps,'e,ep,u,v',sg)
print('neg values',fails)
def orbit(ms,t,n2=True):
    seen={};q=[prod(cell(a,x),cell(b,y)) for a in 'XPY' for b in 'XPY' for x in(1,-1) for y in(1,-1)]
    w=0
    while q:
        s=q.pop();k=(s+0.0).tobytes() if True else 0
        k=tuple(np.round(s.ravel()*1024).astype(int))
        if k in seen: continue
        seen[k]=1;w=min(w,mn(s))
        if len(seen)>3000: return 'big',w
        for f in ms:q.append(f(s))
        q+= [Tu(s,t,0),Tu(s,t,1)]
    return len(seen),w
for eps in(1,-1):
  for e,v in it.product((1,-1),repeat=2):
    m=M(e,e,eps*e*v,v);print('(e)',eps,e,v,orbit([lambda s:C(s,m,0,1),lambda s:C(s,m,1,0)],T(eps)))
# (d)
m=np.zeros((16,16))
for r in ['II','XI','IX','XX','PI','IP','PP','XP']: m[ix[r],ix[pi[r]]]=1
m[ix['IY'],ix['XY']]=m[ix['XY'],ix['IY']]=-1
R={'YI':'+PX +PY -YI -YP','YP':'-PX -PY -YI -YP','YX':'-PX +PY +YX -YY','PX':'+YI -YX -YP -YY','PY':'+YI +YX -YP +YY','YY':'-PX +PY -YX +YY'}
for r,l in R.items():
    for z in l.split(): m[ix[r],ix[z[1:]]]+=.5*(1 if z[0]=='+' else -1)
print('(d) one ordered pair',orbit([lambda s:C(s,m,0,1)],T(1)),'both orders',orbit([lambda s:C(s,m,0,1),lambda s:C(s,m,1,0)],T(1)))
# G(r)
for r in(.5,.55):
    c=np.array([1,r,r,0.]);s=prod(c,c,c);mm=M(1,1,1,1);t=T(1)
    for a in 'C01 C12 T0 C01 T0 C02'.split(): s=C(s,mm,int(a[1]),int(a[2])) if a[0]=='C' else Tu(s,t,int(a[1]))
    E=np.array([.5,.5,0,0]);o=s @ E @ E;print('G',r,o[0],o/o[0],4*r**3)
# strong link (b)
s=prod(np.array([1,1,1,0.]),cell('X'));mq=M(1,1,-1,1);t=T(-1);s=Tu(C(s,mq,0,1),t,0);s=C(s,mq,0,1);print('b',s)
# uniform linear independence of relation 1 in step1 not needed: max A(B+F) under 2|A|+|B|+|F|<=1
g=np.linspace(-1,1,81);print(max(a*(b+f) for a in g for b in g for f in g if 2*abs(a)+abs(b)+abs(f)<=1+1e-9))
