# DA1c checks. Standard library and numpy. Exact unless marked numerical.
import itertools, math, random, time
from fractions import Fraction as Fr
import numpy as np
t0=time.time(); ok=True; B=(0,1); sg=lambda u:1-2*u
def say(t,c):
    global ok; ok&=bool(c); print(("ok   " if c else "FAIL ")+t)
rng=random.Random(4)
# 1. Random laws with bounded reading. Half: 2 digits. 16 cells. An answer follows a chain of k cells: which cell comes next depends on y,
#    the half and what was read; so links may point anywhere. A's ask writes x (mixed with other digits) into cells and half.
#    Protocol: exchange the cells read under the all-0 pattern one by one; old contents go to cells the pattern doesn't look at.
def law(k):
    nxt={}; out={}
    def cell(y,h,seen): return nxt.setdefault((y,h,seen),rng.randrange(NC))
    def b(y,h,w):
        seen=()
        for _ in range(k): seen+=(w[cell(y,h,seen)],)
        return out.setdefault((y,h,seen),rng.randrange(2))
    def cells():
        c=set()
        for y in B:
            for h in H:
                seen=()
                for _ in range(k): c.add(cell(y,h,seen)); seen+=(0,)
        return sorted(c)
    return b,cells
NC=16; H=list(itertools.product(B,B)); Om=list(itertools.product(B,repeat=3)); worst=9; high=0; bad=0; sizes=[]; n1=n2=0
def trial(k):
    global worst,high,bad,n1,n2
    b,cells=law(k); C=cells(); m=len(C); sizes.append((m,2*len(H)*k)); bad+=m>2*len(H)*k
    room=[i for i in range(NC) if i not in C]
    if len(room)<m: return
    wf=[rng.choice([lambda x,o:x,lambda x,o:x^o[1],lambda x,o:o[2],lambda x,o:x^o[0]]) for _ in range(NC)]
    hf=[rng.choice([lambda x,o:o[0],lambda x,o:o[1],lambda x,o:x^o[0]]) for _ in range(2)]
    aa=lambda x,o:o[0]
    # choose the table of answers well, so that S is large: majority with the wanted digit
    vote={}
    for x in B:
        for o in Om:
            w=[f(x,o) for f in wf]; h=(hf[0](x,o),hf[1](x,o))
            for y in B:
                seen=()
                for _ in range(k): seen+=(w[NX(b,y,h,seen)],)
                vote[y,h,seen]=vote.get((y,h,seen),0)+sg(aa(x,o)^(x&y))
    for key,v in vote.items(): OUT(b)[key]=0 if v>=0 else 1
    def E(v):
        e={}
        for x in B:
            for y in B:
                t=0
                for o in Om:
                    w=[f(x,o) for f in wf]; h=(hf[0](x,o),hf[1](x,o))
                    for i,j in list(zip(C,room))[:v]: w[i],w[j]=0,w[i]      # known 0 in, waste out
                    t+=sg(aa(x,o))*sg(b(y,h,w))
                e[x,y]=Fr(t,8)
        return e
    Es=[E(v) for v in range(m+1)]; S=lambda e:e[0,0]+e[0,1]+e[1,0]-e[1,1]; S0=S(Es[0])
    if S0<=2: return
    high+=1
    step=max(abs(Es[v][q]-Es[v+1][q]) for v in range(m) for q in Es[0])
    zero=[0]*NC; dg=[Fr(sum(b(0,(hf[0](x,o),hf[1](x,o)),zero)^b(1,(hf[0](x,o),hf[1](x,o)),zero) for o in Om),8) for x in B]
    n1+=step>=(S0-2)/(8*m); n2+=dg[1]-dg[0]>=(S0-2)/4
    if not (step>=(S0-2)/(8*m) or dg[1]-dg[0]>=(S0-2)/4): bad+=1
    if S0>2+4*m*step+2*(dg[1]-dg[0]): bad+=1
