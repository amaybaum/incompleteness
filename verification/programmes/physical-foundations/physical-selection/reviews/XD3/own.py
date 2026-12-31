"""Second implementation of the law M+, written from the description, compared state by state with D3's program; sides of the box."""
import itertools,sys
from form import *
V=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
# tables written anew: gas state = tuple of 3 axis states: 'F','E' or a one-sided pair value
def ax(g): return [(g>>(2*a))&3 for a in range(3)]
def join(t): return sum(v<<(2*a) for a,v in enumerate(t))
def collide(g):
    t=ax(g);F=[a for a in range(3) if t[a]==3];E=[a for a in range(3) if t[a]==0]
    if len(F)==1 and len(E)==2: t[F[0]]=0;t[(F[0]+1)%3]=3
    elif len(F)==2 and len(E)==1: t[E[0]]=3;t[(E[0]+1)%3]=0
    elif len(F)==1 and len(E)==1: t[F[0]],t[E[0]]=0,3
    return join(t)
def lose(k,g):
    t=ax(g);F=[a for a in range(3) if t[a]==3];E=[a for a in range(3) if t[a]==0];M=[a for a in range(3) if t[a] in(1,2)]
    if k==0: return g
    if k==3: return 0 if len(F)==3 else None
    if k==2:
        if len(F)==2 and len(M)==1:
            for a in F:t[a]=0
            return join(t)
        return None
    if len(F)==2 and len(M)==1: t[(M[0]+2)%3]=0;return join(t)
    if len(F)==1 and len(M)==2: t[F[0]]=0;return join(t)
    if len(F)==1 and len(E)==1 and F[0]==(M[0]+2)%3: t[F[0]]=0;return join(t)
    if len(F)==2 and len(E)==1: t[(E[0]+2)%3]=0;return join(t)
    return None
PAYT={}
for k in range(4):
    for g in range(64):
        h=lose(k,g)
        if h is not None:
            PAYT[k,g]=h
            if k: assert (-k,h) not in PAYT; PAYT[-k,h]=g
CYC=[0,2,4,1,3,5]
def step(S,t,sh):
    m,s,r,g,p,c=S;A=list(itertools.product(*map(range,sh)));nb=lambda x,d:tuple((x[a]+V[d][a])%sh[a] for a in range(3))
    kind=lambda x:int(m[x])*(1+int(s[x]))
    gas0=[]
    for x in A: g[x]=collide(int(g[x]))
    # flips, simultaneous: all decisions from the state before
    dec=[]
    for x in A:
        P=int(p[x])
        if m[x] and sum(x)%2==t%2 and bin(P).count('1')==1:
            col=1 if int(c[x])&P else 0
            if col==s[x]: continue
            before=sum(kind(nb(x,d))!=kind(x) for d in range(6));after=sum(kind(nb(x,d))!=1+col for d in range(6));D=after-before
            for nr in((int(r[x]),) if D%2==0 else (1-int(r[x]),)):
                need=D+nr-int(r[x]);h=PAYT.get((need//2,int(g[x])))
                if h is not None: dec.append((x,col,nr,h))
    for x,col,nr,h in dec: s[x]=col;r[x]=nr;g[x]=h;c[x]=int(c[x])^int(p[x])
    for x in A:   # turning
        P=int(p[x])
        if m[x] and bin(P).count('1')==1:
            col=1 if int(c[x])&P else 0
            if col==s[x] or int(g[x])&P: continue
            occ=int(g[x])|P;i=CYC.index(P.bit_length()-1)
            for j in range(1,7):
                o=CYC[(i+j)%6]
                if occ>>o&1: break
            g[x]=occ&~(1<<o);p[x]=1<<o;c[x]=col<<o
    a=t%3
    for hh in range(4):
        dec=[]
        for x in A:
            if (x[a]+2*(sum(x)-x[a])+hh)%4: continue
            y=nb(x,2*a);e,f=kind(x),kind(y)
            if e==f: continue
            D=0
            for u,v in((x,y),(y,x)):
                for d in range(6):
                    z=nb(u,d)
                    if z!=v: D+=(kind(z)!=kind(v))-(kind(z)!=kind(u))
            nr=int(r[x])^(D&1);h=PAYT.get(((D+nr-int(r[x]))//2,int(g[x])))
            if h is not None: dec.append((x,y,nr,h))
        for x,y,nr,h in dec:
            r[x]=nr;g[x]=h
            for w in(m,s): q=int(w[x]);w[x]=w[y];w[y]=q
    G,P,C=g.copy(),p.copy(),c.copy();g[:]=0;p[:]=0;c[:]=0
    for x in A:
        for d in range(6):
            y=nb(x,d)
            for u,v in((G,g),(P,p),(C,c)): v[y]|=int(u[x])&(1<<d)
def rnd(sh,sd,phi=.5):
    rng=np.random.default_rng(sd);W=World(sh,.45,rng);W.m[:]=rng.random(sh)<phi;W.s[:]=rng.integers(0,2,sh);W.p[:]=W.bits(.12);W.c[:]=W.p&W.bits(.5);return W
def touch(sh):
    """pairs/cells changed together that touch (or share a cell); returns numbers for (flips, swaps)"""
    A=list(itertools.product(*map(range,sh)));nb=lambda x,d:tuple((x[a]+V[d][a])%sh[a] for a in range(3));f=0
    act={x for x in A if sum(x)%2==0};f=sum(nb(x,d) in act for x in act for d in range(6))
    bad=0
    for a in range(3):
        for h in range(4):
            own={}
            for x in A:
                if (x[a]+2*(sum(x)-x[a])+h)%4==0:
                    for u in(x,nb(x,2*a)):
                        bad+=u in own;own[u]=x
            bad+=sum(own.get(nb(u,d),own[u])!=own[u] for u in own for d in range(6))
    return f,bad
if __name__=='__main__':
    c=(ctypes.c_uint8*64)();q=(ctypes.c_uint8*448)();L.tables(c,q);P=np.array(q[:]).reshape(7,64)
    print('tables equal',all(collide(g)==c[g] for g in range(64)),all(PAYT.get((k,g),255)==P[k+3][g] for k in range(-3,4) for g in range(64)))
    for sh in((4,4,4),(8,4,12),(4,8,4)):
        for sd in range(3):
            W=rnd(sh,sd);S=[getattr(W,v).copy() for v in 'msrgpc'];moved=0
            ok=True
            for t in range(24):
                old=[v.copy() for v in S[:2]];step(S,t,sh);W.run(1);moved+=sum(int((x!=y).sum()) for x,y in zip(old,S[:2]));ok&=all((x==getattr(W,v)).all() for x,v in zip(S,'msrgpc'))
            print('two programs agree',sh,sd,ok,'spin/matter changes',moved,flush=True)
    good=[];
    for sh in itertools.product(range(2,13),repeat=3):
        if sh==tuple(sorted(sh)) and np.prod(sh)<700 and touch(sh)==(0,0): good.append(sh)
    print('boxes with sides 2..12 (volume < 700) where nothing touches',good)
    for L_ in(4,5,6,8,10,12,14,24):
        W=rnd((L_,)*3,L_,.3);a=[getattr(W,v).copy() for v in 'msrgpc'];q=(W.energy(),W.momentum(),W.colour(),int(W.m.sum()));W.run(200);e=(W.energy(),W.momentum(),W.colour(),int(W.m.sum()));W.run(200,inv=1)
        print('side',L_,'conserved',q==e,'reversed',all((x==getattr(W,v)).all() for x,v in zip(a,'msrgpc')),flush=True)
