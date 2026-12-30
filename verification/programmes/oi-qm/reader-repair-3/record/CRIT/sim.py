import json,sys
import numpy as np
f=sys.argv[1]; J=json.load(open(f)); wx,wy,o,h=J['wx'],J['wy'],J['o'],J['h']
M=60; Z0=-M*2; Z1=h+M*2; Z0-=Z0%4; nz=Z1-Z0
med=set(map(tuple,J['medium'])); ph={tuple(k):v for k,v in J['phase']}
zs=np.arange(Z0,Z1)
# arrays over [-1..wx][-1..wy]
def init(c):
    a=np.zeros((wx+2,wy+2,nz),int)
    if c is not None: S=set(map(tuple,J['contents'][c]))
    for x in range(wx):
        for y in range(wy):
            for i,z in enumerate(zs):
                z=int(z)
                a[x+1,y+1,i]= ((x,y,z) in S) if (c is not None and 0<=z<h) else ((x,y,z%4) in med)
    for (x,y),p in ph.items(): a[x+1,y+1]=p^(zs%2)
    return a
X,Y,ZZ=np.meshgrid(np.arange(-1,wx+1),np.arange(-1,wy+1),zs,indexing='ij')
wall=np.zeros((wx+2,wy+2,1),bool)
for (x,y) in ph: wall[x+1,y+1]=True
ins=(X>=0)&(X<wx)&(Y>=0)&(Y<wy)
def step(a,t):
    n=np.zeros_like(a)
    n[1:]+=a[:-1]; n[:-1]+=a[1:]; n[:,1:]+=a[:,:-1]; n[:,:-1]+=a[:,1:]
    n+=np.roll(a,1,2)+np.roll(a,-1,2)
    up=(X+Y+ZZ+t+o)%2==1
    fl=up&((ins&(n>=2)&(n<=4))|wall)
    return a^fl
def run(a,t0,k,tr=True):
    out=[a]
    for t in range(t0,t0+k): a=step(a,t); out.append(a)
    return out
T=52
A=[run(init(c),0,T+8) for c in(0,1)]
# end-boundaries: wrap (medium period 4 and nz%4)
assert nz%4==h%4
trim=slice(8,-8)
for c in(0,1): print('return',c,all((A[c][t][...,8+T:-8-T]==A[c][t+4][...,8+T:-8-T]).all() for t in range(4)))
U=set()
for t in range(4):
    d=np.argwhere((A[0][t]!=A[1][t]))
    U|={(int(x)-1,int(y)-1,int(z)+Z0) for x,y,z in d if ins[x,y,z] and Z0+70<z+Z0<Z1-70}
print('U',len(U),'store',len(J['store']))
stats={}
last=0;prot={}
mask=np.zeros(A[0][0].shape,bool)
for (x,y,z) in U: mask[x+1,y+1,z-Z0]=True
for u in sorted(U):
  for c in(0,1):
    ok=0
    for t0 in range(4):
        a=A[c][t0].copy(); a[u[0]+1,u[1]+1,u[2]-Z0]^=1
        tr=run(a,t0,T-t0)
        L=max([t0+k for k,b in enumerate(tr) if ((b!=A[c][t0+k])&mask).any()],default=0)
        d=(tr[-1]!=A[c][T]); d[...,:8]=0
        zz=sorted(set((np.argwhere(d)[:,2]+Z0).tolist()))
        d4=(tr[-5]!=A[c][T-4])
        up=np.roll(d4[...,h:],4,2); 
        mid=[z for z in zz if -4<=z<h+4]
        good=not mid and d.sum()==4
        ok+=good
        if u in set(map(tuple,J['store'])): last=max(last,L); assert good or 1
    prot[u,c]=ok
st=set(map(tuple,J['store']))
print('store ok',all(prot[u,c]==4 for u in st for c in(0,1)),'last wrong tick',last)
print('ends', {u:(prot[u,0],prot[u,1]) for u in sorted(U-st)})
