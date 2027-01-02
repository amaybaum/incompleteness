"""one outgoing mover + ONE wrong cell ahead: which positions make an endless return?  slab |z|<=8 of the start at T"""
from fin import *
T=260; Z=2*T+20; zc=Z//2; c=3; res=[]
cells=[(s,x,y,z) for s in(0,1) for x in range(c-2,c+3) for y in range(c-2,c+3) for z in range(1,41) if (s+x+y+z)%2==(1+c+c)%2 ]
o=np.zeros((len(cells),7,7,Z),np.int8); n=o.copy(); n[:,c,c,zc]=1; o[:,c,c,zc-1]=1      # a single mover going up
for i,(s,x,y,z) in enumerate(cells): (n if s else o)[i,x,y,z+zc]^=1
f=classify(o,n,T); bad=[cells[i] for i in np.where(~f)[0]]
print("positions",len(cells),"endless return",len(bad)); 
from collections import Counter
print(Counter((x-c,y-c) for s,x,y,z in bad)); print([(s,z) for s,x,y,z in bad if (x-c,y-c)==(1,0)])
