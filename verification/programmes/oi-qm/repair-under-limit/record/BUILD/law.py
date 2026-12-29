import itertools, random, collections, sys
import numpy as np
q=3
G=[]   # stabilizers: cyclic shifts of X Z Z^-1 X^-1 1, as (gx,gz) per cell
for k in range(4): G.append([[(1,0),(0,1),(0,2),(2,0),(0,0)][(j-k)%5] for j in range(5)])
part=lambda k,j,z:(G[k][j][0]*z[1]-G[k][j][1]*z[0])%q        # what kind-k messenger adds at cell j: pairing with g
pair=lambda a,b:sum(a[j][0]*b[j][1]-a[j][1]*b[j][0] for j in range(5))%q
assert all(pair(a,b)==0 for a in G for b in G)
syn=lambda z:tuple(sum(part(k,j,z[j]) for j in range(5))%q for k in range(4))
TAB={}
for j in range(5):
    for a,b in itertools.product(range(q),repeat=2):
        if a or b:
            z=[[0,0] for _ in range(5)]; z[j]=[a,b]; s=syn(z); assert s not in TAB and any(s); TAB[s]=(j,a,b)
LINES=[(1,0),(0,1),(1,1),(1,2)]            # directions a token can ask: a*x+b*p
class Cell:
    def __init__(s,x,p): s.x=x;s.p=p;s.n=0;s.slot=None     # n counts exchanges with tokens; n=0: unread, else x,p are facts
class Mess:
    def __init__(s,k,h=0): s.k=k;s.h=h;s.f=0
class Token:
    def __init__(s,w,d=0,t=0): s.w=w;s.d=d;s.t=t
# ---- RAIL law: contacts of two particles ----
def add(m,j,c,sg=1,loose=False):
    if c.n==0 or loose: m.h=(m.h+sg*part(m.k,j,(c.x,c.p)))%q; m.f+=sg
def ride_step(B,entering=None,loose=False):          # loads move one cell on along the hooks; returns the one leaving at cell 5
    out=B[4].slot
    for j in(4,3,2,1): B[j].slot=B[j-1].slot
    B[0].slot=entering if entering is not None and entering.f==0 else None
    for j in range(5):
        if B[j].slot is not None: add(B[j].slot,j,B[j],1,loose)
    return out
def partner(w): return next((c,d) for c in range(q) for d in range(q) if (w[0]*d-w[1]*c)%q==1)
def ask(tok,c):                                      # token meets cell
    if tok.t==0:
        w=LINES[tok.w]; v=partner(w); a=(w[0]*c.x+w[1]*c.p)%q; b=(v[0]*c.x+v[1]*c.p)%q
        c.x=a; c.p,tok.d=tok.d,b; c.n+=1
    tok.t+=1
def cycle_rail(B,loose=False):
    ms=[Mess(k) for k in range(4)]; got=[]; q_=list(ms)
    for t in range(9):
        o=ride_step(B,q_.pop(0) if q_ else None,loose)
        if o is not None: got.append(o)
    r=[0]*4
    for m in got:
        assert m.f==5 or loose; r[m.k]=(r[m.k]+m.h)%q          # corrector collects facts
    if tuple(r) in TAB:
        j,a,b=TAB[tuple(r)]; B[j].x=(B[j].x-a)%q; B[j].p=(B[j].p-b)%q
    for m in got: r[m.k]=(r[m.k]-m.h)%q                        # corrector is clean again, messengers leave with the facts
    assert not any(r); return got
def answer(B,w):  # five tokens, same direction; the sum is the late answer
    s=0
    for c in B: t=Token(w,random.randrange(q)); ask(t,c); s+=c.x
    return s%q
# ---- KICK law ----
class Pair:
    def __init__(s,x,p): s.x=x;s.p=p;s.c=0
def gate(a,c,al,be,sg=1):                             # x_a += al*x+be*p of the cell; the cell is kicked by p_a
    a.x=(a.x+sg*(al*c.x+be*c.p))%q; c.x,c.p=(c.x+sg*be*a.p)%q,(c.p-sg*al*a.p)%q
def show(a,tok):
    if tok.t==0: a.c=(a.c+a.x)%q; a.p,tok.d=tok.d,a.p
    tok.t+=1
def cycle_kick(B,a,toks):
    r=[0]*4
    for k in range(4):
        for j in range(5): gate(a,B[j],-G[k][j][1],G[k][j][0])
        show(a,toks[k]); r[k]=a.c; a.x=(a.x-a.c)%q; a.c=0       # the fact leaves (changes places with a clean one); probe is ready again
    if tuple(r) in TAB:
        j,s,t=TAB[tuple(r)]; B[j].x=(B[j].x-s)%q; B[j].p=(B[j].p-t)%q
    return r
def contents():
    A=np.array(list(itertools.product(range(q),repeat=10)),dtype=np.int8); ok=np.ones(len(A),bool)
    for k in range(4): ok&=sum(G[k][j][0]*A[:,2*j+1].astype(int)-G[k][j][1]*A[:,2*j] for j in range(5))%q==0
    return A[ok]
truth=lambda z,w:sum(LINES[w][0]*z[2*j]+LINES[w][1]*z[2*j+1] for j in range(5))%q
