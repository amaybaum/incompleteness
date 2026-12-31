"""Y2 check. Own programs: bits.py (sparse infinite lattice, bit-parallel), gate.py (marks on stripes) and, below, a plain dense run of the raw rule."""
from gate import *
from seq import fires,up
ok=True
def say(nm,got,want):
    global ok; g=got==want; ok&=g; print(('ok   ' if g else 'FAIL ')+nm+':',got,flush=True)
inn=lambda A:(lambda r:r in A); out=lambda A:(lambda r:r not in A)
two=lambda W,A,n:[tells(W,inn(A),n,f) and tells(W,out(A),n,f) for f in(pc,p,c)]
def evolve(W,T,rule='r'):
    tr=[W]
    for t in range(T): tr.append(step(*tr[-1],rule))
    return tr
# --- S3's devices, own program
def known(S,T0,c,p):
    par=lambda r:(sum(r)-sum(S)-T0)%2
    return {**{(r,1-par(r)):v for r,v in c.items()},**{(r,par(r)):v for r,v in p.items()}}
S=(-1,0,0); k1=known(S,5,{(0,0,0):1,(0,1,0):1,(0,2,0):1,(1,0,0):0,(1,2,0):0},{(0,0,0):0,(0,2,0):0,(1,0,0):1,(1,1,0):1,(1,2,0):1})
ap=[(x,y,0) for x in(0,1) for y in range(3)]; n,b,W=setup(ap,k1,S,5); tr=evolve(W,60)
say('S3 2x3 patch: raw state at tick 7 in the source and in (-1,2,0)',[tr[7][0].get(r)==var(1,n) and tr[7][1].get(r)==var(0,n) for r in(S,(-1,2,0))],[True,True])
say('S3 2x3 patch: world back at tick 60',tr[60]==tr[0],True)
say('S3 2x3 patch: number of apparatus states still possible at tick 0 (12 slots)',len(np.unique(views(b,lambda r:True,n))),4)
S3=(-1,1,0); six=[(0,y,z) for y in range(3) for z in(0,1)]; kn={((0,0,0),0):1,((0,0,0),1):1}; Q=[(-1,0,0),(-1,1,1)]
n,b,W=setup(six,kn,S3,11); say('S3 one known cell, 11 ticks alone, tick 2: (pair, p, c) copied',two(evolve(W,2)[2],Q,n),[True]*3)
n,b,W=setup(six,kn,S3,0); say('same two known slots used AT ONCE, tick 1, part {(-1,0,0)}: (pair, p, c) copied',two(evolve(W,1)[1],[(-1,0,0)],n),[False,False,True])
cube=list(itertools.product((0,1),repeat=3)); k2=known(S,10,{(0,1,1):1,(1,1,0):1},{(0,0,1):1,(0,1,0):1})
n,b,W=setup(cube,k2,S,10); say('S3 cube, rounded rule, 10 ticks alone, tick 3',two(evolve(W,3)[3],[(-1,1,0),(-1,1,1)],n),[True]*3)
n,b,W=setup(cube,k2,S,0,'a'); say('SAME cube preparation, ADDITIVE rule, at once, tick 2, part {(-2,0,0),(-1,-1,0),(-1,0,-1)}',two(evolve(W,2,'a')[2],[(-2,0,0),(-1,-1,0),(-1,0,-1)],n),[True]*3)
import addread
say('ADDITIVE rule, at most one known slot per cell, all else unknown, tick 2: the world without S determines (p, c)',addread.res[6:],[True,True])
say('the same with nothing known',addread.res[:2],[False,False])
# --- Complete.lean against a dense run of the raw rule (torus 10 x 10 x 64, no marks reach the z-ends)
X,Y,Z=np.meshgrid(np.arange(-2,8),np.arange(-5,5),np.arange(-32,32),indexing='ij')
bg=lambda t:(t//2+X+Y)%2
def M(a,m,t,u):
    r=np.zeros(X.shape,bool); a=bool(a); f=a and t>=m+2
    r|=(u==1)&(Y==0)&((a&(Z==t-m))|(f&(Z==m+2-t)))
    r|=(u==0)&(abs(Y)==1)&((Z==m-t)|(f&(Z==t-m-2)))
    if a and t==m+1: r|=(u==0)&(Y==0)&(Z==0)
    return r
def world(aa,ms,t):
    r=np.zeros(X.shape,bool)
    for k in(0,1):
        u=X-5*k; r|=M(aa[2*k],ms[k],t,u)|M(aa[2*k+1],ms[k]-1,t,u)
    return r
def raw(P,C):
    s=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1)); return C,((s+1)//3-P)%2
bad=0; clones=0
for aa in itertools.product((0,1),repeat=4):
    ms=(9,12); P,C=[(bg(t)+world(aa,ms,t))%2 for t in(0,1)]
    for t in range(2,27):
        P,C=raw(P,C); bad+=int((C!=(bg(t)+world(aa,ms,t))%2).sum())
        for k in(0,1):
            if t-1>=ms[k]+1:
                for (x,y,z) in((5*k,1,t-2-ms[k]),(5*k,-1,t-2-ms[k]),(5*k+1,0,t-ms[k])):
                    i=(x+2,y+5,z+32); clones+=(int((P-bg(t-1))[i]%2),int((C-bg(t))[i]%2))!=(aa[2*k+1],aa[2*k])
say('two gates, all 16 pairs of complete states, raw rule: wrong cells against the formula, wrong holders',(bad,clones),(0,0))
# --- one gate used again and again
n,W,ev=fires(8,6,20); say('one gate, 8 uses, period 6, all words: both clone columns and the source column tell the word; marks left within 12',([tells(W,up(q),n,lambda i:i) for q in((0,1),(0,-1),(1,0))],sum(1 for s in(0,1) for r in W[s] if abs(r[2])<=12)),([True]*3,0))
n,W=stream(4,6,20,2)
for t in range(110): W=mstep(*W)
say('one gate, 4 uses with complete states (both half-worlds), 256 cases: each of three columns tells all',[tells(W,up(q),n,lambda i:i) for q in((0,1),(0,-1),(1,0))],[True]*3)
rng=np.random.default_rng(5); bad=0       # same stream against the raw rule, dense
for word in rng.integers(0,256,3):
    n,W=stream(4,6,14,2)
    if n!=256: raise SystemExit
    def dense(V,t):
        r=np.zeros((10,10,160),int)
        for (x,y,z),v in V.items():
            if v>>int(word)&1: r[x+2,y+5,z+80]=1
        return r
    XX,YY=np.meshgrid(np.arange(-2,8),np.arange(-5,5),indexing='ij'); B=lambda t:((t//2+XX+YY)%2)[:,:,None]
    P,C=(B(0)+dense(W[0],0))%2,(B(1)+dense(W[1],1))%2
    for t in range(2,60):
        W=mstep(*W); P,C=raw(P,C); bad+=int((C!=(B(t)+dense(W[1],t))%2).sum())
say('the same, three random cases on the raw dense rule, 58 ticks: cells that differ',bad,0)
# --- failing controls and faults
def one(helpers,flip=None,T=44):
    n=8; full=255; W=({},{}); mover(W,(1,0),-14,1,var(0,n))
    for h in helpers: mover(W,h,14,-1,full)
    for t in range(T):
        if flip and flip[0]==t:
            N=dict(W[1]); v=N.pop(flip[1],0)^full
            if v: N[flip[1]]=v
            W=(W[0],N)
        W=mstep(*W)
    return n,W
cl=lambda W,n:[tells(W,lambda r,q=q:r[:2]==q,n,p) for q in((0,1),(0,-1))]
say('controls: bit told by the two clone columns with no helper / one helper / two helpers',[cl(one(h)[1],8) for h in([],[(0,1)],[(0,1),(0,-1)])],[[False,False],[False,False],[True,True]])
H=[(0,1),(0,-1)]; tot=raw_ok=0
for t in (4,8,12,13,14,16):
    for r in itertools.product(range(-2,4),range(-3,4),range(-9,10)):
        n,W=one(H,(t,r),30); tot+=1        # W[1] is slice 31; clones expected at z = 31-14-2 = 15
        raw_ok+=all((W[1].get((0,y,15),0)^var(0,n))&255==0 for y in(1,-1))
print('     one wrong cell somewhere near the gate: both clones raw right in',raw_ok,'of',tot)
print('all as expected' if ok else 'UNEXPECTED')
