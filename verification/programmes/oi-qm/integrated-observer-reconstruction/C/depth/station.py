"""Bounded terminal-control and second-use checks. Standard Python 3, assertions enabled."""
from itertools import product, combinations
from collections import defaultdict, Counter
from functools import lru_cache

BITS = tuple(product((0,1),repeat=2))

def mod(v):
    return (v+3)%8-3

def rounded(s):
    return (s+1)//3

def step(old,now,L):
    """Full signed deviations from 3 on the transverse torus times Z."""
    sums=defaultdict(int)
    for (i,j,w),h in now.items():
        sums[(i+1)%L,j,w]+=h
        sums[(i-1)%L,j,w]+=h
        sums[i,(j+1)%L,w]+=h
        sums[i,(j-1)%L,w]+=h
        sums[i,j,w+1]+=h
        sums[i,j,w-1]+=h
    out={}
    for k in old.keys()|sums.keys():
        d=mod(rounded(sums[k])-old.get(k,0))
        if d:
            out[k]=d
    return out

def put(c,k,h):
    v=mod(c.get(k,0)+h)
    if v:
        c[k]=v
    else:
        c.pop(k,None)

def drive(c,L,t,x,y,q):
    if t==0 and q=="wrap":
        for j in range(L):
            put(c,((-j)%L,j,0),4)
    for a,d in ((-3,x),(3,y)):
        slots=[]
        if t==-4:
            slots=[(a-1,1),(a+1,1)]
        if t==-3:
            slots=[(a,1-d)]
        if t==0:
            if q=='literal':
                put(c,(0,0,a//abs(a)*2),2)
                put(c,(0,0,a//abs(a)*4),-3)
            elif q in ('uniform','wrap'):
                h=-1 if q=='uniform' else 4
                slots=[(a-1,h),(a+1,h)]
            else:
                assert q in ('left','right','one','joint','whole')
                s=-1 if q=='right' else 1
                slots=[(a-s,1),(a+s,-1)]
        for pos,v in slots:
            for j in range(L):
                add=v*(-1)**j
                if t==0 and q=='one' and j==1 and pos==2:
                    assert add==-1
                    add=1
                if (t==0 and pos==2 and (q=='whole' or
                        (q=='joint' and j in (0,1,L-1)))):
                    add=2
                put(c,((-j)%L,j,pos),add)

def run(old,now,L,t0,t1,x,y,q,base):
    for t in range(t0,t1+1):
        old,now=now,step(old,now,L)
        drive(now,L,t-base,x,y,q)
    return old,now

def read(c,w=0):
    return 3+c.get((0,0,w),0)

def check_launches(L):
    for q in ('left','right','one','uniform','literal','joint','whole','wrap'):
        first=[]
        flat=[]
        hits=Counter()
        for x,y in BITS:
            p,c=run({},{},L,-4,4,x,y,q,0)
            first.append(read(c))
            if q in ('left','right','literal'):
                assert read(c)==4-{'left':x,'right':y,'literal':x^y}[q]
            if q in ('one','uniform'):
                assert read(c)==5-x-y
            if q in ('joint','whole'):
                assert read(c)==6-2*x-y
            if q=='wrap':
                continue
            p,c=run(p,c,L,5,43,x,y,q,0)
            a,b=run(p,c,L,44,45,x,y,q,0)
            flat.append(tuple(sum(abs(w)<=7 for i,j,w in field) for field in (a,b)))
            for ask in ('left','right'):
                for u,v in BITS:
                    _,z=run(p,c,L,44,52,u,v,ask,48)
                    hits[ask]+=int(read(z)==4-(u if ask=='left' else v))
                    if q in ('left','right'):
                        sign=1 if q=='left' else -1
                        assert read(z,16*sign)==4-(x if sign==1 else y)
                        assert read(z,22*sign)==4-(y if sign==1 else x)
        if q in ('left','right'):
            assert not any(a or b for a,b in flat)
            assert hits=={'left':16,'right':16}
        if q in ('one','uniform','literal'):
            assert all(a or b for a,b in flat)
        if q=='wrap':
            assert first=={4:[4,6,6,0],12:[3,4,4,6]}[L]
            print('period',L,q,'first',first)
        else:
            print('period',L,q,'first',first,'local residuals 44/45',flat,
                  'next hits of 16',hits['left'],hits['right'])

# Only eight scalar additions in the choice slots can reach the central deadline.
# For each axial arm the four relevant additions are inner, outer and the two
# transverse neighbours along the diagonal at the inner stripe.
def side(profile,d):
    a,b,l,r=profile
    u,v=mod(d-1+a),mod(d-1+b)
    l,r=mod(1-d+l),mod(1-d+r)
    h,k=rounded(u),mod(rounded(u+v)+2)
    L,R=rounded(u+l),rounded(u+r)
    xl,xr=rounded(l),rounded(r)
    tl,tr=rounded(h+L+xl),rounded(h+R+xr)
    q=mod(rounded(h+k+2*(L+R))-u)
    return h,q,xl,xr,tl,tr

def finish(x,y):
    a,q,l,r,f,g=x
    b,Q,L,T,F,G=y
    m=rounded(a+b)
    z=mod(rounded(m+q+2*(f+g))-a)
    Z=mod(rounded(m+Q+2*(F+G))-b)
    U=rounded(m+rounded(l+L)+f+F)
    V=rounded(m+rounded(r+T)+g+G)
    return 3+mod(rounded(z+Z+2*(U+V))-m)

def direct(x,y,profiles,L):
    """Independent raw-level recursion from the two launch slices, no row reduction."""
    @lru_cache(None)
    def val(t,i,j,w):
        if t<=0:
            sign=1 if j%2==0 else -1
            if (i+j)%L:
                return 3
            if t==-1:
                return 3-2*sign if abs(w)==3 else 3
            if abs(w) not in (2,4):
                return 3
            d=x if w<0 else y
            a,b,l,r=profiles[int(w>0)]
            offset={0:a,1:l,L-1:r}.get(j,0) if abs(w)==2 else (b if j==0 else 0)
            return (3+sign*(d-1)+offset)%8
        total=sum(val(t-1,*p) for p in (
            ((i+1)%L,j,w),((i-1)%L,j,w),(i,(j+1)%L,w),(i,(j-1)%L,w),
            (i,j,w+1),(i,j,w-1)))
        return ((total+1)//3-val(t-2,i,j,w))%8
    return val(4,0,0,0)

def clear_probe(profiles,L,x,y):
    p,c={},{}
    for t in range(-4,46):
        p,c=c,step(p,c,L)
        if t==0:
            for direction,(a,b,l,r) in zip((-1,1),profiles):
                for j,w,h in [(0,2,a),(0,4,b),(1,2,l),(-1,2,r)]:
                    put(c,((-j)%L,j%L,w*direction),h)
        else:
            drive(c,L,t,x,y,'left')
        if t==4:
            assert read(c)==4-(x^y)
    return tuple(sum(abs(k[2])<=7 for k in u) for u in (p,c))

def local_detector(L):
    visits=0
    for (x,y),(u,v) in product(BITS,repeat=2):
        p,c={},{}
        for t in range(-4,71):
            p,c=c,step(p,c,L)
            first=t<44
            d,e=(x,y) if first else (u,v)
            at=t if first else t-48
            drive(c,L,at,d,e,'left')
            if at in (4,22):
                assert read(c,6)==4-(e if at==4 else d)
                visits+=1
    print('period',L,'fixed detector visits, 2 frames, all ordered labels',visits)

def joint_range():
    # Four distinct terminal levels, no prescribed four-symbol decoding.
    # Order each side's effective additions as inner axial, outer axial,
    # inner at j=1 and inner at j=-1 on the diagonal.
    ordinary=(-1,1,1,1,1,-1,-1,-1)
    def table(z):
        a,b=z[:4],z[4:]
        left=[side(a,d) for d in (0,1)]
        right=[side(b,d) for d in (0,1)]
        return tuple(finish(left[x],right[y]) for x,y in BITS)
    def raw_nonsplit(z,L):
        outcomes=set()
        for x,y in BITS:
            hit=direct(x,y,(z[:4],z[4:]),L)
            if hit in outcomes:
                return True
            outcomes.add(hit)
        return False
    total=[0,0,0,0]
    good=[0,0,0,0]
    for k in range(4):
        for slots in combinations(range(8),k):
            for values in product(range(-3,5),repeat=k):
                if any(ordinary[i]==v for i,v in zip(slots,values)):
                    continue
                z=list(ordinary)
                for i,v in zip(slots,values):
                    z[i]=v
                total[k]+=1
                keys=table(z)
                if len(set(keys))==4:
                    good[k]+=1
                    for L in (4,12):
                        assert tuple(direct(x,y,(z[:4],z[4:]),L) for x,y in BITS)==keys
                if k<=2:
                    for L in (4,12):
                        assert raw_nonsplit(z,L)
    assert good==[0,0,0,53]
    print('joint profiles by changes from left, tested',total,'injective',good)
    for z in product((-1,0,1),repeat=8):
        assert len(set(table(z)))<4
        for L in (4,12):
            assert raw_nonsplit(z,L)
    print('no joint output among 3^8 unit-or-off profiles at either period')
    a=(-1,1,1,1,2,-1,2,2)
    assert table(a)==(6,5,4,3)
    # Whole signed stripes retain their alternating signs, even if the
    # prescribed actuation (four) wraps both polarities into digit seven.
    full=Counter()
    for a,b,c,d in product(range(-3,5),repeat=4):
        z=(a,b,mod(-a),mod(-a),c,d,mod(-c),mod(-c))
        if len(set(table(z)))==4:
            full[max(map(abs,(a,b,c,d)))]+=1
    assert full=={4:192}
    print('signed whole-stripe joint profiles by peak',sorted(full.items()))

def control_range():
    group=defaultdict(list)
    for arm in product(range(-3,5),repeat=4):
        group[(side(arm,0),side(arm,1))].append(arm)
    count=Counter()
    literal=[]
    swapped=0
    for u,v in product(group,repeat=2):
        eq=finish(u[0],v[0])
        if eq not in (3,4):
            continue
        if finish(u[0],v[1])!=7-eq or finish(u[1],v[0])!=7-eq or finish(u[1],v[1])!=eq:
            continue
        if eq==3:
            swapped+=len(group[u])*len(group[v])
            continue
        for p,q in product(group[u],group[v]):
            literal.append((p,q))
            count[max(map(abs,p+q)),sum(h!=0 for h in p+q)]+=1
    print('local arm classes',len(group),'of',8**4,'control pairs',8**8)
    print('literal solutions',len(literal),'inverted code',swapped,'(peak,contacts)',sorted(count.items()))
    assert len(literal)==1053
    assert min(peak for peak,size in count)==3
    assert [z for z in literal if sum(bool(h) for a in z for h in a)<=4]==[((2,-3,0,0),)*2]
    assert not any(all(l==r==mod(-a) for a,b,l,r in z) for z in literal)
    for profiles in literal:
        for x,y in BITS:
            for L in (4,12):
                assert direct(x,y,profiles,L)==4-(x^y)
    print('raw recurrence checks of literal hits at both periods',8*len(literal))
    census=[clear_probe(z,4,0,0) for z in literal]
    assert min(map(sum,census))==161
    print('period 4, 00 input, quiet on 44 and 45',sum(not any(z) for z in census),
          'of',len(census),'min local nonbackground site-times',min(map(sum,census)))

if __name__=='__main__':
    for L in (4,12):
        check_launches(L)
        local_detector(L)
    control_range()
    joint_range()
