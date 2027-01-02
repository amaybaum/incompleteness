# B asks twice through its OWN link, no other apparatus: tick 8 (setting 1) and tick 24 (setting 0). Same law as well.py; the
# switch and setting cells of B stand 18 places from its answer cell, everything else is laid down at the start with known digits.
import numpy as np, itertools, sys
L=84; T=8; W=(10,42,42); OA=(44,20,42); OB=(44,64,42); GA=(44,20,45); SA=(44,20,39); GB=(44,64,60); SB=(44,64,24); T2=3*T
rg=np.random.default_rng(11)
def N(a):
    r=np.zeros_like(a)
    for x in range(3): r^=np.roll(a,1,x)^np.roll(a,-1,x)
    return r
P=27; G=[np.zeros((2*P+1,)*3,np.uint8)]; u=G[0].copy(); u[P,P,P]=1; G.append(u)
for t in range(2,27): G.append(N(G[-1])^G[-2])
print('own old digit in the answer cell after 1..24 ticks:',[int(G[k+1][P,P,P]) for k in range(1,25)])
def line(want):                     # digits at tick 0 on a line from the cell so that the cell shows want[t] at ticks 0..; triangular
    v=np.zeros(len(want),np.uint8)
    for t,wt in enumerate(want): v[t]=(wt+sum(int(v[r])*int(G[t+1][P+r,P,P]) for r in range(t)))&1
    return v
def start(a):
    x=np.zeros((L,)*3,np.uint8); o=x.copy()
    def put(c,want): 
        for r,b in enumerate(line(want)): x[c[0]+r,c[1],c[2]]^=b
    e=lambda n,on:[int(t in on) for t in range(n)]
    put(GB,e(T2+1,(T,T2))); put(SB,e(T2+1,(T,)))
    # A: GA and SA stand 6 apart, solve one after the other
    for ga,sa in itertools.product(range(0,1),range(0,1)): pass
    put(SA,e(T+1,(T,) if a else ())); put(GA,e(T+1,(T,)))
    return o,x
g=np.indices((L,)*3); dist=sum(np.minimum(abs(g[i]-W[i]),L-abs(g[i]-W[i])) for i in range(3)); ball=np.argwhere(dist<=T+1)
def run(a,e,cells):
    o,x=start(a); 
    if e<1:
        for s in(o,x): k=ball[rg.random(len(ball))<(1-e)/2]; s[tuple(k.T)]^=1
    h={}; A=B=None
    for t in range(T2+1):
        if t==T: h['sw']=(int(x[GB]),int(x[SB]),int(x[GA]),int(x[SA])); lam=int(x[W])
        if t==T2: h['sw2']=(int(x[GB]),int(x[SB]))
        f=N(x)^o; f[OA]^=x[GA]&x[W]; f[OB]^=x[GB]&(x[W]^(x[SB]&x[SA])); o,x=x,f
        if t==T: A,B=int(x[OA]),int(x[OB])
    return A,B,lam,h,[int(x[c]) for c in cells],int(o[OB])
cells=[OB]
if __name__=='__main__':
    ref={a:run(a,1,cells) for a in(0,1)}; print('controls: switches at tick 8 (GB,SB,GA,SA) and 24 (GB,SB):',{a:(r[3]) for a,r in ref.items()})
    r0=ref[0]; print('known start: raw answer cell at tick 25 for a=0,1:',ref[0][4],ref[1][4])
    for e,n in((.99,30),(.9,60)):
        one=two=0
        for i in range(n):
            a=int(rg.integers(2)); r=run(a,e,cells); two+=(r[1]^r0[1]^r[4][0]^r0[4][0]^(0))==a; one+=(r[4][0]^r0[4][0])==a
        print(f'start digits known to {e}: B tells a from the ONE raw cell at tick 25: {one}/{n}; from cell at 9 and 25 together: {two}/{n}; expected with six open digits {(1+e**6)/2:.3f}; claimed bound {(1+e**265)/2:.3f}',flush=True)
