# O3: a single wrong cell in front of a fresh signal on its way down (same column): is bit 1 lost?  predicted number of such cells T(T+1)/2 per signal
from w import *
def lost(j,nm,N=300,n=5,seed=3):
    KK=dict(NX=12,NY=32,NW=9,o=(7,28,140));rng=np.random.default_rng(seed)
    _,_,(X,Y),v=[f for f in fresh(n) if f[0]==j and f[1]==nm][0];m=[f for f in FRESH if f[0]==nm][0][2];T=26*j+m
    cells=[(t,v-t-d) for t in range(T) for d in range(0,2*(T-t),2)];pick=rng.choice(len(cells),min(N,len(cells)),replace=False);bad=0
    c,r,Te=carrier(n)
    for i in pick:
        t,z=cells[i];w=world(1,n,**KK).run(t);w.flip((X,Y,z));bad+=not w.run(Te-t).has(c,r)
    return T,len(cells),bad/len(pick)
if __name__=='__main__':
    for nm in[f[0] for f in FRESH]:print(nm,[lost(j,nm) for j in(1,3)])
