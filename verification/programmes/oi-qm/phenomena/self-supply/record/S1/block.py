# raw rule in 3-D: stripes only inside a finite block of columns, zeros outside. how long does the reader work?
import numpy as np
def raw(a,b):
    S=sum(np.roll(b,s,ax) for ax in range(3) for s in(1,-1));return ((S+1)//3-a)%2
def run(H,T,N,inside_z=None):
    ax=np.arange(N)-N//2;x,y,z=np.meshgrid(ax,ax,ax,indexing='ij')
    ins=(abs(x)<=H)&(abs(y)<=H)&(abs(z)<=H if inside_z else True)
    bg=lambda t:((t//2+x+y)%2)
    a=bg(0)*ins;b=bg(1)*ins;c=N//2
    ra,rb=a.copy(),b.copy()
    for t in range(1,T+1):
        d=(b!=bg(t))
        # nearest wrong cell to the centre, in max norm
        r=np.maximum(np.maximum(abs(x),abs(y)),abs(z))[d].min() if d.any() else 99
        if r<=3: return t
        a,b=b,raw(a,b)
    return None
for H in (8,12,16,20): print('half width',H,'columns: first wrong cell within 3 of the centre at tick',run(H,120,2*H+24),' cube:',run(H,120,2*H+24,True))
