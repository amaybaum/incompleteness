import sys,itertools
from collections import Counter
D=((1,0),(-1,0),(0,1),(0,-1))
def groups(occ):
    occ=set(occ)
    while occ:
        q=[occ.pop()];c=list(q)
        while q:
            x=q.pop()
            for d in D:
                y=(x[0]+d[0],x[1]+d[1])
                if y in occ:occ.discard(y);q.append(y);c.append(y)
        yield c
def exch(a,K):
    b=dict(a)
    for g in groups(a):
        if 1<len(g)<=K:
            sx=min(p[0] for p in g)+max(p[0] for p in g);sy=min(p[1] for p in g)+max(p[1] for p in g)
            if all((sx-p[0],sy-p[1]) in a for p in g):
                for p in g:b[(sx-p[0],sy-p[1])]=a[p]
    return b
def drift(a,s=1):
    o={}
    for (x,y),c in a.items():
        for i in c:
            p=(x+s*D[i][0],y+s*D[i][1]);o[p]=o.get(p,())+(i,)
    return {p:tuple(sorted(c)) for p,c in o.items()}
def step(a,K):return drift(exch(a,K))
def back(a,K):return exch(drift(a,-1),K)
def cn(a):
    mx=min(p[0] for p in a);my=min(p[1] for p in a);return tuple(sorted(((p[0]-mx,p[1]-my),c) for p,c in a.items())),(mx,my)
def test(a,K,T=60):
    k0,(x0,y0)=cn(a)
    for t in range(1,T+1):
        a=step(a,K)
        xs=[p[0] for p in a];ys=[p[1] for p in a]
        if max(xs)-min(xs)>12 or max(ys)-min(ys)>12:return None
        k,(x,y)=cn(a)
        if k==k0:return t,(x-x0,y-y0)
    return 'long'
if __name__=="__main__":
    for K in (0,2,3,4,5):
        kinds={};n=0
        for w in range(1,6):
            for cs in itertools.product(((),(0,),(1,),(0,1)),repeat=w):
                if not cs[0] or not cs[-1]:continue
                a={(i,0):c for i,c in enumerate(cs) if c};n+=1
                r=test(a,K)
                if r and r!='long' and abs(r[1][0])<r[0]:
                    orb=[];b=a
                    for _ in range(r[0]):orb.append(cn(b)[0]);b=step(b,K)
                    kinds.setdefault(min(orb),(sum(len(c) for c in cs),sum(1-2*i for c in cs for i in c),r,cs))
        mv=sorted([v for v in kinds.values() if v[2][1]!=(0,0)],key=lambda v:(v[0],v[2][0]))
        print('line K',K,'starts',n,'bound kinds',len(kinds),'slow movers',len(mv),mv[:5])
    slots=[((i,j),c) for i in range(3) for j in range(3) for c in range(4)]
    for K in (2,3,4):
        kinds={};n=0
        for k in (2,3,4):
            for ch in itertools.combinations(slots,k):
                if min(p[0] for p,_ in ch) or min(p[1] for p,_ in ch):continue
                P=(sum(D[c][0] for _,c in ch),sum(D[c][1] for _,c in ch))
                if P[0]<0 or P[1]<0 or P[1]>P[0] or P==(0,0):continue
                a={}
                for p,c in ch:a[p]=a.get(p,())+(c,)
                n+=1;r=test(a,K,24)
                if r and r!='long' and r[1]!=(0,0) and abs(r[1][0])+abs(r[1][1])<r[0]:
                    orb=[];b=a
                    for _ in range(r[0]):orb.append(cn(b)[0]);b=step(b,K)
                    kinds.setdefault(min(orb),(k,P,r,a))
        mv=sorted(kinds.values(),key=lambda v:(v[0],v[2][0]))
        print('plane 3x3 K',K,'starts with P in one octant',n,'slow movers',len(mv),mv[:4])
