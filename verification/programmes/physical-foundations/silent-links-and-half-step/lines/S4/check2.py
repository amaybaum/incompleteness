"""The cell law with its readers inside: two pairs made, parted, asked; then the same with crossing. Settings are digits in plan cells."""
import random, time
from fractions import Fraction as F
from cell import *
random.seed(11); t0=time.time()
q=lambda d: ('q',QS.index(d))
z,x=(0,0,5),(5,0,0); b1,b2=(3,0,4),(-3,0,4)
ID=[i for i,b in enumerate(BASES) if ((1,0,0),(0,-1,0),(0,0,1)) in b][0]
W=48
def run(sa,sb,sc,sd,cross,digits):
    # carriers at 11,12 (pair 1) and 35,36 (pair 2) start in known directions; sources at 11 and 35
    pl=[[None]*40 for _ in range(W)]
    pl[11][0]=('c',ID); pl[35][0]=('c',ID)
    for k in range(1,11): pl[11-(k-1)][k]=('L',); pl[12+(k-1)][k]=('R',); pl[35-(k-1)][k]=('L',); pl[36+(k-1)][k]=('R',)
    # now at 1, 22 | 25, 46 ; the middle halves come together
    pl[22][11]=('R',)
    pl[25][11]=('L',)                              # places 23,24
    if cross: pl[23][13]=('c',ID)
    else:
        if sb is not None: pl[23][14]=q((b1,b2)[sb])
        if sc is not None: pl[24][14]=q((b1,b2)[sc])
    if sa is not None: pl[1][15]=q((z,x)[sa])
    if sd is not None: pl[46][15]=q((z,x)[sd] if not cross else (b1,b2)[sd])
    c=Cells(W,pl,digits,{11:('d',z),12:('d',z),35:('d',z),36:('d',z)})
    for _ in range(17): c.tick()
    return c
def digs(): return [[random.randrange(100) for _ in range(17)] for _ in range(W)]
val=lambda r:1 if r==2 else -1
def rel(r): return BASES[ID][r-3]
N=4000
def turned(T,a,b):           # sign and label with which the question b counts, given the relation read from the source's record
    v=app(T,b)
    for k,bb in ((0,b1),(1,b2)):
        for s in (1,-1):
            if v==tuple(s*t for t in bb): return s,k
S1={};S2={};S3={}; T0=((1,0,0),(0,-1,0),(0,0,1))
Tq=(z,x)
def add(D,k,v): D.setdefault(k,[0,0]); D[k][0]+=v; D[k][1]+=1
for i in range(N):
    st=[random.randrange(2) for _ in range(4)]; d=digs()
    c=run(*st,False,d); r1=rel(c.log[11][0]); r2=rel(c.log[35][0])
    a,b,cc,dd=(val(c.log[p][-1]) for p in (1,23,24,46))
    s,k=turned(r1,0,(b1,b2)[st[1]]); add(S1,(st[0],k),a*b*s)
    s,k=turned(tr(r2),0,(b1,b2)[st[2]]); add(S2,(st[3],k),dd*cc*s)
    c=run(st[0],None,None,st[3],True,d); r1=rel(c.log[11][0]); r2=rel(c.log[35][0]); m=rel(c.log[23][-1])
    T=mul(mul(r1,m),r2); s,k=turned(T,0,(b1,b2)[st[3]]); add(S3,(st[0],k),val(c.log[1][-1])*val(c.log[46][-1])*s)
def Sv(D): e={k:v[0]/v[1] for k,v in D.items()}; return e[0,0]+e[0,1]+e[1,0]-e[1,1]
vals=[Sv(D) for D in (S1,S2,S3)]
print('S of pair 1, pair 2, crossed halves, every run counted, %d runs:'%N,['%.2f'%v for v in vals],'(exact value 2.80)')
ok=all(abs(v-2.8)<.12 for v in vals)
# silence at the level of cells, exact: A asks (or not) BEFORE B; count over A's and B's digits
def count(sa,sb,d):
    n=0
    for ua in range(0,100,2):
        for ub in range(0,100,2):          # chances of questions are multiples of 1/50: even digits suffice
            e=[l[:] for l in d]
            c=run_early(sa,sb,e,ua,ub); n+= c==2
    return n
def run_early(sa,sb,d,ua,ub):
    pl=[[None]*20 for _ in range(W)]; pl[11][0]=('c',ID)
    for k in range(1,11): pl[11-(k-1)][k]=('L',); pl[12+(k-1)][k]=('R',)
    if sa is not None: pl[1][12]=q((z,x,b1)[sa]); d[1][12]=ua
    pl[22][13]=q((z,b1)[sb]); d[22][13]=ub
    c=Cells(W,pl,d,{11:('d',z),12:('d',z)})
    for _ in range(14): c.tick()
    return c.log[22][-1]
d=digs(); ns=[count(sa,sb,d) for sa in (None,0,1,2) for sb in (0,1)]
print('far reader, chance of + for no act / three acts, two questions:',[str(F(n,2500)) for n in ns]); ok&=set(ns)=={1250}
print('all as expected' if ok else 'FAILED','%.0fs'%(time.time()-t0))
