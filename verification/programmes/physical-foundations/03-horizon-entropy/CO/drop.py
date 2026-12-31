# L x L box, outside held in phase 0. Cell: phase 0 (1 state) or phase 1 (q states), energy = number of unlike neighbour links. exact counts Omega(E)
import math,sys
def count(L,q):
    # broken-profile transfer; key: profile bits; value: dict E->count
    st={0:{0:1}}
    for r in range(L):
        for c in range(L):
            new={}
            for p,poly in st.items():
                up=(p>>c)&1; left=(p>>(c-1))&1 if c else 0
                for b in (0,1):
                    e=(b!=up)+(b!=left)+((b!=0) if c==L-1 else 0)+((b!=0) if r==L-1 else 0)
                    np=(p&~(1<<c))|(b<<c); d=new.setdefault(np,{})
                    for E,n in poly.items(): d[E+e]=d.get(E+e,0)+n*(q if b else 1)
            st=new
    tot={}
    for poly in st.values():
        for E,n in poly.items(): tot[E]=tot.get(E,0)+n
    return tot
for q in (1,2,4,16):
    for L in (4,6,8):
        t=count(L,q); assert sum(t.values())==(1+q)**(L*L)
        Es=[E for E in sorted(t) if E<=4*L]
        s={E:math.log(t[E]) for E in Es}
        print('q',q,'L',L,'s(E):',{E:round(s[E],1) for E in Es if E%4==0},'slope at 4L:',round((s[4*L]-s[4*L-4])/4,2),'pred L ln q/8:',round(L*math.log(q)/8,2))
