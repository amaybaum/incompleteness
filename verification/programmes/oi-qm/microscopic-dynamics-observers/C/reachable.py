"""Independent, exact finite controls for the h4b review. No packet imports."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb
assert __debug__
def join(a,b):  # direct composition of two vertex lookup tables
    return b.translate(a + bytes(248))

def advance(xs):
    return [join(next_,prev) for next_,prev in zip(xs[1:],xs)]

def neighborhood(p,u,alias):
    # p = exposed a,c from previous seed. u codes l,z,a,c.
    k,r = divmod(p,2)
    if alias:
        r=k^(alias==2)
    table=bytearray(8)
    for h in range(8):
        j,b,x=h>>2,(h>>1)&1,h&1
        side=b^((u>>2)&1)^(j&r)
        table[h]=((u>>3)^(k&j))*4+side*2+(((u>>(1-side))&1)^(side&x))
    return bytes(table)

def maps(alias=False):
    return [[neighborhood(p,u,alias) for u in range(16)] for p in range(4)]

def ext(L,p,u):  # independent raw seed choices after fixing the contiguous exposed block
    for la,rv in product(range(16),repeat=2):
        x=la>>2
        yield L[x][((la&3)<<2)+p], L[u&3][rv], x, rv

def uniformity():
    results=[]
    for alias in [0,1,2]:
        L=maps(alias)
        multiplicities=Counter()
        laws={}
        for p,u,v in product(range(4),range(16),range(16)):
            cut=[L[p][u],L[u&3][v]]
            apex=advance(cut)[0]
            if len(set(apex))!=2: continue
            rows=Counter(tuple(advance(advance([left,*cut,right])))
                         for left,right,_,_ in ext(L,p,v))
            multiplicities[(len(rows),min(rows.values()),max(rows.values()))]+=1
            if not alias:
                edge=tuple(sorted(set(apex)))
                kernel=tuple(t==apex[0] for t in apex)
                assert rows==laws.setdefault((edge,kernel),rows)
                for a,b in rows:
                    assert tuple(sorted(set(a)))==edge
                    assert tuple(t==b[0] for t in b)==kernel
        if alias==2:
            assert any(n<64 for n,lo,hi in multiplicities)
        elif alias==1:
            assert multiplicities=={(64,4,4):384}
            # Arbitrary formed factor with r=1. Here the independent-factor control fails.
            F=bytes(2*((v>>2)^((v>>1)&1)) for v in range(8))
            assert len({join(F,L[k][i]) for k,i in product(range(4),range(16))})<4
            # The relevant pre-final multiplier has r=0 in every formed cell.
            for n in range(2,11):
                word=[i.bit_count() for i in range(2**n-1)]
                for slopes in product(range(2),repeat=n):
                    if all(slopes): continue
                    r=0
                    for j in word: r=slopes[j]*(1-r)
                    assert r==0
        else:
            assert multiplicities=={(64,4,4):320}
            assert len(laws)==16
        results.append(dict(multiplicities))
    L=maps()
    records=Counter()
    for left,right,p,u in ext(L,0,4):
        for left2,right2,_,_ in ext(L,p,u):
            xs=[left2,left,L[0][6],L[2][4],right,right2]
            row=advance(advance(xs))
            records[tuple(row[1:3]+advance(row))]+=1
    assert len(records)==4096 and set(records.values())=={16}
    return results,len(records),set(records.values())

def acquisition():
    # Fix z_1=1 and all other right bits to 0. Left t=5 uses sites -5 to 0.
    L=maps()
    right=[Counter(),Counter()]
    seen=Counter()
    uses=0
    for p,m,n,r,s in product(range(4),range(16),range(16),range(16),range(4)):
        common=[L[p][m],L[m&3][n],L[n&3][r],L[r&3][4*s]]
        data=[]
        for h in range(2):
            xs=common+[L[0][6+8*h],L[2][4],L[0][4]]
            out=[]
            for t in range(5):
                xs=advance(xs)
                out.append((xs[-2],xs[-1]))
            right[h][tuple([b for a,b in out]+advance(xs))]+=1
            data.append(out)
        ds=tuple((a[0][0]^b[0][0])>>1 &1 for a,b in zip(*data))
        assert ds[:2]==(0,0)
        seen[ds[2:]]+=1
        a,b=data[0][-1],data[1][-1]
        good=(a[1]==b[1] and ds[-2:]==(1,0))
        if good:
            assert all((u^v)==4 for u,v in zip(a[0],b[0]))
            assert join(a[1],a[0])!=join(b[1],b[0])
            uses+=1
    assert right[0]==right[1]
    assert len(seen)==8 and set(seen.values())=={8192}
    assert uses==8192
    return uses,sum(seen.values()),len(right[0])

def y(x):
    # Direct iteration of the side differences, not a mask recurrence.
    v=list(x)
    z=[]
    while v:
        z.append(v[0])
        v=[a^b for a,b in zip(v,v[1:])]
    return tuple(z)
def tv(a,b):
    r,s=sum(a.values()),sum(b.values())
    return Q(sum(abs(a[k]*s-b[k]*r) for k in a.keys()|b.keys()),2*r*s)

def markov():
    n,m=5,9
    wt=[defaultdict(Counter) for _ in range(2)]
    for tail in product(range(2),repeat=n+m):
        x=(1,)+tail
        obs=y(x)
        if obs[n]: continue
        changes=sum(a!=b for a,b in zip(x,x[1:]))
        wt[0][x[:n]][obs[n+1:]]+=1
        wt[1][x[:n]][obs[n+1:]]+=3**(n+m-changes)
    assert len(wt[1])==16
    distances=Counter()
    wrong=0
    for a,b in product(wt[1],repeat=2):
        assert tv(wt[0][a],wt[0][b])==0
        gap=tv(wt[1][a],wt[1][b])
        d=tuple(x^z for x,z in zip(a,b))
        if any(y((d*3)[:n+m+1])[n:]): wrong+=1
        for _ in range(m+1):
            d=d+(y(d+(0,))[-1],)
        assert not any(y(d)[n:]) and d[8:]==d[:-8]
        k=sum(x!=z for x,z in zip(d[n:],d[n+1:]))
        exact=1-Q(sum(comb(k,j)*3**min(j,k-j) for j in range(k+1)),4**k)
        assert gap==exact and (gap==0)==(a==b)
        distances[k]+=1
    assert wrong>0
    return dict(distances),wrong

def ordinary():
    d=(0,1,1,0)
    patterns=tuple(tuple(int(i==j) for i in range(4)) for j in range(4))
    posteriors=[]
    observations=[]
    for h,prefix in enumerate([(1,0,0,0,1),(1,1,1,0,1)]):
        assert y(prefix)[4]==0
        post=Counter()
        law=Counter()
        for p in patterns:
            shifted=tuple(a^((1-h)*b) for a,b in zip(p,d))
            post[shifted]=3**sum(v==p[i%4] for i,v in enumerate(prefix))
            for tail in product(range(2),repeat=8):
                full=prefix+tail
                law[y(full)[5:]]+=3**sum(v==p[i%4] for i,v in enumerate(full))
        posteriors.append(post)
        observations.append(law)
    gap=tv(*posteriors)
    finite=tv(*observations)
    assert 0<finite<gap<1
    return finite,gap

if __name__=='__main__':
    values=[(f.__name__,f()) for f in [uniformity,acquisition,markov,ordinary]]
    for name,value in values: print(name,value)
