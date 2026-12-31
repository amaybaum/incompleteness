"""writes OneCell.lean. bit i = 6(x+1)+2y+z of the box x in {-1,0}, y in {0,1,2}, z in {0,1}."""
cells=[(x,y,z) for x in(-1,0) for y in range(3) for z in(0,1)]; ix={r:i for i,r in enumerate(cells)}
nb=[[ix[s] for s in((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1)) if s in ix] for x,y,z in cells]
tab=[sum((2<=sum(b>>j&1 for j in nb[i])<=4)<<i for i in range(12)) for b in range(4096)]
T=sum(t<<(12*b) for b,t in enumerate(tab))
def it(a,b,n):
    for _ in range(n): a,b=b,a^tab[b]
    return a,b
S=2; par=[(x+y+z)%2 for x,y,z in cells]; ev=sum(1<<i for i in range(12) if par[i]==par[S]); od=4095^ev
rest=4095&~(1<<0)&~(1<<3)
Lc={0:set(),1:set()};Lp={0:set(),1:set()}
for u in range(32):
    for v in range(32):
        a,b=it(64|u<<7,64|v<<7,11); assert not (a|b)&63
        for p in(0,1):
            for c in(0,1):
                P,C=it(a|p<<S,b|c<<S,2)
                assert ((P|P>>3)&1,(C|C>>3)&1)==(c,p)
                Lc[c].add(((C&ev)|(P&od))&rest); Lp[p].add(((P&ev)|(C&od))&rest)
assert not Lc[0]&Lc[1] and not Lp[0]&Lp[1]
DC=sum(1<<v for v in Lc[1]);DP=sum(1<<v for v in Lp[1])
s=open('OneCell.tmpl').read()
s=s.replace('@T',hex(T)).replace('@DC',hex(DC)).replace('@DP',hex(DP)).replace('@EV',str(ev)).replace('@OD',str(od)).replace('@REST',str(rest))
s=s.replace('@NBS',', '.join(' + '.join(f'bt n {j}' for j in l) for l in nb))
s=s.replace('@IDX',' ∨ '.join(f'(x = {x} ∧ y = {y} ∧ z = {z})' for x,y,z in cells))
s=s.replace('@PAT',' | '.join(['⟨rfl, rfl, rfl⟩']*12))
s=s.replace('@INCELL','\n'.join(f'    · exact .trans (by simp [step, emb, In, cnt, nbs, bt, xorswap]) (g {i} (by decide)).symm' for i in range(12)))
open('OneCell.lean','w').write(s)
