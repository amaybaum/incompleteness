# independent check: turn-back law, sparse exact simulation
import itertools, sys
def dirs(d): return [tuple(s if j==i else 0 for j in range(d)) for i in range(d) for s in(1,-1)]
def step(st,d,D):
    out={}
    for n,a in st.items():
        A=sum(a.values())
        nz=[(c,v) for c,v in a.items() if v]
        if A%d==0:
            b={c:A//d-a.get(tuple(-x for x in c),0) for c in D}
        elif len(nz)==1 and abs(nz[0][1])==1: b={tuple(-x for x in nz[0][0]):nz[0][1]}
        else: b=dict(nz)
        for c,v in b.items():
            if v: out.setdefault(tuple(x+y for x,y in zip(n,c)),{})[c]=v
    return out
for d in range(2,7):
    D=dirs(d); o=(0,)*d; st={o:{c:1 for c in D}}; st[o][D[0]]=d; s0=dict(st); ok=True; mx=0
    for k in range(1,31):
        for _ in range(3): st=step(st,d,D); mx=max(mx,len(st))
        ok&= st=={(k,)+(0,)*(d-1):s0[o]}
    print(d,"recurs shifted by one cell every 3 ticks, 30 times:",ok,"largest number of cells",mx,"energy",sum(v*v for v in s0[o].values()),"formula",d*d+2*d-1)
