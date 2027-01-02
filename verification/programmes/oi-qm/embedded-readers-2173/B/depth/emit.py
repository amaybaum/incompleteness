"""Search the three exact outgoing profiles with one variable control stripe."""
from itertools import product
import numpy as np
from explore import frames,run

profiles=np.array([[run(t)[u].get(-12,0) for u in range(40+1)] for t in frames],dtype=int)


def tryrows(setup,entries,start=-8):
    lo=-48
    a=np.zeros((len(entries),64),dtype=np.int16)
    b=a.copy()
    for w,values in zip(setup,np.array(entries).T):
        (a if (w-start)%2==0 else b)[:,w-lo]=values
    good=np.ones((len(entries),3),dtype=bool)
    indices=np.arange(len(entries))
    for u in range(start+2,41):
        a,b=b,(np.roll(b,-1,axis=1)+np.roll(b,1,axis=1)+1)//3-a
        good &= b[:,-12-lo,None]==(0 if u<0 else profiles[:,u][None,:])
        live=(good.any(axis=1)&(np.abs(b).max(axis=1)<=3)
              &(b[:,0]==0)&(b[:,-1]==0))
        if not live.all():
            a,b,good,indices=(x[live] for x in (a,b,good,indices))
    return {entries[k]:t for j,k in enumerate(indices) for t,v in zip(frames,good[j]) if v}


def scan(controls,near,vals,start):
    setup=tuple(controls)+tuple(k for k in near if k not in controls)
    vv=list(product(range(-3,4),repeat=len(controls)))
    entries=[]
    hits={}
    total=0
    for body in product(vals,repeat=len(setup)-len(controls)):
        entries.extend(v+body for v in vv)
        if len(entries)>6000:
            total+=len(entries)
            hits.update(tryrows(setup,entries,start))
            entries=[]
    if entries:
        total+=len(entries)
        hits.update(tryrows(setup,entries,start))
    n=len(controls)
    idx={}
    for row,query in hits.items():
        idx.setdefault(row[n:],{}).setdefault(query,[]).append(row[:n])
    print('start',start,'control',controls,'initial',setup,'offered',total,
          'hits',len(hits),'pairs',sum(len(x)==2 for x in idx.values()),
          'triples',sum(len(x)==3 for x in idx.values()))
    winners=sorted([key for key in idx if len(idx[key])==3],key=lambda z:sum(map(abs,z)))
    for k in winners[:2]:
        print('example',k,idx[k])
    return setup,winners,idx


if __name__=='__main__':
    for w in (-17,-15,-16,-18,-19):
        scan((w,),range(-13,-22,-1),range(-1,2),-8)
    for w in (-17,-15,-16,-18):
        scan((w,),range(-14,-21,-1),range(-2,3),-8)
