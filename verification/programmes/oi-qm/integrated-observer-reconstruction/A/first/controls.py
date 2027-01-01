"""Independent dense raw cubic evolution for the two interfaces. No prior modules."""
from itertools import product
from drain import D, chosen, label, drive, expected, P
from collections import Counter

def torus(shape,q=8,affine=False):
    nx,ny,nz=shape
    def at(x,y,z):return ((x%nx)*ny+y%ny)*nz+z%nz
    nb=[(at(x+1,y,z),at(x-1,y,z),at(x,y+1,z),at(x,y-1,z),at(x,y,z+1),at(x,y,z-1))
        for x,y,z in product(range(nx),range(ny),range(nz))]
    if q==2 or affine:
        def step(a,b):
            return [(b[i]+b[j]+b[k]+b[l]+b[m]+b[n]-old)%q
                    for old,(i,j,k,l,m,n) in zip(a,nb)]
    else:
        def step(a,b):
            return [((1+b[i]+b[j]+b[k]+b[l]+b[m]+b[n])//3-old)%q
                    for old,(i,j,k,l,m,n) in zip(a,nb)]
    return at,step,[3%q]*len(nb)

def original():
    for n in [8,16]:
        ix,tick,base=torus((n,n,n))
        O=ix(0,0,0)
        X,Y,Z=ix(1,0,0),ix(-1,0,0),ix(0,1,0)
        def score(a,b,paths,prefix=()):
            out=[Counter() for _ in range(len(paths)+1)]
            def visit(a,b,row):
                for x,y in product([0,1],repeat=2):
                    cur=b.copy()
                    cur[X]=(cur[X]-x)%8
                    cur[Y]=(cur[Y]-y)%8
                    p=tick(a,cur)
                    c=tick(cur,p)
                    for j in (0,1):
                        cc=c.copy()
                        k=(X,Y)[j]
                        cc[k]=(cc[k]+4)%8
                        d=tick(p,cc)
                        if d[O]==4-2*(x,y)[j]:out[row][j]+=1
                        if row<len(paths):
                            for _ in range(paths[row]-3):
                                cc,d=d,tick(cc,d)
                            visit(cc,d,row+1)
            visit(a,b,0)
            return [[z[0],z[1]] for z in out]
        if n==8:
            prior=base.copy()
            prior[Z]=2
            ready=base.copy()
            ready[Z]=4
            for prior_,ks,expected_ in [(base,[4],[16,16]),(base,[8],[7,7]),
                                        (prior,[5,5],[40,40]),(base,[5],[16,16])]:
                t=score(prior_,ready,ks)
                print('prior stationary',n,'reserve',prior_!=base,'intervals',ks,t)
                assert t[-1]==expected_ and t[0]==[4,4]
                if len(t)==3:assert t[1]==[32,32]
        else:
            for reserve,k in [(0,4),(0,8),(0,5),(1,5)]:
                results=[]
                for e in [0,1]:
                    a,b=base.copy(),base.copy()
                    # earlier corrected stock, omit remote ancillary randomness
                    a[ix(0,1,1)]-=1
                    a[Z]+=reserve
                    b[ix(0,3,0)]+=1
                    b[ix(0,2,-1)]+=1
                    b[ix(7,5,3)]+=1
                    b[Z]-=e
                    p=tick(a,b)
                    c=tick(b,p)
                    assert p[ix(0,2,0)]==4-e and c[Z]==4
                    hits=score(p,c,[k])
                    assert hits[0]==[4,4]
                    results.append(hits[1])
                print('prior calibration',n,'reserve',reserve,'interval',k,'second per defect',results)
                assert [sum(z) for z in zip(*results)]==[({4:29,5:64 if reserve else 32,8:16})[k]]*2

def stripe_trials(q,ks,omit=(),affine=False):
    # Axial half-length 64 exceeds greatest occupied |w| through two rounds.
    ix,tick,base=torus((4,4,128),q,affine)
    def inject(c,d,k):
        if k in omit:return c
        b=c.copy()
        for w,v in drive(d,k):
            for y in range(4):
                i=ix(-y,y,w)
                b[i]=(b[i]+(-1)**y*v)%q
        return b
    def one(a,b,prev=()):
        out=[]
        for d in D:
            u,v=a,b
            seq=prev+(d,)
            for k in range(-2,46 if len(seq)<ks else (14 if not omit else 10)):
                c=inject(v,d,k)
                if k==9:
                    value=c[ix(0,0,0)]
                    out.append((d,value))
                if q==8 and not affine and not omit and k in (12,13,44,45):
                    # A full two-slice comparison including off-plane sites
                    ideal=base.copy()
                    for w in range(-64,64):
                        total=sum(expected(qd,w,k+P*(len(seq)-1-j)) for j,qd in enumerate(seq))
                        for y in range(4):ideal[ix(-y,y,w)]=3+(-1)**y*total
                    assert c==ideal,(seq,k)
                u,v=c,tick(u,c)
            if len(seq)<ks:yield from one(u,v,seq)
        yield out
    counts=Counter()
    for row in one(base,base):
        for d,v in row:
            code=(4-2*chosen(d)) if q==8 else chosen(d)
            if code==v:counts[d[2]]+=1
        first=''.join(str(v) for d,v in row)
    hits=[counts[0],counts[1]]
    print('stripe',q,'affine',affine or q==2,'omit',omit,'stages',ks,'first',first,'all hits',hits)
    return hits
if __name__=='__main__':
    original()
    assert stripe_trials(8,2)==[36,36]
    for omit in [(-2,),(0,),(3,),(4,),(5,),(9,),(0,3,4,5),(9,11)]:stripe_trials(8,1,omit)
    stripe_trials(2,2)
    stripe_trials(8,2,affine=True)