def NX(b,y,h,seen): return b.__closure__[b.__code__.co_freevars.index("cell")].cell_contents(y,h,seen)
def OUT(b): return b.__closure__[b.__code__.co_freevars.index("out")].cell_contents
for i in range(3000): trial(1+i%2)
say(f"bounded reading: {high} random laws with S > 2 for late asks; each gives a message of the stated size ({n1} by one exchange, {n2} by B's notes)",bad==0 and high>200)
# 2. The number of exchanges and runs. No total number of places enters
ln=math.log(100); d=8**.5-2
print("     contents of the half |H|, cells per answer k: exchanges m = 2|H|k, runs for 1 % error at 2.83")
for h,k in ((4,1),(5,2),(16,10)): m=2*h*k; print(f"       {h:3d} {k:3d}: {m:4d}  one exchange {8*ln/(d/(8*m))**2:.2e}   B's notes {2*ln/(d/4)**2:.0f}")
say("runs: 3436 m^2 for an exchange, 215 for B's notes",round(8*ln/(d/8)**2)==3436 and math.ceil(2*ln/(d/4)**2)==215)
# 3. Room and time: exchanges start at tick s1 after A's ask. Cells whose change isn't noticed beyond its reach lie within (t-s1)|b|/t of B (round news)
bad=0; cnt=0; far=0
for dim in (2,3):
    for _ in range(40000):
        b=np.zeros(dim); t=rng.uniform(1,10); b[0]=t*rng.uniform(1.01,2); s=rng.uniform(.01,.99)*t
        lam=rng.random(); r=lam*t-s
        if r<0: continue
        v=np.array([rng.gauss(0,1) for _ in range(dim)]); X=lam*b+v/np.linalg.norm(v)*r*rng.random()
        cnt+=1; D=np.linalg.norm(X-b); far=max(far,D/((t-s)*b[0]/t)); bad+=D>(t-s)*b[0]/t+1e-9
say(f"round news: {cnt} cells that need reading all lie in B's laboratory of radius (t - s1)|b|/t; largest share of it {far:.3f} [numerical]",bad==0)
def outside(C,start):   # steps from a cell of a cluster to the nearest cell not in it
    D={start};n=0
    while D<=C: D|={(p[0]+a,p[1]+c) for p in D for a,c in ((1,0),(-1,0),(0,1),(0,-1))}; n+=1
    return n
w=0
for _ in range(300):
    C={(0,0)}
    while len(C)<20: p=rng.choice(sorted(C)); a,c=rng.choice(((1,0),(-1,0),(0,1),(0,-1))); C.add((p[0]+a,p[1]+c))
    w=max(w,max(outside(C,p) for p in C))
say(f"waste: from any cell of a cluster of 20 cells a free cell is at most 20 steps away (largest found {w})",w<=20)
# 4. Plan length for complete reading: random one-to-one contact tables without dead contents
def length(f,n):
    pairs={}
    for h in range(n):
        for g in range(h):
            fr={(h,g)}; seen=set(fr); L=0
            while True:
                L+=1; nx=set(); hit=False
                for a,b in fr:
                    for c in f:
                        (r,u),(s,v)=c[a],c[b]
                        if u!=v: hit=True
                        elif (r,s) not in seen: seen.add((r,s)); nx.add((r,s))
                if hit: break
                if not nx: return None
                fr=nx
            pairs[h,g]=L
    return max(pairs.values())
mx={}
for n in (4,5,6,8):
    k=0
    while k<150:
        f=[]
        for _ in range(2): z=rng.sample(range(2*n),n); f.append([(q//2,q%2) for q in z])
        L=length(f,n)
        if L is None: continue
        k+=1; mx[n]=max(mx.get(n,0),L)
say(f"two contents are told apart by at most |H|-1 contacts (largest found {mx}); so a plan needs at most (|H|-1)^2 contacts",all(v<=n-1 for n,v in mx.items()))
# 5. World P with a look-back of at most T ticks: cells read in two dimensions, and delay the protocol needs
for T in (1,3,10): k=2*T*T+2*T+1; print(f"     P with look-back {T}: reads up to {k} cells; needs up to {4*k} exchanges; works for delays up to {T} only")
# 6. Device errors: size allowed at S = 2.83
h,k=5,2; m=2*h*k; D=(h-1)**2
print(f"     |H|=5, k=2: a message remains if 8 m d + 4 D d < 0.83, that is error d per known cell or device below {d/(8*m+4*D):.4f}")
say("error allowance",abs(d/(8*m+4*D)-.00370)<1e-4)
print(f"time {time.time()-t0:.0f} s"); print("all as expected" if ok else "NOT AS EXPECTED")
