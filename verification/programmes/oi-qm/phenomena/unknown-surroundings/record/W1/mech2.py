# mechanism on stripes: close pairs (both marks in the two start slices, same half), what they leave; then one far mover arriving.
import numpy as np, collections
from pairs import go,up,step
def run(marks,sh,T,zc):
    s=[np.zeros(sh+(2*zc+1,),int) for _ in(0,1)]
    for i,x,y,z in marks: s[i][x,y,z+zc]^=1
    o,n=s; tot=[]; act=np.zeros(sh,int); mid=[]
    for t in range(2,T+1):
        o,n=n,step(o,n); tot.append(int(n.sum())+int(o.sum())); mid.append(int(n[:,:,zc-12:zc+13].sum()))
        if t>T-24: act+=n[:,:,zc-20:zc+21].sum(2)
    return tot,mid,act
pairs=[]
for dx,dy in((0,0),(1,0),(1,1),(2,0),(2,1)):
  for s0 in(0,1):
   for s1 in(0,1):
    for dz in range(-8,9):
      if (dx+dy+dz+s1-s0)%2 or (dx,dy,dz)==(0,0,0) : continue
      pairs.append(((s0,3,3,0),(s1,3+dx,3+dy,dz)))
kinds=collections.Counter(); quiet=[]; src=[]
for p in pairs:
    tot,mid,act=run(p,(8,8),120,140)
    k='source' if tot[-1]>tot[60]+4 else ('rest stays' if any(mid[-12:]) else 'all leaves'); kinds[(p[1][1]-3,p[1][2]-3,k)]+=1
    (quiet if k!='source' else src).append((p,k))
print("pairs",len(pairs)); [print("  ",k,v) for k,v in sorted(kinds.items())]
# far mover arriving at tick about 40..  at the pair (rest or wake), all nearby columns and phases
tab=collections.Counter(); ex={}
for p,k in quiet:
  if k!='rest stays': continue
  for cx in range(1,8):
    for cy in range(1,7):
      for h in range(40,48):
        if (cx+cy+h)%2: continue
        tot,mid,act=run(list(p)+up(cx,cy,-h),(9,8),170,190)
        g=tot[-1]>tot[110]+4; tab[(k,g)]+=1
        if g and k not in ex: ex[k]=(p,(cx,cy,-h),tot[60],tot[-1],np.argwhere(act>0).tolist())
  if sum(tab.values())>4000: break
print("pair + far mover (kind of pair, endless source afterwards?):",dict(tab)); print(ex)
