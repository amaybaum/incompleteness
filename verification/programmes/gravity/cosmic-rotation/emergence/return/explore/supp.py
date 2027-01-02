from cube import *
A3=np.load('A3.npy')
for a,b in [((bits(e,4),o),(bits(15-e,4),o)) for e in range(8) for o in (0,15)]:
    ia=sum(x<<i for i,x in enumerate(a[0]))*16+a[1]; ib=sum(x<<i for i,x in enumerate(b[0]))*16+b[1]
    p,q=A3[ia],A3[ib]
    print(a,b,'TV',.5*abs(p-q).sum(),'zeros',(p==0).sum(),(q==0).sum(),'only A',((q==0)&(p>0)).sum(),'only B',((p==0)&(q>0)).sum(), 'max ratio',(p/np.maximum(q,1e-30)).max())
