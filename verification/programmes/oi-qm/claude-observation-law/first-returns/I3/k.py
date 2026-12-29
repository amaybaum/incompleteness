import numpy as np,itertools
from d import st
rng=np.random.default_rng(31)
PO=((1,0,0,-1),(3,0,0,1),(0,1,1,-1),(2,1,1,1))
def put(a,q,v=1):
    for port,dx,dy,s in PO:a[port,q[0]+dx,q[1]+dy]+=s*v
def ok(a,q): return all(a[port,q[0]+dx,q[1]+dy]==s for port,dx,dy,s in PO)
# S5 deterministic, vacuum
def run(rings,probes,T,L=64):
    a=np.zeros((4,L,L),int)
    for q in rings: put(a,q)
    for (port,x,y) in probes: a[port,x,y]+=1
    for t in range(T): a=st(a,2)
    return a
A=(32,32);T=40;sols=[];neut=0;tot=0
cmd=(0,22,32)                       # unit moving +x on row 32, 10 cells away, even parity
for late in(20,21):                 # reading unit arrives later along a column or row
  for port,x,y in((2,32,32-late),(2,33,32-late),(3,32,32+late),(3,33,32+late),(0,32-late,33),(1,33+late,33),(0,32-late,32),(1,33+late,32)):
    for B in [(32+s*r,32+o) for s in(1,-1) for r in(6,7,8,9) for o in(0,1,-1)]+[(32+o,32+s*r) for s in(1,-1) for r in(6,7,8,9) for o in(0,1,-1)]:
      f={}
      for useA in(1,0):
        R=[A,B] if useA else [B]
        f[useA]=[ok(run(R,([cmd] if c else [])+[(port,x,y)],T),B) for c in(0,1)]
      tot+=1
      if f[1][0]!=f[1][1] and f[0][0]==f[0][1]:sols.append((late,(port,x,y),B,'B kept for c=0,1:',f[1],'without A',f[0]))
print('S5 geometries',tot,'causal use found',len(sols));[print(s) for s in sols[:6]]
# S4
L=448;D=20;T=28
for n,rep in((.01,14),(.001,14),(0,1)):
    r={0:[0,0],1:[0,0]}
    for _ in range(rep):
        u=rng.random((4,L,L));g=np.where(u<n/2,1,np.where(u<n,-1,0))
        pts=[(i+24,j) for i in range(4,L-40,56) for j in range(4,L-10,56)]
        for c in(0,1):
            a=g.copy()
            for q in pts:
                for port,dx,dy,s in PO:a[port,q[0]+dx,q[1]+dy]=s
                if c:a[0,q[0]-D,q[1]]=1
            for t in range(T):a=st(a,2)
            r[c][0]+=len(pts);r[c][1]+=sum(not ok(a,q) for q in pts)
    p=[r[c][1]/r[c][0] for c in(0,1)];h=lambda x:0 if x in(0,1) else -x*np.log2(x)-(1-x)*np.log2(1-x)
    pr=[1-np.exp(-4*n*T),1-(1-np.exp(-1.5*n*D))*np.exp(-4*n*T)]
    print('S4 n',n,'trials',r[0][0],'P(gone|0) %.3f P(gone|1) %.3f'%tuple(p),'pred %.3f %.3f'%tuple(pr),'bits %.3f'%(h(sum(p)/2)-(h(p[0])+h(p[1]))/2))
