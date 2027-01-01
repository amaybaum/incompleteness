"""Front first reply, exact active components only."""
from alternatives import sites, ix, step, O
from itertools import product
import numpy as np
c=(0,0,-1)
commands=np.array(list(product(range(2),repeat=4))).T
h,x,y,r=commands
target=np.where(r,y,x)+3
for t,ninactive in [(4,44),(5,85)]:
    mutants=list(product(sites[t],range(1,8)))
    stock=[np.full((len(mutants),16,len(sites[i])),3,dtype=np.int16) for i in range(6)]
    stock[4][...,ix(4,(0,0,-4))]+=2
    stock[5][...,ix(5,c)]+=h
    for a in (-1,1):
        stock[5][...,ix(5,(a,0,-2))]-=1
    for row,(q,d) in enumerate(mutants):
        stock[t][row,:,ix(t,q)]=(stock[t][row,:,ix(t,q)]+d)%8
    old,now=stock[4],stock[5]
    for radius in range(4,-1,-1):
        old,now=now,step(radius,old,now)
        if radius==4:
            now[...,ix(4,(-2,0,0))]-=x
            now[...,ix(4,(0,-2,0))]-=y
        elif radius==2:
            now[...,ix(2,(-1,0,-1))]+=1-r
            now[...,ix(2,(0,-1,-1))]+=r
        now%=8
        if radius:
            old=old[..., [ix(radius+1,q) for q in sites[radius-1]]]
    out=now[...,ix(0,O)]
    good=out==target
    perfect=good.all(axis=1).sum()
    invalid=((out!=3)&(out!=4)).sum()
    allsettings=(perfect+7*ninactive,good.sum()+7*16*ninactive,invalid)
    print('radius',t,'active',perfect,'of',len(mutants),'all',list(map(int,allsettings)))
    assert allsettings==((543,12078,66) if t==4 else (1168,23063,224))
