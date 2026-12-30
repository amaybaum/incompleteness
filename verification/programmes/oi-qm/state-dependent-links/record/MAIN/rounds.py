"""OBST's test on the world with the noisy region: three rounds through the same link, combined as in its T5; and one blank cell beside the well site."""
import sys; sys.path.insert(0,'MAIN'); sys.dont_write_bytecode=True
from well import *
def go(a,e,blank,n):
    pass
res={k:0 for k in('answer 1 + answer 3','answer 1 + 3 + six neighbours between','blank neighbour next tick')}; n=80
for i in range(n):
    a=int(rng.integers(2)); A,B,l,s,f=run(a,1,.9,rng); o1,x1=f              # x1 = tick T+1
    o,x=o1,x1; o,x=fwd(o,x); w3=int(x[W])                                    # well site at tick T+2 = six neighbours at T+1 + l
    res['answer 1 + answer 3']+=(B^w3)==a
    res['answer 1 + 3 + six neighbours between']+=(B^w3^int(nb(x1)[W]))==a
    # neighbour cell j of W kept clean until tick T: old digit 0, its other five neighbours 0 (someone cleared the place)
    j=add(W,(1,0,0)); o2,x2=start(a,1); p=.05
    N1=((rng.random(o2.shape)<p)&ball).astype(np.uint8); N2=((rng.random(o2.shape)<p)&ball).astype(np.uint8); o2^=N1; x2^=N2
    for _ in range(T-1): o2,x2=fwd(o2,x2)
    o2[j]=0
    for ax in range(3):
        for q in(1,-1):
            d=[0,0,0]; d[ax]=q; c=add(j,d)
            if c!=W: x2[c]=0
    o3,x3=fwd(o2,x2); res['blank neighbour next tick']+=(int(x3[OB])^int(x3[j]))==a
for k,v in res.items(): print(f'{k:42}{v/n:.3f}')
