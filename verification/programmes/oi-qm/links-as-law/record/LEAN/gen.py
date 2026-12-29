s=open('Absorb.lean').read()
s=s.replace("""Prod.ext rfl h
    rw [if_pos e, if_pos h]; ring""","""Prod.ext rfl h
      rw [if_pos e, if_pos h]; ring""")
s=s.replace("(n' z') := (next_sum ..).symm","(n' z') :=\n          (next_sum pB (B (τ hb)) o m fun z' => alone pB B τ l (o :: hb) (n' z')).symm")
s=s.replace("""n' hn'
      _ = _ := next_sum ..""","""n' hn'
      _ = _ := next_sum pB (B (τ hb)) o m fun z' => alone pB B τ l (o :: hb) z'""")
s=s.replace("""          exact next_sum ..
""","""          exact next_sum pB (B (τ hb)) o _ fun z => alone pB B τ l (o :: hb) z
""")
open('Absorb.lean','w').write(s)
import itertools
N=[[2],[5],[8],[0,2,4,5,7,8,9],[4,5,7,8,9],[0,2,3,4,7,8,9],[0,2,4,5,6,7,9],[7,8],[1,2,7,8],[4,5,7,8],[],[],[],[],[]]
C=[[]]*10+[[2,3,4],[0],[1,2,3,4],[3,4],[3]]
G=[(0,4,11,1,3,9),(0,5,12,2,3,10),(0,7,13,1,6,10),(0,8,14,2,6,9),(1,5,14,2,4,13),(1,8,12,2,7,11),(3,7,14,4,6,12),(3,8,13,5,6,11),(4,8,10,5,7,9),(9,12,13,10,11,14)]
L=[(1,4,5),(1,8,9),(1,12,13),(2,4,6),(2,8,10),(2,12,14),(3,4,7),(3,8,11),(3,12,15),(5,10,15),(5,11,14),(6,9,15),(6,11,13),(7,9,14),(7,10,13)]
b=lambda r:sum(1<<i for i in r)
g=[b(x) for x in G]
rel=[c for c in itertools.combinations(range(10),4) if 0 in c and g[c[0]]^g[c[1]]^g[c[2]]^g[c[3]]==0]
print(rel)
tl={'t1':[3,4,5,0,1,2,6,7,8,11,12,9,10,14,13],'t2':[1,0,2,4,3,5,7,6,8,11,13,9,14,10,12],'c':[0,9,10,3,4,5,6,14,13,1,2,11,12,8,7]}
tg={'t1':[0,1,6,7,4,8,2,3,5,9],'t2':[0,4,2,5,1,3,6,8,7,9],'c':[0,1,3,2,8,9,6,7,4,5]}
c=rel[0]
d={'LA':[l[0] for l in L],'LB':[l[1] for l in L],'SQ':g,'NTAB':[0]+[b(r) for r in N],'CTAB':[b(r) for r in C]}
for i,k in enumerate(('t1','t2','c'),1):
    d['TL%d'%i]=tl[k]; d['TI%d'%i]=[tl[k].index(j) for j in range(15)]; d['TG%d'%i]=tg[k]
t=open('Two.tmpl').read()
for k,v in d.items(): t=t.replace('@'+k+'@',str(v))
for i in range(4): t=t.replace('@R%d@'%i,str(c[i]))
assert '@' not in t
open('Two.lean','w').write(t)
