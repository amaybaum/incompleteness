import random
from fractions import Fraction as F
sg=lambda v:1-2*(v%2); random.seed(3)
ex=ex8=exf=big=0; mr=99; mx=0; full=0
for it in range(3000):
    n=8; r=random.choice((2,4,6,8)); Z=random.sample(range(n),r)
    R=lambda:[random.randrange(2) for _ in range(n)]
    st=[R(),R(),R(),R()]; g=[random.sample(range(n),n) for _ in(0,1)]
    sc=lambda st,g: sum(sg(st[a][z]^st[2+b][g[a][z]])*(-1 if a&b else 1) for z in Z for a in(0,1) for b in(0,1))
    cur=sc(st,g)
    for _t in range(random.choice((20,40,80))):
        s2=[x[:] for x in st]; g2=[x[:] for x in g]
        if random.random()<.5: s2[random.randrange(4)][random.randrange(n)]^=1
        else:
            p=g2[random.randrange(2)]; i,j=random.sample(range(n),2); p[i],p[j]=p[j],p[i]
        c=sc(s2,g2)
        if c>=cur: st,g,cur=s2,g2,c
    S=F(cur,r); q=st[2:]
    eq=[F(sum(q[0][g[a][z]]==q[1][g[a][z]] for z in Z),r) for a in(0,1)]
    exf+= S>2+2*(eq[0]-eq[1])
    if S<=2: continue
    big+=1; mx=max(mx,S); full+= r==n; m=0
    for b in(0,1):
        T=list(range(n))
        for v in(0,1):
            c=[z for z in range(n) if q[b][z]==v]; c2=c[:]; random.shuffle(c2)
            for x,y in zip(c,c2): T[x]=y
        for a in(0,1):
            m=max(m,F(sum((q[b][g[a][z]]!=q[b][z])+(q[b][g[a][T[z]]]!=q[b][z]) for z in Z),2*r))
    bd=(S-2)/16; ex+=m<bd; ex8+=m<8*bd; mr=min(mr,m/bd)
print("P7 S>2:",big,"(from completely even starts:",full,") largest S",mx,"exceptions",ex,"control factor 1:",ex8,"smallest ratio",mr,"formula exceptions",exf)
