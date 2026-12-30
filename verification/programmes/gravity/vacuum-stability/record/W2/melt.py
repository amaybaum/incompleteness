import numpy as np
from raw import f,bg
n=64; sh=(n,n,n)
def fl(t,sh): return np.zeros(sh,int)
for p in (0.0003,0.001,0.002,0.005,0.01):
    out=[]
    for b in (fl,bg):
        g=np.random.default_rng(1); a,c=b(-1,sh)^(g.random(sh)<p),b(0,sh)^(g.random(sh)<p); r=[]
        for t in range(1,401):
            a,c=f(a,c)
            if t in(20,50,100,200,400): r.append(round(float((c!=b(t,sh)).mean()),4))
        out.append(r)
    print(p,'flat',out[0],'striped',out[1],flush=True)
