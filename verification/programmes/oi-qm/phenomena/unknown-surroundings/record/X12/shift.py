import numpy as np, collections
from count import sim,R
W=420;D=60
def end(m):
    o=np.zeros(2*W+1,int);n=o.copy();o[W]=1;n[W]=n[W+1]=1
    for s,h in m:(n if s else o)[W+h]^=1
    a,b=sim(o,n,300)[0]; return [q-W for q in range(W-40,W+41) if (tuple(a[q-5:q+6]),tuple(b[q-5:q+6])) in R]
c={s:[end([(s,h)]) for h in range(-14,15) if abs(h)>5] for s in(0,1)}
print('one wrong cell on slice s at height -14..-6, 6..14: final place of E');print(c)
