"""Two-step independent detector at one fixed pair of axial positions."""
from sparse import *
from material import word
from action import allowed

n=(1,3,-2)
p=(1,3,-1)
adjustments=np.array(list(product(range(8),repeat=5)),dtype=np.int16)
cost=(adjustments!=0).sum(axis=1)*100+np.minimum(adjustments,8-adjustments).sum(axis=1)
order=np.argsort(cost,kind='stable')


def solve(base,t):
    sites,m,y,z,gap,onward=data(base,t,n)
    peers,other,current,delta=onward(p)
    assert (other[:,:,:,0]==other[:,:,:,1]).all()
    assert (delta[:,:,0]==delta[:,:,1]).all()
    width=8
    for r in range(8):
        width=np.minimum(width,1+((delta+r)%8).max(axis=(1,2)))
    ids=[k for k in order if width[k]<=gap[k]]
    print(t,'candidate count',len(ids))
    for k in ids:
        raw=other[k,:,:,0]
        H=(1+((raw+adjustments[order,:,None])%8).sum(axis=1)-3*current[k])%24
        for s,mask in allowed(int(y[k]),int(z[k])):
            for r in (0,1,7,2,6,3,5,4):
                ok=np.where(mask[(H+3*r)%24].all(axis=1))[0]
                if ok.size:
                    j=int(ok[0])
                    a,b=entries[k],adjustments[order[j]]
                    print(' shifts',tuple(map(int,a)),s,tuple(map(int,b)),r)
                    print(' addresses',sites,n,peers,p)
                    print(' memory',m[k].T.tolist(),'H',list(map(int,H[j])))
                    return a,s,b,r
    print('no two-step shift')


if __name__=='__main__':
    base=stationary()
    for t in expected:
        solve(base,t)
