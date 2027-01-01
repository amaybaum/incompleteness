"""Search a bounded set of legal equal-load alternatives for a compulsory sensor."""
from itertools import product, combinations
import sys
import numpy as np
O = (0,0,0)
X,Y,Z,W=(1,0,0),(-1,0,0),(0,1,0),(0,0,1)
H,S,U,V,L,G,F=(0,1,1),(0,2,0),(0,3,0),(0,2,-1),(7,5,3),(7,5,4),(7,5,5)
dirs=(X,Y,Z,(0,-1,0),W,(0,0,-1))
def shell(r):
    return [q for q in product(range(-r,r+1), repeat=3)
            if (d:=sum(map(abs,q)))<=r and (r-d)%2==0]
sites=[shell(i) for i in range(6)]
def ix(r,x):
    return sites[r].index(x)
mat=[np.array([[ix(r+1,tuple(i+j for i,j in zip(u,d))) for d in dirs] for u in sites[r]]) for r in range(5)]
def step(r,old,cur):
    # raw digits
    total=sum(cur[..., j] for j in mat[r].T)
    return ((1+total)//3-old)%8
select=np.array([4,2])
def test(pieces):
    n=len(pieces)
    first=np.full((n,2,2,len(sites[5])),3,dtype=np.int16)
    minus=np.full((n,2,2,len(sites[4])),3,dtype=np.int16)
    first[:,1,:,ix(5,Z)]-=1
    minus[:,:,1,ix(4,S)]-=1
    for i,(h,abc) in enumerate(pieces):
        minus[i,:,:,ix(4,h)]-=1
        for q in abc:
            if q in sites[5]:
                first[i,:,:,ix(5,q)]+=1
    rec=step(4,minus,first)
    neutral=(rec[...,ix(4,S)]==np.array([3,4])).all(axis=(1,2))
    # Does ANY renewed digit show the defect before the marker?
    hidden=(rec[:,0,:,:]==rec[:,1,:,:]).all(axis=(1,2))
    bare=step(3,first[..., [ix(5,q) for q in sites[3]]],rec)
    center=[ix(4,q) for q in sites[2]]
    border=[ix(3,q) for q in sites[1]]
    hit=neutral.copy()
    for x,y in product((0,1),repeat=2):
        fresh=bare.copy()
        fresh[...,ix(3,X)]=(fresh[...,ix(3,X)]-x)%8
        fresh[...,ix(3,Y)]=(fresh[...,ix(3,Y)]-y)%8
        v=step(2,rec[...,center],fresh)
        w=step(1,fresh[...,border],v)
        c=v[...,ix(2,O)]
        total=w.sum(axis=-1)
        for q,d in [(X,x),(Y,y)]:
            ans=((total+5-8*(w[...,ix(1,q)]>=4))//3-c)%8
            hit &= (ans==select[d]).all(axis=(1,2))
    for veto in ((True,False) if '--allow-other-records' in sys.argv else (True,)):
        mask=hit&hidden if veto else hit
        idx=np.flatnonzero(mask)
        if len(idx):
            i=idx[0]
            print('success',pieces[i],'all first currents independent',hidden[i],
                'z at launch',bare[i,:,:,ix(3,Z)].tolist(),'of',len(idx),'in',n)
            return True
    return False
if __name__=='__main__':
    candidates=[q for q in sites[3] if q!=Z]+[F,L]
    for h in [H]+[q for q in sites[2] if q not in (H,S)]:
        pieces=[(h,abc) for abc in combinations(candidates,3)]
        if test(pieces):
            break
    else:
        print('bounded layout test gives no perfect support')
