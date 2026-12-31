"""Finite diagnostics for report B. Python >=3.10, no external packages."""
from itertools import product
from collections import Counter
from random import Random

def twin():
    vs=list(product(range(2),repeat=3))
    def make(f):
        return tuple(vs.index(f(j,b,x)) for j,b,x in vs)
    def mul(a,b):
        return tuple(a[i] for i in b)
    def phase(x):
        return vs[x[0]][1]
    def letter(h):
        return make(lambda j,b,x:(0,b^h,x))
    def head(h):
        return make(lambda j,b,x:(j,b^h,0))
    def maps():
        for w in product(range(2),repeat=12):
            yield make(lambda j,b,x:(w[j],b^w[2+j],w[4+4*j+2*b+x]))
    pop=[x for x in maps() if len(set(x))>2]
    assert len(set(pop))==4064
    for variant in [0,1]:
        # variant 0 tests exposed right, variant 1 exposed left
        full=Counter()
        conditional=Counter()
        for x in pop:
            for h in range(2):
                a,b=head(h*variant),letter(h)
                f=mul(a,b)
                assert len(set(f))==2 and phase(f)==h*(1-variant)
                assert set(f)=={0,2} and f[:4]==f[4:]
                y=mul(f,mul(b,x)) if variant else mul(mul(x,a),f)
                full[h,phase(y)]+=1
                if phase(x)==0:
                    conditional[h,phase(y)]+=1
        assert set(full.values())=={len(pop)//2}
        assert conditional==Counter({(0,0):2032,(1,1):2032})
    rank3=[e for e in pop if len(set(e))==3]
    reach={}
    for a,b in product(rank3,repeat=2):
        f=mul(a,b)
        if len(set(f))==2:
            left,right=reach.setdefault(f,(set(),set()))
            left.add(mul(f,b))
            right.add(mul(a,f))
    assert len(rank3)==448 and len(reach)==32
    for f,(left,right) in reach.items():
        selector=lambda a:phase(a)^(vs[a[4]][1])
        assert left=={c for c in reach if set(c)==set(f) and selector(c)==selector(f)}
        assert right=={c for c in reach if selector(c)==selector(f) and set(c)&set(f)}
    def weight(x):
        return 8+sum(j%2 for j in x[:4])-sum(j%2 for j in x[4:])
    dist={}
    for a in reach:
        counts=Counter()
        for x in rank3:
            counts[mul(x,a)]+=weight(x)
        key=(vs[a[0]][0],selector(a))
        assert counts==dist.setdefault(key,counts)
    assert dist[0,0]!=dist[1,0]
    return (len(pop),list(full.values()),list(conditional.values())),(len(rank3),len(reach),
           len(left),len(right),sum((dist[0,0]-dist[1,0]).values()),sum(dist[0,0].values()))

def directwave(d,t):
    o=(0,)*d
    def neighbors(v):
        for i in range(d):
            for s in [-1,1]:
                yield v[:i]+(v[i]+s,)+v[i+1:]
    def tick(a,b):
        c=a.copy()
        for i in b:
            c.symmetric_difference_update(neighbors(i))
        return c
    left,right=list(neighbors(o))[:2]
    for u,v in product(range(2),repeat=2):
        prev=set()
        now={x for x,b in [(left,u),(right,v)] if b}
        for n in range(1,t+1):
            prev,now=now,tick(prev,now)
            assert (o in now)==((u^v)*(n%2))
            assert (left in now)==(right in now)==((u^v)*(1-n%2))
    # Unit-response, direct dual rank after deleting the initial window.
    pos=[set(),{o}]
    for k in range(6):
        pos.append(tick(pos[-2],pos[-1]))
    result=[]
    for width in range(1,6):
        box=set(product(range(width),repeat=d))
        def deficiency(n):
            basis={}
            for s in [n-1,n]:
                for shift in box:
                    row=set()
                    for lag in [0,1]:
                        for x in pos[s+1-lag]:
                            y=tuple(a+b for a,b in zip(x,shift))
                            if y not in box: row.add((lag,y))
                    while row:
                        k=max(row)
                        if k not in basis:
                            basis[k]=row
                            break
                        row^=basis[k]
            return 2*len(box)-len(basis)
        cutoff=2*((width-1)//2)+2
        for n in range(1,7):
            shrink=lambda a:max(width-2*a,0)**d
            assert deficiency(n)==shrink(n//2)+shrink((n+1)//2)
        result.append((width,deficiency(cutoff-1),deficiency(cutoff)))
    assert all(a>0 and b==0 for w,a,b in result)
    return result

def flanks(m):
    tables=[[Counter(),Counter()] for _ in range(2)]
    for h in range(2):
        for bits in product(range(2),repeat=2*m+1):
            g=bits[-1]
            R=bits[0]
            G=0
            trajectory=[(R,G)]
            for i in range(m):
                G ^= g ^ (h & R)
                R=bits[i+1]
                trajectory.append((R,G))
                if i<m-1: g ^= bits[m+1+i]
            seq=tuple(trajectory)
            tables[0][h][seq]+=1
            tables[1][h][seq,bits[m+1:-1]]+=1
    overlap=[sum((a&b).values()) for a,b in tables]
    total=1<<(2*m+1)
    assert overlap==[total,total>>(m-1)]
    return m,*overlap,total

# Encoded packet, token and waste values are finite, with () denoting blank.
# No local integer time, position, or nonlocal data is consulted by these rules.
O=()
def step(d,q):
    a,p,m=d                          # p from left, m from right
    state,*args=a
    bit=lambda i:(q>>i)&1
    def out(a,p=O,m=O):return a,p,m
    if state=='raw':
        r='LMMR'[q&3]
        return out(('ask',r),('L',) if r=='L' else O,('R',) if r=='R' else O)
    if state=='ask':
        r,=args
        if r!='M': return out(('wait',r))
        if p==('L',) and m==('R',): return out(('wait','M'),('yes',),('yes',))
        return out(('off',))
    if state=='wait':
        r,=args
        if r=='M' or (r=='L' and m==('yes',)) or (r=='R' and p==('yes',)):
            return out(('start',r,0,0))
        return out(('off',))
    if state=='start':
        r,k,h=args                    # k=0 first, k=1 second read
        if r=='L':return out(('source',),('gas',bit(0),bit(1)))
        if r=='M':return out(('middle',k,h if k else bit(0),bit(1),bit(2),None,None))
        if r=='R':return out(('reader',k,bit(0),bit(1),None,None),O,('seed',bit(0)))
    if state=='source':
        if m and m[0]=='sync':return out(('guard','L',m[1],0))
        return out(('source',),('gas',bit(0),bit(1)))
    if state=='middle':
        k,h,g,r,R,delayed=args
        if m and m[0]=='command':
            notice=('sync',1-k)
            return out(('drain',1-k,h^m[1]),notice,notice)
        if R is None: R=m[1]
        _,aa,ll=p
        return out(('middle',k,h,g^aa,ll,r,aa),('data',g^(h&R),r,delayed))
    if state=='reader':
        k,R,G,oldR,oldv=args
        if not p:return out(a)
        _,v,r,aa=p
        if oldR is not None and oldR!=R:
            h=oldv^v^aa
            cmd=h if k else h^bit(0)
            return out(('tail',),O,('command',cmd))
        return out(('reader',k,r,G^v,R,v))
    if state=='tail':return out(('syncing',))
    if state=='syncing':return out(('guard','R',p[1],0))
    if state=='drain':return out(('guard','M',*args))
    if state=='guard':return out(('start',*args))
    return out(('off',))

def safe_step(d,q):
    # Total extension for malformed inputs, unused on the preparation.
    try: return step(d,q)
    except (IndexError,ValueError,TypeError): return (('off',),O,O)

def collision(x):
    a,b,p,m,q,w=x
    if a:
        d=a,p,m
        if not w:
            (a,p,m),w=safe_step(d,q),d
        elif w[0] and safe_step(w,q)==d:
            (a,p,m),w=w,O
    return a,b,p,m,q,w

def transport(X,back=False):
    s=-1 if back else 1
    # Exchange a with b along x. Both directions use the same swap.
    return [(X[xp][1],X[xm][0],X[yp if back else ym][2],X[ym if back else yp][3],
             X[zp if back else zm][4],X[zp if back else zm][5])
            for xp,xm,yp,ym,zp,zm in NEI]

def xyz(x,y,z):
    return ((x%NX)*NY+y%NY)*NZ+z%NZ
NX,NY,NZ=3,8,48
NEI=[(xyz(i+1,j,k),xyz(i-1,j,k),xyz(i,j+1,k),xyz(i,j-1,k),xyz(i,j,k+1),xyz(i,j,k-1))
     for i,j,k in product(range(NX),range(NY),range(NZ))]

def run(c):
    rng=Random(715)
    inputgas=[rng.randrange(8) for i in NEI]
    def force(y,t,q):
        inputgas[xyz(0,y,-2*t)]=q
    for y,r in [(0,0),(2,1),(4,3)]:force(y,0,r)
    force(4,3,0)   # R0=0
    force(2,3,1)   # h=1 r0=0
    force(0,3,2)   # ell0=1
    force(4,7,c)
    force(4,11,0)
    force(2,11,4)  # r0=1
    X=[(('raw',) if i%NZ==0 else O,O,O,O,q,O) for i,q in enumerate(inputgas)]
    inv=lambda x:list(map(collision,transport(x,True)))
    lag=inv(X)
    assert all(a==O and not w for a,b,p,m,q,w in lag)
    # Lazy injection into a binary vector space. The encoding extends to a
    # fixed table on the finite symbolic alphabet. Only equality is critical.
    ids={}
    def code(x): return ids.setdefault(x,len(ids))
    traces=[]
    for t in range(38):
        if t in (20,34):
            traces.append([(i//NZ,lag[i],X[i]) for i in range(0,len(X),NZ)])
        if t%2==0:
            l,j,r=(X[xyz(0,y,0)][0] for y in (0,2,4))
            tau=t//2
            if tau in [3,11,18]: assert [l[0],j[0],r[0]]==['start']*3
            if tau==9: assert j==('drain',1,c) and r==('syncing',)
            if tau==15:assert X[xyz(0,2,0)][3]==('command',c)
            if tau==16:assert j==('drain',0,0)
            for i in range(0,len(X),NZ):
                assert X[i][0] and not X[i][5]
        C=[collision(x) for x in X]
        assert list(map(collision,C))==X
        direct=transport(C)
        assert inv(direct)==X
        inverse=inv(X)
        # f_i evaluated solely from the current neighboring states.
        f=[code(y)^code(z) for y,z in zip(direct,inverse)]
        nextids=[u^code(v) for u,v in zip(f,lag)]
        assert nextids==[code(y) for y in direct]
        lag,X=X,direct
    return traces

def shells():
    # Triangular distance checks independent of group law.
    count=0
    for d in (1,2,3):
        for n in (1,2,3,4):
            norm=lambda a:sum(map(abs,a))
            key=lambda a:list(map(abs,a))
            row=[a for a in product(range(-n,n+1),repeat=d) if norm(a)==n]
            for k in (0,1,2,5,10):
                for a in row:
                    j=next(i for i,x in enumerate(a) if x)
                    v=list(a)
                    v[j]+=k*(1 if a[j]>0 else -1)
                    for b in row:
                        if b!=a and norm([x-y for x,y in zip(b,v)])<=k:
                            assert key(b)>key(a)
                    count+=1
    # Independent shell rank from direct forward iteration in d=2.
    o=(0,0)
    neighbors=lambda a:[(a[0]+i,a[1]+j) for i,j in ((1,0),(-1,0),(0,1),(0,-1))]
    p,q=set(),{o}
    checked=0
    for t in range(0,5):
        p,q=set(),{o}
        basis={}
        for tick in range(0,t+8):
            r=set(p)
            for a in q:r.symmetric_difference_update(neighbors(a))
            if tick<t:
                p,q=q,r
                continue
            n=(tick-t+2)//2
            for a in product(range(-n,n+1),repeat=2):
                if norm(a)!=n: continue
                ray={(a[0]+i,a[1]+j) for i,j in q if norm((a[0]+i,a[1]+j))>t}
                while ray and max(ray) in basis: ray^=basis[max(ray)]
                assert ray
                basis[max(ray)]=ray
                checked+=1
            p,q=q,r
    return count,checked

def nonlinear():
    def run(h,mutant):
        outcomes=Counter()
        for a,b,c,d in product(range(4),repeat=4):
            drive=lambda l,r: r if mutant else (l^r^((l&r&1)<<1))
            # t=1 apex unchanged. Only initial lag at site +1 varies.
            init=[a,b,0,1,1,c,d]
            lag=[0,0,0,0,h,0,0]
            row=[drive(l,r)^v for l,v,r in zip(init,lag[1:],init[2:])]
            nxt=[drive(l,r)^v for l,v,r in zip(row,init[2:],row[2:])]
            outcomes[tuple(row[1:4]+nxt)]+=1
        return outcomes
    ok=[run(h,False) for h in [0,1]]
    bad=[run(h,True) for h in [0,1]]
    assert ok[0]==ok[1] and len(ok[0])==256
    assert bad[0]!=bad[1] or len(bad[0])<256
    return [len(x) for x in ok+bad]

def main():
    # An empty saved token cannot be an image of a forward transposition.
    malformed = (('off',), O, O, O, 0, (O, O, O))
    assert collision(malformed) == malformed
    a,d=twin()
    b=[directwave(1,25),directwave(3,20)]
    e=[flanks(m) for m in range(1,7)]
    g=shells(),nonlinear()
    r0,r1=run(0),run(1)
    diff=[[i for i,(x,y) in enumerate(zip(s,t)) if x!=y] for s,t in zip(r0,r1)]
    assert diff==[[2,10],[]]  # M token and its x-neighbor lag, later both gone
    print('Twin population, unconditional and preview counts',a)
    print('Rank-three symbols, apices, left and right sets, TV numerator/denominator',d)
    print('Widths, shared bits immediately before and at independence',b)
    print('Updates, overlap multiplicities on right, with delayed reference, total',e)
    print('Plane differences (both layers) at ticks 20 and 34',diff)
    print('Triangular rays, independent rows, nonlinear counts incl deletion control',g)
    print('All finite diagnostics passed.')
if __name__=='__main__':
    if not __debug__: raise SystemExit('Use ordinary python without -O')
    main()
