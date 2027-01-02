"""Raw deviations about digit 3 on the open cylinder. Run python3 -IB field.py."""
from itertools import product
from collections import defaultdict
from functools import lru_cache
import os
import sys

sys.path.insert(0,os.path.dirname(os.path.realpath(__file__)))
import waves

assert __debug__
D = waves.solve()
W = tuple(product(range(2),repeat=3))
O = (0,0,0)
K = (2,2,0)


@lru_cache(None)
def near(p):
    i,j,w=p
    return (((i+1)%4,j,w),((i-1)%4,j,w),(i,(j+1)%4,w),
            (i,(j-1)%4,w),(i,j,w-1),(i,j,w+1))


def step(a,b,drive):
    sums=defaultdict(int)
    for site,x in b.items():
        for p in near(site):
            sums[p]+=x
    out={p:-x for p,x in a.items()}
    for p,x in sums.items():
        out[p]=out.get(p,0)+(1+x)//3
    for p,x in drive:
        out[p]=out.get(p,0)+x
    return {p:(x+3)%8-3 for p,x in out.items() if x%8}


def evolve(e,start,end):
    h={}
    for t in range(start,end+1):
        h[t]=step(h.get(t-2,{}),h.get(t-1,{}),e[t])
    return h


def stripe(e,t,w,x,c=0):
    for j in range(4):
        e[t].append((((c-j)%4,j,w),x*(-1)**j))


def station(e,t,word,origin=0,c=0):
    a,b,q=word
    for z,d in ((-3,a),(3,b)):
        for sign in (-1,1):
            stripe(e,t-4,origin+z+sign,1,c)
            stripe(e,t,origin+z+sign,sign*(2*q-1),c)
        stripe(e,t-3,origin+z,1-d,c)


def apparatus(e,t,q,offset=0):
    for i,row in D.items():
        for z,x in row.items():
            stripe(e,t+i+offset,(1-2*q)*z,x)


def raw(h,t,w=0):
    return h[t].get((0,0,w),0)+3


def hit(h,t,word):
    return raw(h,t+4)==4-word[word[2]]


def prior():
    totals=[]
    for mode in ('central','sides','K'):
        good=tries=0
        for left,right in product(W,repeat=2):
            if mode=='K' and left[2]:
                continue
            e=defaultdict(list)
            start=-6 if mode=='K' else -54
            if mode=='K':
                e[-6].append((K,-1))
            else:
                station(e,-48,(0,0,0))
                if mode=='central':
                    e[-54].append(((2,0,0),-1))
                for s in (-1,1):
                    if mode=='sides':
                        e[-54].append(((2,0,6*s),1))
                    station(e,-48,(0,0,int(s>0)),(24 if mode=='central' else 30)*s,2)
            station(e,0,left)
            station(e,48,right)
            h=evolve(e,start,52)
            a=left[left[2]]
            b=left[1-left[2]]
            assert hit(h,0,left)
            if mode=='central':
                assert raw(h,42)==4-2*a-b
            elif mode=='sides':
                assert raw(h,32)==1+2*a+b
            else:
                assert [h[i].get((1,3,-3),0)+3 for i in (29,33,41)]==[3+b,4-(a^b),4-a]
            good+=hit(h,48,right)
            tries+=1
        totals.append((good,tries))
    assert totals==[(8,64),(16,64),(9,32)]
    return totals


def score(h,t,word):
    x,y,q=word
    a,b=word[q],word[1-q]
    s=1-2*q
    return (hit(h,t,word),raw(h,t+4,6*s)==4-b,
            raw(h,t+7,s)==3+a,raw(h,t+9,s)==4-a*(1-b),
            raw(h,t+11,s)==4-b,raw(h,t+12,2*s)==3+(a^b))


def add(h1,h2):
    assert set(h1).isdisjoint(h2)
    return h1|h2


def isolated(word,kind):
    x,y,q=word
    a,b=word[q],word[1-q]
    s=1-2*q
    events=defaultdict(list)
    station(events,0,word)
    if kind:
        apparatus(events,0,q)
    h=evolve(events,-6,110)
    h0=waves.steps(waves.station(a,b)|(D if kind else {}),110)
    for t,r in h0.items():
        assert h[t]=={((-j)%4,j,s*z):(-1)**j*v for z,v in r.items() for j in range(4)}
    if kind:
        assert all(score(h,0,word))
    for t in range(19 if kind else 5,105):
        assert h[t+6]=={(i,j,w+2*s):v for (i,j,w),v in h[t].items()}
    return h


def check(active):
    answers=[]
    for older,newer in product(range(2),repeat=2):
        n=equal=0
        for w,z in product(W,repeat=2):
            e=defaultdict(list)
            station(e,0,w)
            station(e,48,z)
            if older:
                apparatus(e,0,w[2])
            if newer:
                apparatus(e,48,z[2])
            h=evolve(e,-6,80)
            if older:
                assert all(score(h,0,w))
            if newer:
                assert all(score(h,48,z))
            n+=hit(h,48,z)
            equal+=all(h[t]==add(active[older,w][t],active[newer,z][t-48])
                       for t in range(42,81))
        assert n==equal==64
        answers.append((older,newer,n,equal))
    return answers


def bounds(active):
    peaks=[]
    for k in (0,1):
        early=[]
        late=[]
        for word in W:
            s=1-2*word[2]
            for t,row in active[k,word].items():
                for i,j,w in row:
                    if t<19:
                        early.append(3*abs(w)-t)
                    else:
                        late.extend([3*s*w-t,3*abs(w)-t])
                    assert (i+j+w+t)%2==0
        peaks.append((min(early),max(early),min(late),max(late)))
    assert all(lo>=-26 and hi<=16 and l>=-26 and m<=14 for lo,hi,l,m in peaks)
    return peaks


