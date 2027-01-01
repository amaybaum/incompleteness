from trials import Torus, O, X, Y, Z, D
from itertools import product

H,S,U,V,J,K=(0,1,1),(0,2,0),(0,3,0),(0,2,-1),(0,2,1),(0,3,-1)
F,G,L=(7,5,5),(7,5,4),(7,5,3)
ports=dict(Z=Z,H=H,S=S,U=U,V=V,J=J,K=K)
def prep(w,e,mode='self',clamp=None):
    h=L if mode=='noH' else H
    u=F if mode in ('noU','low') else U
    v=G if mode in ('noV','low') else V
    # For noH use a distinct far point to keep equal nonzero counts
    l=J if mode=='high' else ((6,5,3) if mode=='noH' else L)
    start=w.change(w.blank(),[(0,h,-1),(1,u,1),(1,v,1),(1,l,1),(1,Z,-e)])
    rec=w.tick(start)
    if clamp is not None:
        rec=w.change(rec,[(1,S,w.base+clamp-rec[1][w.at(S)])])
    return start,rec,w.tick(rec)

def inspect(w,stages):
    return {key:[x[1][w.at(p)] for x in stages] for key,p in ports.items()}

def check():
    for q,req in [(8,4),(2,0),(2,1)]:
        w=Torus(n=16,q=q,ask=req)
        print('q request',q,req,'D order',D)
        cases=[(mode,None) for mode in ('self','low','noU','noV','noH','high')]
        if q==8: cases.extend([('self',c) for c in [0,1]])
        for mode,c in cases:
            for e in range(2):
                t=prep(w,e,mode,c)
                print(mode,c,e,*w.assess(t[-1]),inspect(w,t))
                if mode=='self' and c is None and q==8:
                    for delay in [-1,1]:
                        print('delay',delay,*w.assess(t[-1],delay=delay))
                    for j in [0,1]:
                        print('actuator +',j,*w.assess(w.change(t[-1],[(1,Z,j)])))
                    for time,pair in zip([-3,-2,-1],t):
                        def nearby():
                            return [(p,pair[1][w.at(p)]) for p in product(range(-5,6),repeat=3)
                                    if sum(map(abs,p))<=5 and pair[1][w.at(p)]!=w.base]
                        print('radius 5 nonbase',time,nearby())
                    for k in (4,8):
                        w.repeat(t[-1],k)
if __name__=='__main__':
    check()
