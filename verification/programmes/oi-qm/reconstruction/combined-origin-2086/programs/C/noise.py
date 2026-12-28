"""Attack of section 3 (consult both halves of a linked pair, then undo), with and without a fair, thrown-away coin
added to the partner of the consulted cell. All hidden values enumerated."""
import itertools
def known(scr,h):
    # cells S,R,R2 ; S=(s,h) R=(r,0) R2=(0,t). link R2 with R; R2 records S; consult R,R2 -> s ; then R undoes on S
    pts=[]
    for s,r,t,e1,e2 in itertools.product((0,1),repeat=5):
        S=[s,h];R=[r,0];K=[0,t]
        K[0]^=R[0];R[1]^=K[1]; K[0]^=S[0];S[1]^=K[1]
        g1,g2=R[0],K[0]
        if scr: R[1]^=e1;K[1]^=e2
        R[0]^=S[0];S[1]^=R[1]          # undo by R
        pts.append((g1,g2,S[0],S[1],*R,*K))
    res=[]
    for g in {p[:2] for p in pts}:
        P=[p for p in pts if p[:2]==g]
        res.append((len({p[2] for p in P})==1,len({p[3] for p in P})==1))
    return set(res)
for scr in(0,1): print("coin added:",bool(scr),"-> (q of S known, h readable at S) given the consulted bits:",known(scr,0)|known(scr,1))
