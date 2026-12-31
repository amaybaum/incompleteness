from raw3d import *
from collections import Counter
S=(-1,1,0)
k={((0,0,0),0):1,((0,0,0),1):1}
cells,W0,h=run((1,3,2),S,k,11,2)
n=len(W0[0]);print(n)
for r in cells: print('tick0',r,np.bincount(2*W0[0][at(r)]+W0[1][at(r)],minlength=4))
layer=[(-1,y,z) for y in range(3) for z in range(2)]
P1=[(-1,0,0),(-1,1,1)];P2=[r for r in layer+cells if r not in P1]
print(determines(h,2,P1),determines(h,2,P2),determines(h,2,[r for r in layer if r not in P1]),determines(h,2,cells),determines(h,2,[S]+cells))
for A in (P1,):
    for s in h:
        c=Counter()
        for i in range(n): c[tuple((int(h[s][2][0][at(r)][i]),int(h[s][2][1][at(r)][i])) for r in A)]+=1
        print(s,dict(c))
import itertools
for m in range(1,5):
    L=[A for A in itertools.combinations(layer+cells,m) if determines(h,2,A)]
    print(m,len(L),L[:12])
    if m==3:break
