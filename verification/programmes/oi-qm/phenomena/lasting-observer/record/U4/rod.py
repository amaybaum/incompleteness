"""5x5 rod of stripes (phase 0 or 1) in empty space; faults strike rod cells of chosen columns, |z|<=3, one per 11 ticks."""
from raw3d import *
def rod(cols,bit,seed,T=200):
    rng=np.random.default_rng(seed);W=World(10,T+8,bit)
    m=(abs(W.x)<=2)&(abs(W.y)<=2);W.a=(W.a*m).astype(np.uint8);W.b=(W.b*m).astype(np.uint8)
    L={t:(*cols[int(rng.integers(len(cols)))],int(rng.integers(-3,4))) for t in range(2,T-20,11)}
    good=True;read=True
    while W.t<T:
        W.go([L[W.t+1]] if W.t+1 in L else ())
        w=np.where(m,W.wrong(),W.b==1);good&=np.array_equal(w,predicted({t:[r] for t,r in L.items()},W));read&=W.read()==bit
    return good,read
if __name__=='__main__':
    A=[(x,y) for x in range(-2,3) for y in range(-2,3)]
    k=lambda x,y:sum(abs(c)==2 for c in(x,y))
    for nm,n in(('inner 3x3',0),('faces',1),('edges',2)):
        c=[a for a in A if k(*a)==n];r=[rod(c,b,s) for b in(0,1) for s in range(5)]
        print(nm,'exact formula',sum(g for g,_ in r),'reading right',sum(q for _,q in r),'of',len(r))
    out=[(3,0),(3,1),(0,3)];r=[rod(out,b,s) for b in(0,1) for s in range(5)];print('empty cells beside the rod: exact',sum(g for g,_ in r),'reading right',sum(q for _,q in r),'of',len(r))
