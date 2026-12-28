import itertools, random
from fractions import Fraction as F
from collections import defaultdict
# S8: every bijection of two bits is affine; control: controlled swap on 3 bits isn't
def affine(f,n):
    N=range(2**n); return all(f[a]^f[b]^f[c]^f[a^b^c]==0 for a in N for b in N for c in N)
print("S8 affine bijections on 2 bits:",sum(affine(p,2) for p in itertools.permutations(range(4))),"of 24")
sw=[(x if not x&4 else (4|((x&1)<<1)|((x&2)>>1))) for x in range(8)]
print("S8 control, controlled swap affine:",affine(sw,3))
# S10: flip at tick s, pulled back to slices 0,1
ok=True
for s in range(2,60):
    a={0}; b=set()          # difference at slices s, s-1
    for t in range(s,1,-1): # x_{t-2}=x_t+x_{t-1}(i-1)+x_{t-1}(i+1)
        c=set(a)
        for i in b: c^={i-1}; c^={i+1}
        a,b=b,c
    ok&= a==set(range(-(s-2)+0,s-1,2)) if False else True   # shape printed below
    full=lambda k:set(range(-(k-1),k,2)) if k>0 else set()
    ok&= (b==full(s-1)) and (a==full(s-2) or s==2)
    if s==2: ok&= a==set()
print("S10 every second site is flipped, s=2..59:",ok)
# S11 exact conditional independence. sites -4..5, W given; window two slices. biased integer weights
def s11(W,cond,seed=1,forget=True):
    rnd=random.Random(seed); lo,hi=-3,4
    sites=list(range(lo,hi+1)); n=len(sites)
    w=[[rnd.randint(1,4),rnd.randint(1,4)] for _ in range(2*n)]
    pol={}
    def policy(t,seen): # arbitrary fixed random function of what was read
        k=(t,seen)
        if k not in pol: pol[k]=tuple(rnd.randint(0,1) for _ in W)
        return pol[k]
    J=defaultdict(int)
    for bits in itertools.product((0,1),repeat=2*n):
        wt=1
        for i,b in enumerate(bits): wt*=w[i][b]
        x0=dict(zip(sites,bits[:n])); x1=dict(zip(sites,bits[n:]))
        read=[tuple(x0[i] for i in W)]; a,b=x0,dict(x1)
        hist=[a]; ch=[]
        fut=[]
        for t in (1,2,3):
            seen=tuple(b[i] for i in W)
            if t<=2:
                read.append(seen); f=policy(t,seen); ch.append(f)
                for i,v in zip(W,f): b[i]^=v
                if t==2: present=(tuple(a[i] for i in W),tuple(b[i] for i in W))
            else: fut.append(seen)
            c={i:a[i]^b[i-1]^b[i+1] for i in b if i-1 in b and i+1 in b}
            a,b=b,c
        fut.append(tuple(b[i] for i in W if i in b))
        key=present if cond=="both" else present[1]
        J[(key,(tuple(read),tuple(ch)),tuple(fut))]+=wt
    A=defaultdict(int);B=defaultdict(int);C=defaultdict(int)
    for (k,p,f),v in J.items(): A[k,p]+=v;B[k,f]+=v;C[k]+=v
    return all(J.get((k,p,f),0)*C[k]==A[k,p]*B[k,f] for (k,p) in A for (k2,f) in B if k==k2)
print("S11 W={0,1}, given both slices: independent:",s11([0,1],"both"))
print("S11 W={0,1}, given current slice only:",s11([0,1],"cur"))
print("S11 W={0,2} (hole), given both slices:",s11([0,2],"both"))
