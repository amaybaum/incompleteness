"""B prepares n halves in the complete graph state with separate questions and comparisons only (XX,PP,XP,PX, one helper half), then asks each for x or p.
Checks with stabiliser groups: which products of single answers are certain, and their signs relative to the notes. Halves 0..n-1, helper n."""
import itertools,sys
# pauli = (xbits,zbits,sign mod 4) for i^sign X^x Z^z ; 'p' question = X, 'x' question = Z
def mul(a,b): return (a[0]^b[0],a[1]^b[1],(a[2]+b[2]+2*bin(a[1]&b[0]).count('1'))%4)
def comm(a,b): return (bin(a[0]&b[1]).count('1')+bin(a[1]&b[0]).count('1'))%2==0
def measure(S,P,out):
    bad=[g for g in S if not comm(g,P)]
    if not bad: return S          # certain already or independent (not used here)
    r=bad[0]; return [mul(g,r) if (g in bad) else g for g in S if g is not r]+[(P[0],P[1],(P[2]+2*out)%4)]
def value(S,P):
    """sign of P if in the group, else None (Gauss)"""
    rows=list(S); t=P; N=max(1,(max([g[0]|g[1] for g in rows]+[P[0]|P[1]])).bit_length())
    for part in(0,1):
        for b in range(N):
            piv=[g for g in rows if g[part]>>b&1]
            if not piv: continue
            r=piv[0]; rows=[mul(g,r) if g is not r and g[part]>>b&1 else g for g in rows if g is not r]
            if t[part]>>b&1: t=mul(t,r)
    return t[2]//2 if t[0]==t[1]==0 else None
import random
for n in(3,4,5,6):
    ok=True; acts=0
    for trial in range(20):
        rnd=random.Random(trial); h=n
        S=[(0,1<<k,2*rnd.randint(0,1)) for k in range(n+1)]; acts=0      # some known start
        def ask(P):
            global S,acts
            S=measure(S,P,rnd.randint(0,1)); acts+=1
        for k in range(n): ask((1<<k,0,0))
        for a,b in itertools.combinations(range(n),2):
            ask((1<<h,0,0)); ask((0,1<<a|1<<h,0)); ask((1<<h,1<<b,0)); ask((0,1<<h,0))
        def par(T):  # T = asked for X-operator, others Z-operator
            x=sum(1<<k for k in T); z=sum(1<<k for k in range(n) if k not in T); return value(S,(x,z,0))
        c=[par((i,)) for i in range(n)]
        for i,j,r in itertools.combinations(range(n),3):
            v=par((i,j,r)); ok&=None not in(v,c[i],c[j],c[r]) and (c[i]+c[j]+c[r]+v)%2==1
    print('halves',n,'+ 1 helper, acts',acts,': every triple certain and contradictory for fixed answers:',ok)
