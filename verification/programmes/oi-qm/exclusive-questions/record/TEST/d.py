# additive rule, cubic lattice, half-known surroundings (one digit of every cell known, other random)
import numpy as np
rng=np.random.default_rng(2); L=8; c=4
def step(u,v,q): return (sum(np.roll(u,d,a) for a in range(3) for d in (1,-1))-v)%q,u
par=(np.indices((L,)*3).sum(0)-3*c)%2      # 0: same colour as record
nb=[(c+d*(a==0),c+d*(a==1),c+d*(a==2)) for a in range(3) for d in (1,-1)]
def run(q,x,p,now_known_colour):
    ku=rng0.integers(0,q,(L,)*3); kv=rng0.integers(0,q,(L,)*3)
    ru=rng.integers(0,q,(L,)*3); rv=rng.integers(0,q,(L,)*3)
    m=par==now_known_colour
    u=np.where(m,ku,ru); v=np.where(m,rv,kv); u[c,c,c]=x; v[c,c,c]=p
    out=[]
    for t in (1,2): u,v=step(u,v,q); out.append([int(u[n]) for n in nb])
    return out
for q in (2,3,6):
    for name,col,t,which in (("x-start, x at step 1",0,0,0),("x-start, p at step 2 (control)",0,1,1),("p-start, p at step 2",1,1,1),("p-start, x at step 1 (control)",1,0,0)):
        ok=[True]*6; off=[None]*6
        for tr in range(120):
            x,p=int(rng.integers(q)),int(rng.integers(q)); rng0=np.random.default_rng(7)
            o=run(q,x,p,col)[t]; val=x if which==0 else -p
            for i in range(6):
                d=(o[i]-val)%q
                if off[i] is None: off[i]=d
                ok[i]&= off[i]==d
        print("q",q,name,ok)
