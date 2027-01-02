# their three-cause world for 2+1/sqrt2 and my construction for 2.3003, written as tables for check.py
import numpy as np
from itertools import product
o=list(product((1,-1),repeat=3)); r=.5-2**.5/4; w=1-r
def Q(d): return np.array([d.get((int(a!=x),int(a!=p)),0)/2 for a,x,p in o])
def G(k): return np.array([k[(int(x!=p),int(y!=q))] for x,p,y,q in product((1,-1),repeat=4)],float)
A=lambda a,b,c,d:{(0,0):a,(0,1):b,(1,0):c,(1,1):d}
L=[(.5,{(0,0):w,(1,0):r},{(0,1):w,(1,1):r},A(1,1,1,1)),(.25,{(0,0):.5,(1,1):.5},{(0,1):1},A(-1,-1,-1,1)),(.25,{(0,0):1},{(0,1):.5,(1,0):.5},A(1,-1,-1,-1))]
np.save("their.npy",np.array([np.r_[m,Q(a),Q(b),G(k)] for m,a,b,k in L]))
t=.3460145; n=t/(1+t); d=1/(1+t); g=(1+t*t)/(1+t)**2; W=1/(1+t*t)
def T(X,P): return Q({(i,j):(1+(-1)**i*X)*(1+(-1)**j*P)/4 for i in(0,1) for j in (0,1)})
R=[]
for M,D,ww in ((1,0,W),(0,1,1-W)):
    for dd in (d,-d): R.append(np.r_[ww/2,T(M+D,dd+n),T(M-D,dd-n),G(A(g,-g,-g,g))])
np.save("fixed.npy",np.array(R))
