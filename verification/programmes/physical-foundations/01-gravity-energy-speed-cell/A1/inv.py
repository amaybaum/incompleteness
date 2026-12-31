# additive on-site quantities kept if every cell content may go to every other with equal (energy, energy*velocity)
from itertools import combinations
P=1000003
def rank(rows):
    piv={}
    for r in rows:
        r={k:v%P for k,v in r.items() if v%P}
        while r:
            k=min(r)
            if k in piv:
                f=r[k]; 
                for q,v in piv[k].items():
                    r[q]=(r.get(q,0)-f*v)%P
                    if not r[q]: del r[q]
            else:
                i=pow(r[k],P-2,P); piv[k]={q:v*i%P for q,v in r.items()}; break
    return len(piv)
def go(sp,nmax):
    ch=[(e,(x,y),s) for s,(e,vmax,ax) in sp.items() for x in range(-vmax,vmax+1) for y in range(-vmax,vmax+1) if (not ax or x*y==0)]
    cl={}
    for n in range(1,nmax+1):
        for c in combinations(range(len(ch)),n):
            k=(sum(ch[i][0] for i in c),sum(ch[i][0]*ch[i][1][0] for i in c),sum(ch[i][0]*ch[i][1][1] for i in c)); cl.setdefault(k,[]).append(c)
    rows=[]
    for k,L in cl.items():
        for c in L[1:]:
            r={}
            for i in c: r[i]=r.get(i,0)+1
            for i in L[0]: r[i]=r.get(i,0)-1
            rows.append(r)
    # species number is not kept iff some class changes it
    mix=any(len({sum(ch[i][2]=='A' for i in c) for c in L})>1 for L in cl.values())
    return len(ch),len(ch)-rank(rows),mix
print('A e=1 speeds<=1, B e=2 speeds<=2, up to 2 per cell: channels, kept quantities, species exchange:',go({'A':(1,1,0),'B':(2,2,0)},2))
print('A e=1 speeds<=1, B e=1 speeds<=2, up to 2 per cell:',go({'A':(1,1,0),'B':(1,2,0)},2))
print('control law 1 type (A along x only etc. not modelled): one species, axis speeds 1, up to 2:',go({'A':(1,1,1)},2))
