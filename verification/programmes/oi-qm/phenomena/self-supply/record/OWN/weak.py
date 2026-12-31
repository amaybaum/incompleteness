"""Own check of the row device (many values, weak signals): raw rule at tick 1 on the relevant cells of Z^3; own decoder; two disjoint sets of cells."""
import numpy as np
rng=np.random.default_rng(5); q=1001; m=q//2; N=354; L=2*N+4; s=q//7
def one(rule):
    # row cells x=-L..L ; newer slot unknown (uniform), older slot known = m ; the four side neighbours of a row cell have newer slot m
    new=rng.integers(0,q,2*L+1); old=np.full(2*L+1,m); c,p=rng.integers(-s,s+1,2); new[L]=(m+c)%q; old[L]=(m+p)%q
    y=np.zeros(2*L+1); 
    for i in range(1,2*L):
        S=int(new[i-1]+new[i+1]+4*m); r=(S+1)//3 if rule=='round' else S       # additive control: no division
        v=(r-int(old[i]))%q
        ref=((6*m+1)//3-m)%q if rule=='round' else (6*m-m)%q
        d=(v-ref)%q; y[i]=d-q if d>q//2 else d
    g=3 if rule=='round' else 1
    def tail(first,sgn):                      # estimate the newer slot (deviation) of the cell next to `first`, going outwards
        z=0; est=[]
        for n in range(N):
            z+=(-1)**n*g*y[first+sgn*2*n]; est.append(z)
        return np.mean(est)
    odd=(tail(L+1,1)+tail(L-1,-1))/2          # odd cells only -> c
    v1,v2=tail(L+2,1),tail(L-2,-1)            # even cells only -> neighbours of S
    return c,p,odd,(v1+v2)/g-y[L]
for rule in('round','add'):
    a=np.array([one(rule) for _ in range(300)]); ec,ep=np.sqrt(((a[:,0]-a[:,2])**2).mean()),np.sqrt(((a[:,1]-a[:,3])**2).mean())
    print(rule,'q',q,'signal sd %.0f'%a[:,0].std(),'error of c %.1f'%ec,'error of p %.1f'%ep)
