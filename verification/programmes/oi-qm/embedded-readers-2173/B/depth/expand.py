"""Two independently shifted position pairs on the second ring."""
from blank import *
from itertools import combinations, product


def two(h,t):
    aa=[[(p,r),(q,s)] for p,q in combinations(rings[2],2)
        for r,s in product(degrees[1:],repeat=2)]
    new={K:val(h[t-2],K)}
    for p in rings[2]:
        extra=np.array([sum(d for q,d in x if q==p) for x in aa])[:,None]
        new[p]=(val(h[t-2],p)+extra)%8
    candidates=[]
    for j in rings[1]:
        v=1+sum(new[nbr(j,r)] for r in dirs)
        part=(v//3-val(h[t-3],j))%8
        candidates.append(part)
    prev=np.array(candidates)
    old=prev[rings[1].index(N)]
    same=(old==old[:,0,None]).all(axis=1)
    print('pairs',len(aa),'N common',int(same.sum()))
    good=[]
    ports=[j for j in rings[1] if j!=N]
    shifts=np.array(list(product(degrees,repeat=5)),dtype=np.int16)
    for i in np.where(same)[0]:
        x=prev[:,i,:]
        s0=1+x.sum(axis=0)+3-old[i]
        members=np.array([x[rings[1].index(q)] for q in ports])
        v=4+((members+shifts[:,:,None])%8).sum(axis=1)
        truth=((v//3-new[K])%8==val(h[t],K)).all(axis=1)
        for y in shifts[truth]:
            cmd=[(t-2,p,v) for p,v in aa[i]]
            cmd+= [(t-1,p,int(v)) for p,v in list(zip(ports,y))+[(N,(3-int(old[i,0]))%8)] if v]
            good.append(tuple(cmd))
    return sorted(good,key=lambda x:(len(x),sum(min(d%8,(-d)%8) for _,_,d in x),x))


if __name__=='__main__':
    h=stationary()
    a=two(h,41)
    print('X usable',len(a),a[:4])
    for start in a[:4]:
        prepare(h,41,start)
