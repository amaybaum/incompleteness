# explicit tables that meet every condition of the theorem and reach the exact bound; and what happens when a condition is dropped. Exact fractions.
from fractions import Fraction as F
from itertools import product,combinations
import sys
def laws(N):
    """chance q[k] that k of N signs are wrong (evenly over which), pairsum mean = N(N-1)/2"""
    cap=F(N*(N-1),2); best=None
    for k in range(N//2+1):
        for l in range(k,N//2+1):
            a,b=(N-2*k),(N-2*l); qa,qb=a*a-N,b*b-N
            if qa==qb: 
                if qa!=cap: continue
                t=F(1)
            else:
                t=(cap-qb)/F(qa-qb)
                if not 0<=t<=1: continue
            m=t*a+(1-t)*b
            if best is None or m>best[0]: best=(m,{k:t,l:1-t} if k!=l else {k:F(1)})
    return best
def test(N):
    m,q=laws(N); q={k:v for k,v in q.items() if v}
    # U_i=+1 right,-1 wrong. mean and pair mean, by counting over subsets of wrong halves
    EU=sum(v*F(N-2*k,N) for k,v in q.items())
    EUU=sum(v*F((N-2*k)**2-N,N*(N-1)) for k,v in q.items())
    # x_i=a_i U_i, p_i=s_i a_i V_i with a fair: single notes even. Comparison notes: n1=b*f, n2=s*b*g, b=a_i a_j ; f,g=-1 with chance (1-EUU)/2, never both
    e=(1-EUU)/2; T={(1,1):1-2*e,(-1,1):e,(1,-1):e}; assert min(T.values())>=0 and sum(T.values())==1
    ok=True; notes=[]
    for s in (1,-1):
        kx=sum(v*f for (f,g),v in T.items()); kp=sum(v*(s*g) for (f,g),v in T.items()); n12=sum(v*s*f*g for (f,g),v in T.items())
        ok&= kx==EUU and kp==s*EUU; notes.append(n12)
        # full table of the two notes seen by B alone, b fair
        tab={}
        for b in (1,-1):
            for (f,g),v in T.items(): tab[(b*f,s*b*g)]=tab.get((b*f,s*b*g),0)+v/2
        ok&= all(tab.get(n,0)==F(1,4) for n in product((1,-1),repeat=2))
    return 4*EU, ok and notes[0]==notes[1]==0
for N in list(range(2,17))+[50]: 
    S,ok=test(N); f=min(F(N*N+N-2+2*m*m,N*m) for m in range(1,2*N+3) if (m+N)%2==1); print(N,"S =",S,round(float(S),4),"all conditions met:",ok,"equals bound:",S==f)
# one clean note and the order of the acts (R1): B acts first, A's answer follows: a = b_y xor xy
for first in ("A","B"):
    seen={}
    for x in (0,1):
        for z in (0,1):
            if first=="A": b=lambda y: z^(x&y)      # B later, knows x
            else: b=lambda y: z                      # B earlier: his answers can't know x
            seen.setdefault(x,[]).append(b(0)^b(1))
    S=0
    for x,y,z in product((0,1),repeat=3):
        b=z^(x&y) if first=="A" else z; a=z if first=="A" else z^(x&y); S+=(-1)**(a^b^(x&y))/2
    print("first:",first,"S",S,"B's clean note after x=0:",seen[0],"after x=1:",seen[1])
