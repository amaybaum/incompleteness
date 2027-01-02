"""Exact finite checks for the operated station on an open cylinder."""
from pathlib import Path
import sys

sys.path.insert(0,str(Path(__file__).resolve().parent))

from collections import Counter,defaultdict
from itertools import product
from relay import (base_events, combine, modes, PAIRS, put, install, step,
                   run, p, near, transducer)
import supply
import tables

assert __debug__
ALL=tuple(product(range(3),range(2),range(2),(1,-1)))
FIRST=tuple(product(range(3),range(2),range(2),(1,)))
SIGNS=(-1,1)


def check_sources():
    given=Path(__file__).with_name('ReadersService.lean').read_text(encoding='utf-8')
    assert '\n'.join(tables.commands()) in given
    print('Lean command table from synthesis matches')
    for k in range(3):
        v=combine(k)
        counts=[sum(len(r) for t,r in v.items() if l<=t<=h)
                for l,h in ((6,9),(11,23),(24,48),(50,62))]
        assert sum(counts)==sum(map(len,v.values()))
        assert all(abs(x)<=2 for r in v.values() for x in r.values())
        print('setting',k,'stripes by stage',counts,'contacts',4*sum(counts),
              'unit increments',4*sum(abs(x) for r in v.values() for x in r.values()))


def stamp(e,word,time,delta=0,i0=0):
    k,a,b,s=word
    for t,row in base_events(*word).items():
        for (i,j,z),x in row:
            e[time+t+(delta if t>=11 else 0)].append((((i+i0)%4,j,z),x))


def sample(h,t,z,ii=0):
    return h[t].get((ii,0,z),0)


def score(h,w,t=0,ii=0,hold=0):
    k,a,b,s=w
    f=(a,b,a^b)[k]
    goals=[(4,0,1-a),(4,6,1-b),(9,1,-a),(9,3,1-b),
           (21,1,f),(22,2,f),(24,2,-f),(31+hold,3,f)]
    return tuple(sample(h,t+u,s*z,ii)==v for u,z,v in goals)


