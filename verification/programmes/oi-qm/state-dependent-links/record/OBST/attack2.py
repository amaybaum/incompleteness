# find the ticks and cells of the two cheap attacks, then run them in the coordinator's world (well.py)
import sys; sys.path[:0]=['OBST','MAIN']; sys.dont_write_bytecode=True
import itertools, numpy as np
from region import fam,pat,I,ballpts
for T in(4,6,8,16):
    tm=2*T+12 if T<16 else 34; R=T+1; Z=min(R+3,12); P=max(R+Z+2,(tm+R+Z)//2+2); G=fam(P,tm); B=ballpts(R); w=I(pat(G,P,B,(0,0,0),T))
    ps={t:I(pat(G,P,B,(0,0,0),t)) for t in range(tm+1) if t!=T}
    res=[]
    for m in(0,1,2,3):
        for J in itertools.combinations(ps,m):
            v=w
            for t in J: v^=ps[t]
            res.append((v.bit_count(),J))
    res.sort(key=lambda x:(x[0],len(x[1]),x[1])); print(f'T={T}: own link, up to 3 more questions; digits left, ticks:',res[:3], '| only later ticks:',[r for r in res if r[1] and min(r[1])>T][:3])
    one=[]
    for z in itertools.combinations_with_replacement(range(0,Z+1),3):
        if sum(z)>Z: continue
        for t in range(tm+1):
            if (z,t)!=((0,0,0),T): one.append(((I(pat(G,P,B,z,t))^w).bit_count(),z[::-1],t))
    one.sort(); print('    one raw cell: digits left, place, tick:',one[:4])
