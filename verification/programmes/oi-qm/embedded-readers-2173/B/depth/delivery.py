"""Terminal records from compact sources with one adjustable stripe."""
from itertools import product
from collections import defaultdict
import numpy as np
from material import expected, responses, stationary, guard, val, K, M, step, word


def small():
    return [(2,-14,((-20,-1),(-17,-2),(-16,2))),
            (2,-14,((-20,-2),(-19,-1),(-17,-2),(-16,2))),
            (-7,-17,((-20,-1),(-14,-1)))]


def sources(base,devices):
    # Each source assigns an earlier two-slice state on the remote strip.
    # No later remote drives in the experiment.
    cmd=[]
    x=[]
    y=[]
    for k,(u,v,key) in enumerate(devices):
        assert -7<=u<=2 and (v+u)%2==0
        for q in range(-3,4):
            r1,r2=base[u-1].copy(),base[u].copy()
            for w,z in key+((v,q),):
                assert w<=-10 and abs(z)<=3
                b=r1 if (w+u)%2 else r2
                for j,s in enumerate((1,-1,1,-1)):
                    assert (b[:,-j,j,w]==3).all()
                    b[:,-j,j,w]=3+s*z
            for t in range(u+1,3):
                f=step(r1,r2)
                if t<=0:
                    f=(f+base[t]-step(base[t-2],base[t-1]))%8
                guard(f)
                r1,r2=r2,f
            cmd.append((k,q))
            x.append(r1)
            y.append(r2)
    return cmd,np.stack(x),np.stack(y)


def matched(base,cmd,a,b):
    ok=np.logical_and(np.all(val(a,K)==val(base[1],K),axis=1),
                      np.all(val(b,K)==val(base[2],K),axis=1))
    for t in range(3,42):
        a,b=b,step(a,b)
        guard(b)
        ok&=np.all(val(b,K)==val(base[t],K),axis=1)
        if t in expected:
            keep=np.where(ok)[0]
            yield t,[cmd[j] for j in keep],a[ok],b[ok]


def inspect(base,devices,end=84):
    events={}
    summary={}
    for t,cmd,a,b in matched(base,*sources(base,devices)):
        samples=defaultdict(list)
        a,b=(np.stack((x,x)) for x in (a,b))
        b[(...,)+K]=np.array([3,4])[:,None,None]
        for u in range(t+1,end+1):
            a,b=b,step(a,b)
            guard(b)
            if u<42:
                continue
            if u==48:
                summary[t]={c:tuple(map(word,val(b[:,j],M))) for j,c in enumerate(cmd)}
            masks=np.bitwise_or.reduce(1<<b,axis=2)
            yes,no=masks
            hit=(yes&no)==0
            hit[(...,)+K]=False
            for j,i,l,w in np.argwhere(hit):
                j,i,l,w=map(int,(j,i,l,w))
                w=(w+64)%128-64
                k,q=cmd[j]
                z,o=int(yes[j,i,l,w]),int(no[j,i,l,w])
                # X and parity are positive at digit 3, Y at 4.
                if t==29:
                    z,o=o,z
                samples[(k,u,i,l,w)].append((q,z,o))
        events[t]=samples
    return summary,events


def plan(events):
    keys=set.intersection(*(set(x) for x in events.values()))
    total=ordered=strict=0
    by_device=defaultdict(list)
    for key in sorted(keys):
        for options in product(*(events[t][key] for t in expected)):
            q,y,n=zip(*options)
            if len(set(q))<3:
                continue
            total+=1
            yes,no=int(np.bitwise_or.reduce(y)),int(np.bitwise_or.reduce(n))
            universal=not(yes&no)
            ordered+=universal
            strict+=universal and ((yes|no).bit_count()==2)
            by_device[key[0]].append((not universal, (yes|no).bit_count(),key,q,y,n))
    print('keys',len(keys),'trits',total,'shared',ordered,'binary',strict)
    for k,plans in sorted(by_device.items()):
        print('device',k,'count',len(plans),'best',min(plans))
    return by_device


def demo(devices):
    base=stationary()
    sm,ev=inspect(base,devices)
    for t,row in sm.items():
        print(t,'settings',len(row),'single-site alternatives',len(ev[t]))
        for (k,q),u in row.items():
            if k<3:
                print(' ',k,q,u)
        if t!=33:
            assert row[0,-2 if t==29 else 1]==responses[t]
    return plan(ev)


if __name__=='__main__':
    demo(small())
