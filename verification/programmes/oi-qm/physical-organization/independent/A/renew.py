from feedback import Torus, D, O, Z, S, V, U, H, F, G, L, prep
from itertools import product

def matched(w,e,b,aware,reserve):
    locV,locB=(V,G) if aware else (F,S)
    start=w.change(w.blank(),[(0,H,-1),(0,locB,-b),(0,Z,reserve),
                 (1,U,1),(1,locV,1),(1,L,1),(1,Z,-e)])
    rec=w.tick(start)
    ready=w.tick(rec)
    return rec[1][w.at(S)],ready[1][w.at(Z)],ready

def run():
    print('D order',D)
    for q,req in [(8,4),(2,0),(2,1)]:
        w=Torus(n=16,q=q,ask=req)
        for aware,e,b,res in product(range(2),repeat=4):
            a,z,s=matched(w,e,b,aware,res)
            print('row',q,req,aware,e,b,res,a,z,*w.assess(s))
            if q==8:
                w.repeat(s,5)
    w=Torus(n=16)
    print('diagnostic post-clamp Z')
    for e,c,i in product([0,1],[0,1],[0,1,2]):
        _,_,s=prep(w,e,clamp=c)
        new=w.change(s,[(1,Z,w.base+i-s[1][w.at(Z)])])
        print('clamp E S Z',e,c,i,*w.assess(new))
    w=Torus(n=8)
    simple=w.change(w.blank(),[(0,Z,-1),(1,Z,1)])
    print('simple first',*w.assess(simple))
    w.repeat(simple,5)
    def trial(s,d):
        v,t=w.run(s,d)
        return v,w.tick(w.tick(t))
    total=[0,0]
    for d,d2 in product(D,D):
        v,t=trial(simple,d)
        v2,u=trial(t,d2)
        out,h=w.assess(u)
        print('third',d,d2,v,v2,out,h)
        total=[a+b for a,b in zip(total,h)]
    print('total third /256',total)
if __name__=='__main__':
    run()
