import random,time,sys
from engine import *
sys.path.insert(0,H)
from fractions import Fraction as F
Q=lambda d:('q',L.index(d))
def rcmd(rng,x,lo,hi,qs,deep=True):
    r=rng.random()
    if deep and r<.25: return ('if',rcmd(rng,x,lo,hi,qs,False),rcmd(rng,x,lo,hi,qs,False))
    if r<.5: return ('q',rng.choice(qs))
    if r<.7 and x<hi: return ('c',rng.randrange(6))
    if r<.85 and x<hi: return ('R',)
    if x>lo: return ('L',)
    return None
def rworld(rng,W,xs,nl):
    xs=list(xs); rng.shuffle(xs); w={}
    for _ in range(nl):
        a,b=xs.pop(),xs.pop(); t=rng.choice(REL); w[a]=('l',t,b); w[b]=('l',tr(t),a)
    for x in xs: w[x]=('d',rng.choice(L))
    return w
def prog(rng,W,lo,hi,T,qs,dens=.7): return {x:[rcmd(rng,x,lo,hi,qs) if rng.random()<dens else None for _ in range(T)] for x in range(lo,hi+1)}
def join(W,*ps):
    pl=[[] for _ in range(W)]
    for p in ps:
        for x,v in p.items(): pl[x]=list(v)
    return pl
if __name__=='__main__':
    rng=random.Random(int(sys.argv[1])); N=int(sys.argv[2]); t0=time.time(); sig=0; dis=0; n=0; runs=0
    W=9
    for k in range(N):
        cls=rng.choice((cell.Cells,Fixed))
        T=rng.choice((2,3))
        occ=rng.sample(range(0,4),2)+rng.sample(range(5,9),rng.choice((2,3))); w=rworld(rng,W,occ,2 if len(occ)>3 else 1)
        qs=[L.index(d) for d in rng.sample(L,3)]
        PB=prog(rng,W,5,8,T,qs); ref=None
        for j in range(4):
            PA={} if j==0 else prog(rng,W,0,3,T,qs); pl=join(W,PA,PB)
            d=dist(W,pl,w,T,see(range(5,9)),cls); runs+=1
            assert sum(d.values())==1
            if ref is None: ref=d
            elif d!=ref: sig+=1; print('SIGNAL',cls.__name__,w,PA,PB)
            if cls is cell.Cells:
                full=dist(W,pl,w,T,see(range(W)))
                ab=Abstract(W,pl,w,lawtest).run(w,T,range(W)); n+=1
                if ab!=full: dis+=1; print('DISAGREE')
        if time.time()-t0>50: break
    print(k+1,'worlds',runs,'runs; signals',sig,'; list model compared',n,'disagree',dis,'%.0fs'%(time.time()-t0))
