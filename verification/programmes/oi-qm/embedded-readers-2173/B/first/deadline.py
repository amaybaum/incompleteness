"""Fixed terminal deadline. Screen the physical assembly separately from the lookup."""
from pulse import offers, launch, controls, K, val, step, raw, menu, locations
from itertools import combinations
import numpy as np

targets=[q for q in locations if sum(map(abs,q)) <= 4]


def records():
    h=launch('K',43)
    controls('K',h)
    cmd=offers()+[(99,0,0,0,0)]
    a,b=(np.repeat(h[t][None,...],len(cmd),axis=0) for t in (1,2))
    a,b=step(b,a),a
    a,b=step(b,a),a
    for t in range(1,42):
        a,b=b,raw(a,b,cmd,t)
        keep=np.all(val(b,K)==val(h[t],K),axis=1)
        a,b=a[keep],b[keep]
        cmd=[c for z,c in zip(keep,cmd) if z]
        if t in menu['K'][1]:
            yield t,cmd,a,b


def project(t,cmd,a,b):
    # Crop the checked launch around K. Distance 4 + (51-29) = 26.
    m=28
    i,j,w=K
    V=(2,2)+a.shape[:-1]+(2*m+1,)
    a,b=(np.broadcast_to(np.roll(x,(-i,-j),(-3,-2))[...,np.arange(w-m,w+m+1)%128],
                         V).copy() for x in (a,b))
    b[:,:,:,:,0,0,m]=np.array([3,4])[None,:,None,None]
    for u in range(t+1,52):
        a,b=b,step(a,b)
        b[1,:,:,:,0,0,m]=3
        if u>=42:
            sites=[q for q in targets if (sum(q)+u-t)%2==0]
            i,j,k=np.array(sites).T
            z=b[...,i,j,k+m].transpose(2,1,0,3,4).reshape((len(cmd),2,8,-1))
            yield u,sites,z


def solve(z,sites,pair,clamp):
    obs=z if clamp else z[:,:,:4]
    same=(obs[:,0,:,None,:]==obs[:,1,None,:,:])
    masks=np.sum(same.reshape((len(obs),-1,len(sites))).astype(np.uint64)
                 <<np.arange(same.shape[1]**2,dtype=np.uint64)[None,:,None],axis=1,dtype=np.uint64)
    if not pair:
        rows,cols=np.where(masks==0)
        return [(int(r),(sites[j],)) for r,j in zip(rows,cols)]
    cols=np.array(list(combinations(range(len(sites)),2)))
    rows,k=np.where((masks[:,cols[:,0]]&masks[:,cols[:,1]])==0)
    return [(int(r),tuple(sites[j] for j in cols[jj])) for r,jj in zip(rows,k)]


if __name__=='__main__':
    table={}
    for t,cmd,a,b in records():
        for u,sites,z in project(t,cmd,a,b):
            for pair in (False,True):
                for clamp in (False,True):
                    hits=solve(z,sites,pair,clamp)
                    print('tick',t,u,int(pair),int(clamp),
                          'sources',len(set(r for r,q in hits)),
                          'passive',sum(cmd[r][0]==99 for r,q in hits),
                          'offers',len(cmd),'addresses',len(sites)*(len(sites)-1)//2 if pair else len(sites),
                          'hits',len(hits))
                    for r,q in hits:
                        table.setdefault((pair,clamp,u,q),{}).setdefault(t,[]).append(cmd[r])
    for pair in (False,True):
        for clamp in (False,True):
            good=[]
            for (x,y,u,q),rows in table.items():
                if len(rows)<3 or x!=pair or y!=clamp:
                    continue
                for T in (5,6,None):
                    cand=[[c for c in commands if T is None or c[0]==T]
                          for commands in rows.values()]
                    if all(cand):
                        good.append((T is None,u,q,tuple(min(c) for c in cand)))
                        break
            print('common',pair,clamp,len(good))
            for z in sorted(good)[:3]:
                print('example',z)
