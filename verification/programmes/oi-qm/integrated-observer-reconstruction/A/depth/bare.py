"""Marker-free single stripe per bit. All raw amplitudes, same directional choices."""
from itertools import product,permutations
from raw import Grid,short_action,D

def check():
    g=Grid(n=24)
    old={}
    tables={}
    for u,v in product(range(8),repeat=2):
        a,b=g.blank(),g.blank()
        g.stripe(b,-3,u)
        g.stripe(b,3,v)
        p=g.step(a,b)
        q=g.step(b,p)
        current=g.step(p,q)
        old[u,v]=g.get(q,0,0,-3),g.get(q,0,0,3)
        for k in [0,1]:
            lo,hi=q,current.copy()
            for w,d in short_action((0,0,k),0):g.stripe(hi,w,d)
            for _ in range(4):lo,hi=hi,g.step(lo,hi)
            tables[u,v,k]=g.get(hi,0,0,0)
    assert all(old[u,v]==(old[u,0][0],old[0,v][1]) for u,v in old)
    print('bare old raw at one center by supplied amplitude 0 through 7',*[old[u,0][0] for u in range(8)])
    assert [z for z in old if old[z]==(1,1)]==[(3,3)]
    hit=[]
    choices=list(permutations(range(8),2))
    for a,b in product(choices,repeat=2):
        if all(tables[a[x],b[y],k]==4-(x,y)[k] for x,y,k in product(range(2),repeat=3)):
            hit.append((a,b))
    print('bare all-word selectors of',len(choices)**2,len(hit),hit[:5])
    g=Grid(n=128)
    results=[]
    for a,b in hit:
        clear=0
        counts=[0,0]
        for d in D:
            lo,hi=g.blank(),g.blank()
            g.stripe(hi,-3,a[d[0]])
            g.stripe(hi,3,b[d[1]])
            for t in range(-2,45):
                lo,hi=hi,g.step(lo,hi)
                if t==0:
                    for w,v in short_action(d,0):g.stripe(hi,w,v)
            clear+=all(g.get(s,i,j,w)==3 for i,j,w in product(range(4),range(4),range(-7,8)) for s in (lo,hi))
            for e in D:
                p,q=hi,g.step(lo,hi)
                g.stripe(q,-3,a[e[0]])
                g.stripe(q,3,b[e[1]])
                for t in range(-2,5):
                    p,q=q,g.step(p,q)
                    if t==0:
                        for w,v in short_action(e,0):g.stripe(q,w,v)
                counts[e[2]]+=g.get(q,0,0,0)==4-e[e[2]]
        results.append((min(counts),clear,a,b,counts))
    print('bare best balanced second /32',max(results),'max quiet /8',max(row[1] for row in results))
    print('bare perfect second',sum(row[0]==32 for row in results))
if __name__=='__main__':check()