def check_raw(h,e):
    # Independent raw lookup. Every site in the occupied box and its
    # immediate neighbours, including the transverse copies and blank edge.
    for t in range(-4,69):
        dr=dict(e[t])
        assert len(dr)==len(e[t])
        assert all(abs(z)<=12 for i,j,z in h[t])
        for i,j,z in product(range(4),range(4),range(-13,14)):
            a=i,j,z
            contacts=((i,j,z-1),(i,j,z+1),((i+1)%4,j,z),((i-1)%4,j,z),
                      (i,(j-1)%4,z),(i,(j+1)%4,z))
            v=sum(h[t-1].get(c,0)+3 for c in contacts)
            raw=((1+v)//3-(h[t-2].get(a,0)+3)+dr.get(a,0))%8
            assert raw==h[t].get(a,0)+3


def nominal():
    saved={}
    high,low=-999,999
    for w in ALL:
        k,a,b,s=w
        e=base_events(*w)
        h=run(e,128)
        saved[w]=h
        assert all(score(h,w))
        ref=defaultdict(list)
        install(ref,None,1-a,1-b,s)
        normal=run(ref,72)
        for t,row in h.items():
            for (i,j,z),r in row.items():
                assert (i+j)%4==0 and (t+z)%2==0
                if 3*abs(z)-t==16:
                    assert t==-4 and sample(h,t,z)==1
                if 3*abs(z)-t==-68 and t==86:
                    assert sample(h,t,z)==-1
                assert r==(-1)**j*sample(h,t,z) and abs(r)<=3
                assert all(((-m)%4,m,z) in row for m in range(4))
                high=max(high,3*abs(z)-t)
                low=min(low,3*s*z-t)
            if t>=61:
                assert row=={q:-x for q,x in normal[t-56].items()}
            if t>=67:
                assert row=={(i,j,z+2*s):x for (i,j,z),x in h[t-6].items()}
            if t>=-4:
                # A separate unwrapped scalar recurrence.
                pulse={z:x for (i,j,z),x in e[t] if i==j==0}
                for z in range(-40,41):
                    x=sample(h,t-1,z-1)+sample(h,t-1,z+1)
                    y=(1+x)//3-sample(h,t-2,z)+pulse.get(z,0)
                    assert y==sample(h,t,z)
        check_raw(h,e)
        for gap in (4,64):
            hd=run(base_events(*w,hold=gap),96+gap)
            assert all(score(hd,w,hold=gap))
            assert all(hd[t+gap]==h[t] for t in range(24,97))
            assert all(hd[t]==hd[t-4] for t in range(26,24+gap))
    assert high<=16 and low>=-68
    print('all directions, nominal, translated exit',len(ALL),'bands',low,high,
          'additional delay checks',2*len(ALL))
    return saved


def interventions(saved):
    x0=x1=x2=x3=0
    for w,h in saved.items():
        k,a,b,s=w
        e=base_events(*w)
        for u,v in PAIRS:
            m=h[9].copy()
            m[p(s)]=-u
            m[p(3*s)]=1-v
            r=run(e,31,10,h[8],m)
            f=(u,v,u^v)[k]
            for t,z,y in ((21,1,f),(22,2,f),(24,2,-f),(31,3,f)):
                assert sample(r,t,s*z)==y
            assert sample(r,21,s*3)==1
            x0+=1
            for g in (0,1):
                m=r[21].copy()
                m[p(s)]=g
                c=step(r[20],m,e[22])
                assert c.get(p(2*s),0)==g
                x1+=1
                for clamp in (False,True):
                    # Exchange only the new stored digit after leaving every
                    # earlier memory and competing path in their own context.
                    prev=r[23].copy()
                    if clamp:
                        prev[p(s)]=0
                    now=r[24].copy()
                    now[p(2*s)]=-g
                    for t in range(25,32):
                        prev,now=now,step(prev,now,e[t])
                        if clamp:
                            now[p(s)]=0
                    assert now.get(p(3*s),0)==g
                    x2+=1
                # Does the first response control the later use even when
                # that first response site is cleared from the next tick?
                prev=m
                now=c
                for t in range(23,32):
                    prev,now=now,step(prev,now,e[t])
                    now[p(s)]=0
                x3+=now.get(p(3*s),0)==g
    print('two record exchanges, response to store, store to action incl clamp',x0,x1,x2)
    print('response exchange and clamp to action',x3,'/',x1)


def budget(saved):
    # Every *additional* single-site contact on one operating frame.
    # Evolving two more ticks with an exact correction must suffice.
    for k in range(3):
        histogram=Counter()
        trials=0
        for t,row in combine(k).items():
            for z,d in row.items():
                for j in range(4):
                    p0=((-j)%4,j,z)
                    v=d*(-1)**j
                    fixes=set()
                    for a,b in PAIRS:
                        w=(k,a,b,1)
                        h=saved[w]
                        e=base_events(*w)
                        err=h[t].copy()
                        err[p0]=(err.get(p0,0)-v+3)%8-3
                        nxt=step(h[t-1],err,e[t+1])
                        changes=tuple((x,(h[t+1].get(x,0)-nxt.get(x,0))%8)
                                      for x in near(p0) if h[t+1].get(x,0)!=nxt.get(x,0))
                        fixes.add(changes)
                        repaired=step(h[t-1],err,e[t+1]+list(changes))
                        assert repaired==h[t+1]
                        assert step(err,repaired,e[t+2]+[(p0,-v)])==h[t+2]
                        trials+=1
                    histogram[(len(fixes),max(map(len,fixes)))]+=1
        print('repair',k,'trials',trials,'(choices,max neighbours) counts',
              dict(sorted(histogram.items())))


def prepulse(mark,t,z):
    return (-1)**(z%2)*{-2:-1,0:2,2:-2,4:1}.get(t-mark-3*z,0)


def clock():
    marks=[47*j+21 for j in range(6)]
    def expected(t):
        return {((2-j)%4,j,z):(-1)**j*v for m in marks
                for z in range((t-m)//3-2,(t-m)//3+3)
                if (v:=prepulse(m,t,z)) for j in range(4)}
    free=run(defaultdict(list),270,-4,expected(-6),expected(-5))
    for t,h in free.items():
        assert h==expected(t)
    print('clock event relative tick, marker site, digit')
    for offset in range(-4,63):
        z=next(w for w in range(-10,16) if prepulse(21,offset,w))
        val=prepulse(21,offset,z)
        assert [t for t in free if free[t].get((2,0,z),0)==val]==[
            t for m in marks if -6<=(t:=m-21+offset)<=270]
        if offset in (-4,0,4,9,11,21,22,24,31,62):
            print(offset,z,3+val)
    for i,w in enumerate(ALL):
        e=defaultdict(list)
        jobs=[]
        for j in range(5):
            v=ALL[(i+7*j)%len(ALL)]
            jobs.append(v)
            stamp(e,v,47*j)
        h=run(e,270,-4,expected(-6),expected(-5))
        for t,row in h.items():
            assert {p:x for p,x in row.items() if sum(p[:2])%4!=0}==expected(t)
        assert all(all(score(h,v,47*j)) for j,v in enumerate(jobs))
    print('clock co-installations',len(ALL),'by five services')


def challenge():
    for delta in (-2,-1,0,1,2,4):
        scores=[]
        for w in ALL:
            e=defaultdict(list)
            stamp(e,w,0,delta)
            h=run(e,39)
            k,a,b,s=w
            f=(a,b,a^b)[k]
            scores.append((all(score(h,w)),sample(h,31,s*3)==f,
                           sample(h,31+delta,s*3)==f))
        print('late-script shift',delta,'/24 exact, action, shifted action',
              *(sum(y) for y in zip(*scores)))
    for gap in (43,45,46,47,48,49):
        pair=usual=handover=allthree=0
        for older,newer in product(ALL,repeat=2):
            e=defaultdict(list)
            stamp(e,older,0)
            stamp(e,newer,gap)
            h=run(e,gap+31)
            second=score(h,newer,gap)
            usual+=second[0]
            handover+=second[-1]
            ok=all(score(h,older)) and all(second)
            pair+=ok
            if gap in (43,45,47):
                stamp(e,older,2*gap)
                h2=run(e,2*gap+31,gap+32,h[gap+30],h[gap+31])
                allthree+=ok and all(score(h2,older,2*gap))
        print('start gap',gap,'/576 second origin, second action, both complete',
              usual,handover,pair,'third=first complete triple',
              allthree if gap in (43,45,47) else '-')
    for gap in (47,48):
        for shift in (0,1):
            n=0
            for w in ALL:
                e=defaultdict(list)
                for j in range(4):
                    stamp(e,w,gap*j,i0=(j%2)*shift)
                h=run(e,3*gap+31)
                n+=all(all(score(h,w,gap*j,(j%2)*shift)) for j in range(4))
            print('repeat four',gap,'alternate transverse shift',shift,'/24',n)


if __name__=='__main__':
    check_sources()
    h=nominal()
    interventions(h)
    clock()
    budget(h)
    challenge()
