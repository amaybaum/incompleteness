import json,sys
import numpy as np
f=sys.argv[1]; J=json.load(open(f)); wx,wy,o,h=J['wx'],J['wy'],J['o'],J['h']
M=100; Z0=-M*2; Z1=h+M*2; Z0-=Z0%4; nz=Z1-Z0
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
mask=np.zeros(A[0][0].shape,bool); mm=mask.copy()
st=set(map(tuple,J['store']))
for (x,y,z) in U: mask[x+1,y+1,z-Z0]=True
for (x,y,z) in st: mm[x+1,y+1,z-Z0]=True
lu=lm=0
for (x,y,z) in st:
  for c in(0,1):
    for t0 in range(4):
      a=A[c][t0].copy(); a[x+1,y+1,z-Z0]^=1
      for k,b in enumerate(run(a,t0,T-t0)):
        t=t0+k
        if t%4==0 and t>0:
          e=b!=A[c][t]
          if (e&mask).any(): lu=max(lu,t//4)
          if (e&mm).any(): lm=max(lm,t//4)
print('last wrong round end: all value cells',lu,'middle only',lm)
if len(st)==5:
  r={}
  c0=10
  for x in range(3):
    for y in range(2):
      for z in range(c0,c0+4):
        for c in(0,1):
          for t0 in range(4):
            a=A[c][t0].copy(); a[x+1,y+1,z-Z0]^=1
            tr=run(a,t0,T-t0)
            wm=wu=0
            for t in range(T-12,T+1):
              e=tr[t-t0]!=A[c][t]
              wm|=(e&mm).any(); wu|=(e&mask).any()
            k='middle value' if (x,y,z) in st else 'same col' if (x,y)==(1,0) else 'side'
            r[k,bool(wm),bool(wu)]=r.get((k,bool(wm),bool(wu)),0)+1
  print('(kind, middle wrong late, any value cell wrong late)',r)
