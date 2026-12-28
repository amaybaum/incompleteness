# carried residue: heating per wave against 2-2cos w, shell by shell (rough start, no plane wave)
import numpy as np
L=32;T=200;rng=np.random.default_rng(8);nb=lambda x:sum(np.roll(x,d,a) for d in(1,-1) for a in range(3))
f=2*np.pi*np.fft.fftfreq(L);Q=np.meshgrid(f,f,f,indexing='ij');cs=sum(np.cos(q) for q in Q)/3;w=2-2*cs
ed=[1e-9,.03,.06,.12,.3,.8,2,3,4.01]
def mode(x,y):
    a,b=np.fft.fftn(x)/L**1.5,np.fft.fftn(y)/L**1.5;return abs(a)**2+abs(b)**2-2*cs*(a*b.conj()).real
out=[]
for carry in(0,1):
    g=0
    for rep in range(4):
        x=rng.integers(-8,9,(L,)*3);y=rng.integers(-8,9,(L,)*3);r=rng.integers(0,3,(L,)*3);m0=mode(x,y)
        for t in range(T):
            S=nb(x)+(r if carry else 1);x,y,r=S//3-y,x,S%3
        g=g+(mode(x,y)-m0)/T/4
    out.append(g)
    print('carry',carry,'heating per cell and tick',round(g.mean(),4))
for a,b in zip(ed,ed[1:]):
    s=(w>=a)&(w<b);print(f"2-2cos w {w[s].mean():.4f} waves {s.sum():6d}: without {out[0][s].mean():+.4f} with {out[1][s].mean():+.5f}  predicted {2/27*w[s].mean():.5f}")