def swaps(active):
    lines=[]
    for t,w in ((7,1),(9,1),(11,1),(12,2)):
        after=[]
        changed=[]
        for q in (0,1):
            vals=[]
            ns=[]
            drive=defaultdict(list)
            apparatus(drive,0,q)
            for a,b in waves.PAIRS:
                u=(a,b,q) if not q else (b,a,q)
                h=active[1,u]
                z=(1-2*q)*w
                p=0,0,z
                replacement=h[t].copy()
                replacement[p]=4-raw(h,t,z)
                nxt=step(h[t-1],replacement,drive[t+1])
                nxt2=step(replacement,nxt,drive[t+2])
                ns.append(sorted((v[2]-z)*(1-2*q) for v in near(p)
                           if h[t+1].get(v,0)!=nxt.get(v,0)))
                vals.append(3+nxt2.get(p,0))
            changed.append(ns)
            after.append(vals)
        assert after[0]==after[1] and changed[0]==changed[1]
        lines.append((t,changed[0],after[0]))
    return lines


def test_faults(active):
    # Faults concern only the first service with fixed request 0.
    # Credit each first load once. No retries and no calibration on the failures.
    def outcome(code):
        counts=[0]*10
        for word in W[::2]:
            e=defaultdict(list)
            station(e,0,word)
            offset=1 if code=='late' else 0
            if code!='off':
                apparatus(e,0,int(code=='mirror'),offset)
            if code=='flip':
                e[12].append(((0,0,2),1))
            elif isinstance(code,tuple):
                t,j=code
                e[t].pop(j)
            nxt=(0,0,0)
            station(e,48,nxt)
            h=evolve(e,-6,52)
            goals=score(h,0,word)
            recovered=all(h[t]==active[1,word][t] for t in (19,20))
            items=(*goals,all(goals),recovered,hit(h,48,nxt),
                   all(goals) and hit(h,48,nxt))
            counts=[x+y for x,y in zip(counts,items)]
        return counts
    options=[(k,outcome(k)) for k in ('ok','off','mirror','late','flip')]
    assert options[0][1]==[4]*10
    surveys=[]
    for t,row in D.items():
        deltas=[outcome((t,j)) for j in range(4*len(row))]
        surveys.append((t,len(deltas),tuple(sum(x) for x in zip(*deltas))))
    return options,surveys


def first():
    control=prior()
    active={(k,w):isolated(w,k) for k,w in product(range(2),W)}
    rows=check(active)
    band=bounds(active)
    local=swaps(active)
    options,deletions=test_faults(active)
    repairs=correction(active)
    print('prior central, sides, K',control)
    print('drives after the launch, (t,z,delta) grouped by t')
    for t,row in D.items():
        print(t,row)
    n=sum(map(len,D.values()))
    print('stripe count, contacts, unit increments',n,4*n,
          4*sum(abs(x) for row in D.values() for x in row.values()))
    print('isolated sorted by ab=00,01,10,11 in directed coordinates')
    for t in range(4,21):
        h=[active[1,(a,b,0)] for a,b in waves.PAIRS]
        print(t,*(('%d=' % z)+''.join(str(raw(k,t,z)) for k in h)
                  for z in range(-4,8) if any(raw(k,t,z)!=3 for k in h)))
    print('pairs (first mode, second mode, next hits, superposition) /64',rows)
    print('bands early radial then late signed and radial',band)
    for t,v,n in local:
        print('exchange',t,'next changed offsets',v,'two ticks later at site',n)
    print('scores in order O4 P4 P7 P9 P11 P12 all recovered O52 all+O52')
    for key,line in options:
        print(key,'/4',*line)
    for t,n,items in deletions:
        print('omit one contact, tick',t,'trials',n*4,*items)
    print('correction trials, (distinct corrections, max neighbours): count', repairs)
    print('all omissions',4*sum(n for t,n,x in deletions),
          *(sum(y) for y in zip(*(x for t,n,x in deletions))))


def correction(active):
    # Correct a missing supplied addition d at t, with its address reported.
    # Compensation of changed neighbours must be delivered on t+1.
    totals=[]
    for q in (0,1):
        e=defaultdict(list)
        apparatus(e,0,q)
        bins=defaultdict(int)
        nt=0
        for t in range(6,21):
            for p,d in e[t]:
                seen=set()
                for k in range(4):
                    h=active[1,W[2*k+q]]
                    fault=h[t].copy()
                    fault[p]=(fault.get(p,0)-d+3)%8-3
                    actual=step(h[t-1],fault,e[t+1])
                    fix=tuple((r,(h[t+1].get(r,0)-actual.get(r,0))%8)
                              for r in near(p) if h[t+1].get(r,0)!=actual.get(r,0))
                    seen.add(fix)
                    repaired=step(h[t-1],fault,e[t+1]+list(fix))
                    assert repaired==h[t+1]
                    assert step(fault,repaired,e[t+2]+[(p,-d)])==h[t+2]
                    nt+=1
                bins[(len(seen),max(map(len,seen)))]+=1
        totals.append((nt,dict(sorted(bins.items()))))
    assert totals[0]==totals[1]
    return totals[0]


if __name__=='__main__':
    first()
    import route
    print('exploratory differential search')
    route.search()
    route.loop()
