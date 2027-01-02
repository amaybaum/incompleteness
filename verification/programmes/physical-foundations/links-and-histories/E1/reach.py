"""Which amounts of (body, device) can be made from (yes along 60, blank)? Exact. Order: yes-up, yes-down, no-up, no-down; energies 3,3,1,1.
silence compares counts that are quadratic in the amount: it reaches all amounts exactly if the products s_i s_j span all 10 dimensions."""
from fractions import Fraction as F
h=F(1,2)
acts={'0':lambda s:(h*(s[0]+s[2]),h*(s[1]+s[3]),h*(3*s[0]-s[2]),h*(3*s[1]-s[3])),   # body: 3:1 collision
 'C':lambda s:(s[0],s[1],s[3],s[2]),                                                  # contact: "no" flips the device
 'F':lambda s:(s[1],s[0],s[3],s[2]),                                                  # device turned over
 'Z':lambda s:(s[0],-s[1],s[2],-s[3]),                                                # sign of "down" reversed
 'M':lambda s:(h*(s[0]+s[1]),h*(s[0]-s[1]),h*(s[2]+s[3]),h*(s[2]-s[3]))}              # device's even recombiner (scale 1/sqrt2 left out)
def sq(s): return [s[i]*s[j] for i in range(4) for j in range(i,4)]
class Span:
    def __init__(self): self.r=[]
    def add(self,v):
        v=list(v)
        for p,r in self.r:
            if v[p]: v=[a-v[p]*b for a,b in zip(v,r)]
        for p,a in enumerate(v):
            if a: self.r.append((p,[x/a for x in v])); return True
        return False
def orbit(use,start,depth=12,cap=3000):
    seen={start:''};fr=[start];sp=Span();new=[(start,'')];sp.add(sq(start))
    for d in range(depth):
        nx=[]
        for s in fr:
            for a in use:
                t=acts[a](s)
                if t not in seen and tuple(-x for x in t) not in seen:
                    seen[t]=seen[s]+a;nx.append(t)
                    if sp.add(sq(t)): new.append((t,seen[t]))
        fr=nx
        if not fr or len(seen)>cap: break
    return len(seen),bool(fr),sp,new
acts['1']=lambda s:(h*(s[0]-s[2]),h*(s[1]-s[3]),h*(-3*s[0]-s[2]),h*(-3*s[1]-s[3]))   # body: collision along 120
def missing(r):
    """quadratic counts sum c_ij s_i s_j that vanish on all amounts reached"""
    piv=dict(r);names=[f"{i}{j}" for i in range(4) for j in range(i,4)];out=[]
    rows=[(p,v[:]) for p,v in r]
    for k in range(len(rows)-1,-1,-1):
        p,v=rows[k]
        for m in range(len(rows)):
            if m!=k and rows[m][1][p]: f=rows[m][1][p]; rows[m]=(rows[m][0],[a-f*b for a,b in zip(rows[m][1],v)])
    for fr in [c for c in range(10) if c not in [p for p,_ in rows]]:
        vec={names[fr]:F(1)}
        for p,v in rows:
            if v[fr]: vec[names[p]]=-v[fr]
        out.append({a:str(b) for a,b in vec.items()})
    return out
S=(F(1),F(0),F(0),F(0))
for use in ('0','01FMZ','C','0C','01C','0CF','01CF','0CFZ','01CZ','01CFZ','0CFM','01CFZM'):
    n,more,sp,new=orbit(use,S); r=len(sp.r)
    print(f"{use:7s} amounts {n}{'+' if more else ''}  dimensions {r} of 10  longest word needed {max(len(w) for _,w in new)}", "never seen:" if r==9 else "", missing(sp.r) if r==9 else "")
n,m,sp,new=orbit('0CFM',S); print("ten amounts (0CFM):",[(w or 'start',' '.join(map(str,s))) for s,w in new])
print("world silent on all product amounts: S=4 acts are +-Y(x)Y, see Products.lean")
