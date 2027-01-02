"""device 3 (one known cell): which known cell, value, waiting time and source place work; how the result is reached"""
from raw3d import *
layer=[(-1,y,z) for y in range(3) for z in range(2)]
res=[]
for S in((-1,1,0),(-1,0,0)):
  for r in itertools.product((0,),range(3),range(2)):
    for v in itertools.product((0,1),repeat=2):
      ws=[]
      for T0 in range(0,37):
        cells,W0,h=run((1,3,2),S,{(r,0):v[0],(r,1):v[1]},T0,2)
        box=layer+cells
        for T in (1,2):
          if any(determines(h,T,A) and determines(h,T,[q for q in box if q not in A]) for m in(1,2,3) for A in itertools.combinations(box,m)): ws.append((T0,T))
      if ws: print('source',S,'known cell',r,'value',v,'works for (waiting,T):',ws,flush=True)
