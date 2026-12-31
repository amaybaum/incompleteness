import math
# closed rings, homogeneous, all states allowed: cells a, m, b1..bg ; free neighbours: aa, mb, bm ; every other pair costs 1
def ring(L,g,Emax):
    w=[1,1,g]; free={(0,0),(1,2),(2,1)}
    tot=[0]*(Emax+1)
    for s in range(3):
        v={t:[0]*(Emax+1) for t in range(3)}; v[s][0]=w[s]
        for i in range(L-1):
            n={t:[0]*(Emax+1) for t in range(3)}
            for p in range(3):
                for t in range(3):
                    c=0 if (p,t) in free else 1
                    for e in range(Emax+1-c): n[t][e+c]+=v[p][e]*w[t]
            v=n
        for p in range(3):
            c=0 if (p,s) in free else 1
            for e in range(Emax+1-c): tot[e+c]+=v[p][e]
    return tot
assert sum(ring(5,3,5))==5**5; print("control total ok")
for L in (5,9,17,33,8,16):
    o=ring(L,3,3); print("ring L",L,[round(math.log(x),2) if x else None for x in o],"formula E=1:",round(math.log(L*(3**(L//2)+3**(L//2+1))),2) if L%2 else "even")
exec(open('t.py').read().split("# control 1")[0])
o=drop(12,1,56); s=[math.log(o[e]) for e in range(0,57,4)]
print("shapes only (labels not readable) L=12, slope per unit E:",[round((s[i+1]-s[i])/4,2) for i in range(len(s)-1)])
