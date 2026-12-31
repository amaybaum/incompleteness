# 3-lane majority, one use, on the full stripes: which meeting time/height?
from and2 import S2,step
import itertools
for z0 in(-30,-28,-26,-24):
  w0=2-z0; res=[]
  for x,y,w in itertools.product((0,1),repeat=3):
    a,b=set(S2[0]),set(S2[1])
    if x:b.add((0,3,z0));a.add((0,3,z0-1))
    if y:b.add((2,3,z0));a.add((2,3,z0-1))
    if w:b.add((1,4,w0));a.add((1,4,w0+1))
    f=[]
    for t in range(1,-z0+12):
        f+=[(t,r[2]) for r in b if r[:2]==(1,3)];a,b=b,step(a,b)
    res.append(((x,y,w),[q for q in f if q[1]==1]))
  print(z0,res)
