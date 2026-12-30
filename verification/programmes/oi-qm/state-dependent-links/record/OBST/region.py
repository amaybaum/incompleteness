# Exact GF(2) facts about the region: ball radius R=T+1 unknown at the start, all else known; additive law, infinite lattice.
import numpy as np, itertools, sys
def nb(a):
    r=np.zeros_like(a)
    r[1:]^=a[:-1]; r[:-1]^=a[1:]; r[:,1:]^=a[:,:-1]; r[:,:-1]^=a[:,1:]; r[:,:,1:]^=a[:,:,:-1]; r[:,:,:-1]^=a[:,:,1:]; return r
def fam(P,tm):
    n=2*P+1; G=[np.zeros((n,)*3,np.uint8)]; a=G[0].copy(); a[P,P,P]=1; G.append(a)
    for t in range(2,tm+2): G.append(nb(G[-1])^G[-2])
    return G                                   # G[t+1] = influence of slice now(0) after t ticks, G[t] of slice before
def pat(G,P,B,z,t):
    q=B-np.array(z)+P; ok=((q>=0)&(q<=2*P)).all(1); assert ok.all()
    return np.concatenate([G[t+1][q[:,0],q[:,1],q[:,2]],G[t][q[:,0],q[:,1],q[:,2]]])
I=lambda v:int.from_bytes(np.packbits(v).tobytes(),'big')
class Sp:
    def __init__(s): s.p={}
    def red(s,v):
        while v:
            h=v.bit_length()
            if h not in s.p: return v
            v^=s.p[h]
        return 0
    def add(s,v):
        v=s.red(v)
        if v: s.p[v.bit_length()]=v
        return v
ballpts=lambda R:np.array([d for d in itertools.product(range(-R,R+1),repeat=3) if sum(map(abs,d))<=R])
def part1():
    for T,tm in((4,34),(8,34)):
        R=T+1; Z=16; P=R+Z+2; P=max(P,(tm+R+Z)//2+2); G=fam(P,tm); B=ballpts(R); w=I(pat(G,P,B,(0,0,0),T))
        V=Sp(); L=[]
        for t in range(tm+1):
            if t!=T:
                v=I(pat(G,P,B,(0,0,0),t)); 
                if V.add(v): L.append(v)
        # least number of unknown digits left when B adds any later/earlier answers of its own link
        best=w.bit_count(); cur=w
        for k in range(1,1<<len(L)):
            cur^=L[(k&-k).bit_length()-1]; c=cur.bit_count()
            if c<best: best=c
        print(f'T={T}: digits in w(T): {w.bit_count()}; least left after any set of further questions through the own link (ticks 0..{tm}, all 2^{len(L)} sums): {best}',flush=True)
        exact=0; mw=10**9; clean=10**9; cw={}
        for z in itertools.combinations_with_replacement(range(0,Z+1),3):
            z=z[::-1]; d=sum(z)
            if d>Z: continue
            for t in range(tm+1):
                if (z,t)==((0,0,0),T): continue
                v=I(pat(G,P,B,z,t)); 
                if d<=R-1 and t<=T: k=R-d; cw[k]=min(cw.get(k,10**9),v.bit_count() if t>=1 else 10**9)
                x=v^w; c=x.bit_count(); mw=min(mw,c)
                if V.red(x)==0: exact+=1
        print(f'   single cells within {Z}, ticks 0..{tm}: equal to w(T) up to own-link answers: {exact}; least difference {mw} digits')
        print('   least number of unknown digits in one cell at ticks 1..T, by depth below the surface:',dict(sorted(cw.items())))
def part2():
    # from which k on do ALL cells at distance >= D from W together (tick T+k, both slices) fix w(T)?
    for T in(1,2,3):
        R=T+1; B=ballpts(R); r={}
        for D in(1,2,3,4,5):
            for k in range(0,D+6):
                M=R+T+k; P=M+R+1; G=fam(P,T+k); S=Sp(); w=I(pat(G,P,B,(0,0,0),T)); hit=False; n=0
                pts=[z for z in itertools.product(range(-M,M+1),repeat=3) if D<=sum(map(abs,z))<=M]
                for z in pts:
                    v=pat(G,P,B,z,T+k); N=len(B)
                    S.add(I(v)); v2=pat(G,P,B,z,T+k-1) if T+k>=1 else None
                    if v2 is not None: S.add(I(v2))
                    n+=1
                    if n%50==0 and (len(S.p)==2*N): break
                if S.red(w)==0: r[D]=k; break
            if D not in r: r[D]=None
            if T==3 and D==3: break
        print(f'T={T}: distance D -> first k at which everything outside D fixes w(T):',r,flush=True)
def part3():
    rg=np.random.default_rng(3); L=64
    N=lambda a:np.bitwise_xor.reduce([np.roll(a,s,x) for x in range(3) for s in(1,-1)])
    o,x=(rg.integers(0,2,(L,)*3).astype(np.uint8) for _ in'ab'); X=[o,x]
    for _ in range(40): X.append(N(X[-1])^X[-2])
    for n in(1,2,3,4,8,16):
        six=np.bitwise_xor.reduce([np.roll(X[n],s*n,a) for a in range(3) for s in(1,-1)])
        print(f'n={n}: w(t+2n)+w(t) = six digits at distance n at tick t+n, at all {L**3} sites:',bool(((X[2*n]^X[0])==six).all()))
    G=fam(24,42); g=np.abs(np.indices((49,)*3)-24).sum(0)
    print('all space unknown: nearest cell in the only group that fixes w(T), k=1..40:',[int(min(g[(G[k]|G[k+1])>0])) for k in range(1,23)])
if __name__=='__main__': {'1':part1,'2':part2,'3':part3}[sys.argv[1]]()
