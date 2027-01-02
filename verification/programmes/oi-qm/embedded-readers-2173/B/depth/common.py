"""A setting-independent code under replacement even across settings."""
from blank import stationary, prepare, plans
from expand import two
from axial import *


def universal(h,t,one,zero):
    sites,m,y,z,gap,onward=data(h,t,n)
    peers,other,current,delta=onward(p)
    width=8
    for r in range(8):
        width=np.minimum(width,1+((delta+r)%8).max(axis=(1,2)))
    valid=[]
    yes,no=(one,zero) if t!=29 else (zero,one)
    shiftmask=[(s,mask) for z0,mask in allowed(yes,no) if z0==0 for s in range(8)]
    for shift,mask in shiftmask:
        a=((y<<shift)|(y>>(8-shift)))&255
        b=((z<<shift)|(z>>(8-shift)))&255
        if not mask.any():
            continue
        feasible=((a&yes)==a)&((b&no)==b)&(width<=mask.sum())
        for k in np.where(feasible)[0]:
            valid.append((cost[k],int(k),shift,mask))
    print('query',t,one,zero,'candidates',len(valid))
    for _,k,s,mask in sorted(valid,key=lambda u:u[:3])[:12]:
        raw=other[k,:,:,0]
        H=(1+((raw+adjustments[order,:,None])%8).sum(axis=1)-3*current[k])%24
        for r in (0,1,7,2,6,3,5,4):
            ok=np.where(mask[(H+3*r)%24].all(axis=1))[0]
            if ok.size:
                j=int(ok[0])
                a,b=entries[k],adjustments[order[j]]
                print('shifts',tuple(map(int,a)),s,tuple(map(int,b)),r)
                print('memory',m[k].T.tolist(),'H',list(map(int,H[j])))
                return True
    return False


if __name__=='__main__':
    h=stationary()
    for t,jobs in [(29,[(),((26,(0,1,-3),1),)]),(33,plans(h,33)),(41,two(h,41))]:
        for i,pre in enumerate(jobs[:2]):
            base=prepare(h,t,pre)
            if universal(base,t,3,192):
                print('plan',i)
                break
