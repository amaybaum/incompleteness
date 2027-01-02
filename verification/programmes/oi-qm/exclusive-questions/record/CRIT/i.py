# forward check: all sites known at moment 0, site 2e also at moment -2; law run forward with random numbers
from h import *
d=(2,0,0); rng=random.Random(8); N=17
for q in (2,3,5):
    s=S(q,2,[[(plus(d,k),1) for k in D]]); B,C=hunt(s,[0,1],rng,3)
    ys=[(w,s.write(w,X)) for X in (B,C) for w in (0,1)]; good=not B&C
    val=[]
    for sd in range(40):
        g=np.random.default_rng(sd); u0=np.random.default_rng(99).integers(0,q,(N,)*3); v0=g.integers(0,q,(N,)*3); u0[O]=g.integers(0,q)
        # site 2e at moment -2 = sum of the six "before" minus own "now": fixed to 1
        f=plus(d,D[0]); v0[f]=0; v0[f]=(1+u0[d]-sum(int(v0[plus(d,k)]) for k in D))%q
        u,v=u0,v0
        for _ in range(2): u,v=(sum(np.roll(u,j,i) for i in range(3) for j in(1,-1))-v)%q,u
        val.append([(sum(int(y[i])*int((u,v)[k][c]) for i,(c,k) in enumerate(s.cells) if y[i])-int((u0,v0)[w][O]))%q for w,y in ys])
    print("q",q,"cells",len(B),len(C),"disjoint and four readings right up to fixed numbers:",good and all(a==val[0] for a in val),"cell sets overlap avoided sites ok",not (s.supp(ys[0][1])|s.supp(ys[1][1]))&B)
