"""Sparse local gate synthesis under all memory exchanges."""
from itertools import product
from gate import positions, K, N, nbr, dirs, val, np, expected, stationary
from material import word
from functools import lru_cache

parents=[K]+positions
levels=(0,1,-1,2,-2,3,-3,4)


def local(h,t,cen,p,commands):
    vals=[]
    for d in dirs:
        q=nbr(p,d)
        a=val(h[t],q)
        v=np.array([a,a]) if q!=K else np.array([[3]*4,[4]*4])
        if q in parents:
            v=(v+commands[:,parents.index(q),None,None])%8
        vals.append(v)
    return ((1+sum(vals))//3-val(h[t-1],p))%8


def following(h,t,p,cmds):
    x=val(h[t],p)
    shifts=cmds[:,parents.index(p)] if p in parents else np.zeros(len(cmds),dtype=int)
    old=(x+shifts[:,None])%8
    peers=[nbr(p,d) for d in dirs if nbr(p,d)!=N]
    vals=np.stack([np.broadcast_to(local(h,t,N,q,cmds),(len(cmds),2,4)) for q in peers],axis=1)
    return peers,vals.reshape(len(cmds),5,8),np.tile(old,(1,2))


@lru_cache(None)
def allowed(yes,no):
    # Translate the incoming memory mod 8. The outgoing predicate is L<4.
    out=[]
    for shift in levels:
        qmask=[]
        for d in range(24):
            ok=all((((m+shift)%8+d)%24 < 12)==bool((yes>>m)&1)
                   for m in range(8) if ((yes|no)>>m)&1)
            qmask.append(ok)
        if any(qmask):
            out.append((shift,np.array(qmask)))
    return out


def candidates(h,t,k,limit):
    entries=np.array([(4,)+v for v in product(levels,repeat=5)
                      if sum(x!=0 for x in v)<=limit],dtype=np.int16)
    weights=(entries!=0).sum(axis=1)*100+np.abs(entries).sum(axis=1)
    entries=entries[np.argsort(weights,kind='stable')]
    mm=local(h,t,N,N,entries)
    yes,no=np.bitwise_or.reduce(1<<mm,axis=2).T
    if t==29:
        yes,no=no,yes
    ok=(yes&no)==0
    mm,yes,no,entries=mm[ok],yes[ok],no[ok],entries[ok]
    p=positions[k]
    peers,others,old=following(h,t,p,entries)
    delta=(1+others.sum(axis=1)-3*old)%24
    for i,row in enumerate(entries):
        for shift,mask in allowed(int(yes[i]),int(no[i])):
            possible=np.any(mask.reshape(3,8),axis=0)
            if possible[(delta[i][None,:]+np.arange(8)[:,None])%8].all(axis=1).any():
                yield row,mm[i],peers,others[i],old[i],shift,mask


def choose(h,t,k,limit,secondary):
    tweaks=np.array([row for row in product(levels,repeat=5)
                     if sum(v!=0 for v in row)<=secondary],dtype=np.int16)
    weights=(tweaks!=0).sum(axis=1)*100+np.abs(tweaks).sum(axis=1)
    tweaks=tweaks[np.argsort(weights,kind='stable')]
    count=0
    for row,m,peers,other,old,shift,mask in candidates(h,t,k,limit):
        count+=1
        d=(1+((other+tweaks[:,:,None])%8).sum(axis=1)-3*old)%24
        for c in levels:
            good=np.where(mask[(d+c*3)%24].all(axis=1))[0]
            if len(good):
                g=good[0]
                ans=(tuple(map(int,row)),shift,tuple(map(int,tweaks[g])),c)
                print('found',t,k,count,ans,word(m.ravel()),list(map(int,d[g])))
                return ans
    print('failed',t,k,count)
    return None


if __name__=='__main__':
    base=stationary()
    for k in range(5):
        hits=[choose(base,t,k,3,2) for t in expected]
        if all(hits):
            break
