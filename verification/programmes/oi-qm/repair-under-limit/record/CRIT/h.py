base=[(1,0),(0,1),(0,-1),(-1,0),(0,0)]
CO=[[(-base[(j-k)%5][1],base[(j-k)%5][0]) for j in range(5)] for k in range(4)]
for q in(2,3,5,7,11):
    T={tuple((CO[k][j][0]*a+CO[k][j][1]*b)%q for k in range(4)) for j in range(5) for a in range(q) for b in range(q) if a or b}
    pair=lambda u,v: sum(u[j][0]*v[j][1]-u[j][1]*v[j][0] for j in range(5))
    V=CO+[[(1,0)]*5,[(0,1)]*5]; n=0
    def gate(z,al,be): x,p,X,P=z; return ((x+be*P)%q,(p-al*P)%q,(X+al*x+be*p)%q,P)   # probe (X,P), cell (x,p)
    ok=True
    for s in range(q):
        for x in range(q):
            for p in range(q):
                for P in range(q):
                    z=(x,p,0,P)
                    for g in((s,0),(0,1),(-s,0),(0,-1)): z=gate(z,*g)
                    ok&= z==((x-2*s*P)%q,p,(0)%q,P) or z==((x-2*s*p)%q,p,0,P); n+= z!=((x-2*s*p)%q,p,0,P)
    print(q,'different syndromes',len(T),'of',5*(q*q-1),'zero one',(0,)*4 in T,'; pairings S-S,S-X,S-P all 0:',all(pair(V[a],V[b])==0 for a in range(4) for b in range(6)),'X,P',pair(V[4],V[5]),'; four gates give x-2sp: cases different',n)
