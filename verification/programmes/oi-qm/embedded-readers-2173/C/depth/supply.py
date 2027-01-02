"""Exact price in direct contacts on the driven stripe with an external array."""
from collections import Counter, defaultdict
from itertools import product
from relay import put,PAIRS, combine, base_events, run, install, step, p


def surfaces():
    # Adjacent members j,j+1 see the same pair of exterior digits.
    # Prefer few direct contacts, then small external changes, then raw order.
    best={}
    for bond in product(range(15),repeat=4):
        bias=[bond[j-1]+bond[j]-12 for j in range(4)]
        tab=[tuple(((r+v)//3)%8 for r in range(3)) for v in bias]
        for d in (-2,-1,1,2):
            for code in range(1,8):
                residual=[]
                for j in range(4):
                    sign=1-2*(j%2)
                    row={tab[j][r if j%2==0 else 2-r] for r in range(3) if code>>r&1}
                    if len(row)>1:
                        break
                    residual.append((d*sign-row.pop())%8)
                if len(residual)!=4:
                    continue
                n=sum(v>0 for v in residual)
                level=(n,sum(abs(b-6) for b in bond),bond,tuple(residual))
                if (d,code) not in best or level<best[d,code]:
                    best[d,code]=level
    return best


def split(b):
    return min(((x,b-x) for x in range(8) if 0<=b-x<8),
               key=lambda t:(sum(k!=3 for k in t),sum(abs(k-3) for k in t),t))


def collect(k):
    return {pair:run(base_events(k,*pair),62) for pair in PAIRS}


def outside(k,stock,refs,start=6,hold=0):
    # Keep the ordinary commands. From 'start' use transverse assistance.
    inputs=defaultdict(list)
    light=defaultdict(dict)
    census=Counter()
    for t,row in combine(k,hold).items():
        for z,d in row.items():
            if t<start:
                for j in range(4):
                    inputs[t].append((((-j)%4,j,z),d*(-1)**j))
                continue
            residues={(1+sum(h[t-1].get(p(w),0) for w in (z-1,z+1)))%3
                      for h in refs.values()}
            mask=sum(1<<r for r in residues)
            size,_,bond,v=stock[d,mask]
            for j,b in enumerate(bond):
                if v[j]:
                    inputs[t].append((((-j)%4,j,z),v[j]))
                a,c=split(b)
                if a!=3:
                    light[t-1][(-j-1)%4,j,z]=a-3
                if c!=3:
                    light[t-1][(-j)%4,(j+1)%4,z]=c-3
            census[d,mask,size]+=1
    cost=Counter()
    for t in range(5,64+hold):
        normal=step(light[t-2],light[t-1],[])
        want=light[t]
        for cell in sorted(normal.keys()|want.keys()):
            i,j,z=cell
            if (i+j)%4==0:
                continue
            x=(want.get(cell,0)-normal.get(cell,0))%8
            if x:
                inputs[t].append((cell,x))
        for (i,j,z),x in inputs[t]:
            cost['exterior' if (i+j)%4 else 'direct']+=1
            cost['units']+=min(x%8,(-x)%8)
            assert (i+j+z+t)%2==0
    return inputs,light,census,cost


def audit(k,offers,start=6):
    refs=collect(k)
    inp,light,counts,cost=outside(k,offers,refs,start)
    if start==6:
        assert cost['direct']==sum(size*n for (_,_,size),n in counts.items())
    exchanges=[0,0,0]
    chosen=0
    for a,b in PAIRS:
        e=defaultdict(list)
        install(e,None,a,b)
        for t,row in inp.items():
            e[t].extend(row)
        h=run(e,62)
        for t in h:
            assert h[t]==refs[a,b][t]|light[t], (k,a,b,t,h[t])
            for i,j,w in h[t]:
                assert -68<=3*abs(w)-t<=16
        for u,v in PAIRS:
            edit=h[9].copy()
            edit[p(1)]=-u
            edit[p(3)]=1-v
            r=run(e,31,10,h[8],edit)
            f=(u,v,u^v)[k]
            for i,(t,z) in enumerate(((21,1),(22,2),(31,3))):
                exchanges[i]+=r[t].get(p(z),0)==f
        for g in (0,1):
            edit=h[24].copy()
            edit[p(2)]=-g
            raw=run(e,31,25,h[23],edit)
            chosen+=raw[31].get(p(3),0)==g
    print('install',k,'start',start,'direct outside unit-cost',
          cost['direct'],cost['exterior'],cost['units'],
          'record exchanges /16',*exchanges,'answer /8',chosen)
    if start==6:
        print('events (drive,residue-mask,direct):count',dict(sorted(counts.items())))


def joint(k,stock,free):
    # Joint installation offered after initial synthesis. Only the two
    # listed initial changes are additional here.
    def setup(a,b,assistance=None):
        if assistance is None:
            e=base_events(k,a,b,hold=4)
        else:
            e=defaultdict(list)
            install(e,None,a,b)
            for t,row in assistance.items():
                e[t].extend(row)
        put(e,-6,16,-1)
        put(e,-6,20,2)
        if free:
            return run(e,66,-6)
        return run(e,66,-4,dict(e[-6]),{})
    refs={u:setup(*u) for u in PAIRS}
    for ab,h in refs.items():
        for t,row in h.items():
            assert all((i+j)%4==0 and v==row.get(p(z),0)*(-1)**j
                       for (i,j,z),v in row.items())
        ordinary=run(base_events(k,*ab,hold=4),66)
        for t,row in combine(k,4).items():
            for z in row:
                assert all(h[t-1].get(p(w),0)==ordinary[t-1].get(p(w),0)
                           for w in (z-1,z+1))
    impulses,light,_,cost=outside(k,stock,refs,hold=4)
    for ab,h in refs.items():
        assisted=setup(*ab,impulses)
        assert all(assisted[t]==row|light[t] for t,row in h.items())
    print('joint',k,'free -5',free,'direct exterior units',
          cost['direct'],cost['exterior'],cost['units'])


def first():
    stock=surfaces()
    assert len(stock)==28 and all(c[0]>=1 for c in stock.values())
    for d in (-2,-1,1,2):
        print('drive',d,'minimum direct by mask 1..7',
              *(stock[d,m][0] for m in range(1,8)))
    for k in range(3):
        audit(k,stock)
        audit(k,stock,start=32)
        for free in (False,True):
            joint(k,stock,free)


if __name__=='__main__':
    first()
