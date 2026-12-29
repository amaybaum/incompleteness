import json
from collections import Counter
sol=json.load(open('sol3.json'))
ln=lambda a,b:tuple(sorted((a,b,a^b)))
c=lambda q,k:q<<(2*k)
def A(i,j): return [(c(q,i),c(q,j)) for q in (1,2,3)]+[(c(1,i)|c(1,j),c(2,i)|c(2,j))]
def RV(i,j): return [(c(1,i)|c(1,j),c(2,i)|c(2,j)),(c(1,i)|c(2,j),c(2,i)|c(1,j)),(c(1,i),c(1,j)),(c(2,i),c(2,j)),(c(1,i),c(2,j)),(c(2,i),c(1,j))]
nm=lambda n:'(pt %d)'%n
out=''
for key,rels in sol.items():
    i,j=int(key[0]),int(key[1])
    tgt=A(0,1)+A(0,2)+A(1,2)+RV(i,j)
    can={}
    for t in tgt: 
        assert can.get(ln(*t),t)==t; can[ln(*t)]=t
    cnt=Counter(ln(*t) for t in tgt); hs=[]
    for n,(u,v,w) in enumerate(rels):
        L=[(u,v),(u^v,w),(v,w),(u,v^w)]; cs=[]
        for l in L:
            k=ln(*l); cs.append(can.setdefault(k,k[:2])); cnt[k]+=1
        hs.append('  have h%d := asc L %s %s %s %s (by decide +kernel)\n'%(n,nm(u),nm(v),nm(w),' '.join('(pt %d, pt %d)'%q for q in cs)))
    # sum of all = 0 mod 2
    assert all(v%2==0 for v in cnt.values())
    # goal: A sums - rev = 0 ; goal - (sum h) + dbl*two
    # A - rev - sum h  = -(stuff) : write coefficient per line: cA - cR - cH = 2k
    ca=Counter(ln(*t) for t in A(0,1)+A(0,2)+A(1,2)); cr=Counter(ln(*t) for t in RV(i,j)); ch=Counter()
    for (u,v,w) in rels:
        for l in [(u,v),(u^v,w),(v,w),(u,v^w)]: ch[ln(*l)]+=1
    terms=[]
    for k in cnt:
        d=ca[k]-cr[k]-ch[k]; assert d%2==0
        if d: terms.append('(%d) * b (pt %d) (pt %d)'%(d//2,*can[k]))
    out+='theorem formula%s {b : Q3 → Q3 → K} (L : Law b) : opp b 0 1 + opp b 0 2 + opp b 1 2 = reversal b %d %d := by\n'%(key,i,j)+''.join(hs)
    out+='  simp only [opp, reversal, e_x0, e_x1, e_x2, e_p0, e_p1, e_p2, e_y0, e_y1, e_y2, add_lit]\n'
    out+='  linear_combination '+' + '.join('h%d'%n for n in range(len(rels)))+' + ('+' + '.join(terms)+') * two\n'
pairs=set()
for i,j in ((0,1),(0,2),(1,2)):
    pairs|={(c(1,i),c(1,j)),(c(2,i),c(2,j)),(c(1,i),c(2,j)),(c(2,i),c(1,j))}
add=' ∧\n    '.join('pt %d + pt %d = pt %d'%(a,b,a^b) for a,b in sorted(pairs))
t=open('Three.tmpl').read().replace('@FORMULAS@',out).replace('@ADD@',add)
open('Three.lean','w').write(t)
