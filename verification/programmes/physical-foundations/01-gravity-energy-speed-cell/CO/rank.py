# own check of the 34-channel example: conserved on-site additive quantities
from fractions import Fraction as F
from itertools import combinations
ch=[(1,x,y) for x in(-1,0,1) for y in(-1,0,1)]+[(2,x,y) for x in range(-2,3) for y in range(-2,3)]
cl={}
for n in(0,1,2):
    for c in combinations(range(34),n):
        key=(sum(ch[i][0] for i in c),sum(ch[i][0]*ch[i][1] for i in c),sum(ch[i][0]*ch[i][2] for i in c)); cl.setdefault(key,[]).append(c)
rows=[]; ex=0
for v in cl.values():
    for c in v[1:]:
        r=[F(0)]*34
        for i in c: r[i]+=1
        for i in v[0]: r[i]-=1
        if any(r): rows.append(r)
    ex+= len({tuple(sorted(ch[i][0] for i in c)) for c in v})>1
p={} 
for r in rows:
    for j,q in p.items():
        if r[j]: t=r[j]; r=[a-t*b for a,b in zip(r,q)]
    j=next((i for i,a in enumerate(r) if a),None)
    if j is not None: t=r[j]; p[j]=[a/t for a in r]
print('channels',len(ch),'rank',len(p),'conserved',34-len(p),'classes mixing species',ex)
