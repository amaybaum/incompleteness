import numpy as np
# XOR rule: flip at the origin; is it still visible at the origin? and trace terms of U^T
for d,N in((1,128),(2,128),(3,40)):
    n=2*N+3;a=np.zeros((n,)*d,bool);b=a.copy();o=(N+1,)*d;b[o]=1;vis=[];mn=[]
    a2=np.zeros_like(a);  # trace L_T: L_0=0 (2), L_1=p
    def sh(b):
        c=np.zeros_like(b)
        for ax in range(d):
            u=[slice(None)]*d;v=u.copy();u[ax]=slice(1,None);v[ax]=slice(None,-1)
            c[tuple(u)]^=b[tuple(v)];c[tuple(v)]^=b[tuple(u)]
        return c
    L0=np.zeros_like(b);L1=sh(b);tr=[]
    for t in range(1,N+1):
        a,b=b,a^sh(b);vis.append(bool(b[o]));tr.append(int(L1.sum()));L0,L1=L1,L0^sh(L1)
    print(d,'flip seen at origin at every even tick, no odd tick:',all(v==((k+1)%2==0) for k,v in enumerate(vis)),'fewest trace terms',min(tr),'at T=',tr.index(min(tr))+1)
