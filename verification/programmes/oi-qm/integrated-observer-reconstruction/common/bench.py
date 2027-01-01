"""Raw periodic lattice. One command polarity changes, then a third use.
No earlier packets or affine shortcuts in this replay."""
from itertools import product
import json
import numpy as np
BIT=(0,1)
ROWS=list(product(BIT,repeat=5))
def tick(a,b):
    neighbour=sum(np.roll(b,d,axis) for d in (-1,1) for axis in (1,2,3))
    return ((neighbour+1)//3 - a)%8

def station(c,o,t,u,v,s,diagnose=False):
    def drive(z,m):
        for j in range(4):
            h=m*(-1)**j
            if t==0 and diagnose and (z,j)==(2,0): h=-h
            ix=(slice(None),-j%4,j,(o+z)%c.shape[-1])
            c[ix]=(c[ix]+h)%8
    for a,bit in ((-3,u),(3,v)):
        if t==-4:drive(a-1,1);drive(a+1,1)
        if t==-3:drive(a,1-bit)
        if t==0:drive(a-1,s);drive(a+1,-s)

def run():
    r,u,v,b0,b1=np.asarray(ROWS,dtype=np.int16).T
    history=ordinary=probe=0
    for x,y in product(range(3),BIT):
        a=np.full((len(r),4,4,256),3,dtype=np.int16)
        b=a.copy()
        for t in range(-52,5):
            station(b,0,t+48,r,r,1)
            station(b,0,t,u,v,1 if x!=1 else -1,x==2)
            station(b,128,t,b0,b1,1-2*y)
            if t in (-44,-8,4):
                assert np.array_equal(b[:,0,0,(t+44)//3],4-r)
            if t==4:
                left,right=b[:,0,0,0],b[:,0,0,128]
                assert np.array_equal(right,4-(b0 if y==0 else b1))
                assert np.array_equal(left,4-[u,v,u|(1-v)][x])
                history+=len(r)
                if x==2:probe+=len(r)
                else:ordinary+=len(r)
            a,b=b,tick(a,b)
    return dict(all_joint=history,ordinary=ordinary,probe=probe,
                latch_times=[-44,-8,4],latch_positions=[0,12,16])

def later():
    # Two visits on an otherwise blank lattice. First command is the extra probe.
    u,v,d,e,req=np.array(list(product(BIT,repeat=5)),dtype=np.int16).T
    results={}
    for flip in [False,True]:
        a=np.full((len(u),4,4,256),3,dtype=np.int16)
        b=a.copy()
        for t in range(-52,5):
            station(b,0,t+48,u,v,1,flip)
            station(b,0,t,d,e,1-2*req)
            if t==-44:
                assert np.array_equal(b[:,0,0,0],4-((u|(1-v)) if flip else u))
            if t==-5:
                q=np.arange(-7,8)
                quiet=np.all((b[:,:,:,q]==3)&(a[:,:,:,q]==3),axis=(1,2,3))
            if t==4:
                h=b[:,0,0,0]==(4-np.where(req,e,d))
                results['probe' if flip else 'ordinary']=dict(quiet=int(quiet.sum()),
                    recovered=int(h.sum()),by_prior=h.reshape(4,8).sum(axis=1).tolist(),denominator=32)
            a,b=b,tick(a,b)
    assert results['ordinary']['recovered']==32
    return results

if __name__=='__main__':
    print(json.dumps(dict(geometry=run(),next=later()),sort_keys=True))