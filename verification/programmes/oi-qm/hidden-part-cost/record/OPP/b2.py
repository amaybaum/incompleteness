import random, math
from fractions import Fraction as F
from bell import run,base,pair
from collections import defaultdict
tot=defaultdict(lambda: defaultdict(F))
for on,pr in((1,F(2,5)),(0,F(3,5))):
    def pl(w): pair(w);w.cp('R','b');w.link('R','b','y',on);w.cp('R','b');w.cp('u','y');w.turn('R');w.cp('R','d')
    o,N=run(['R','b','u','y','d'],{**base,('x','b'):0,('x','d'):0},pl,['y','d'])
    for (s,st),n in o.items(): tot[s][st]+=pr*F(n,N)
print('hidden link chance 2/5: certain',sum(sum(q.values()) for q in tot.values() if len(q)==1),'best guess',sum(max(q.values()) for q in tot.values()))
# info check: random no-signal worlds: table A(l,b); law mu with equal mean for b=0,1 ; knowledge channel K|l random
rng=random.Random(3); h=lambda P:-sum(p*math.log2(p) for p in P if p>0); worst=0;bad=0;n=0
while n<4000:
    m=rng.randint(2,6); half=[rng.random() for _ in range(m)]
    # pair states so that A(.,0) and A(.,1) have the same mean: states i, i' with swapped answers
    st=[];mu=[]
    for q in half:
        s=(rng.randint(0,1),rng.randint(0,1)); st+=[s,s[::-1]]; mu+=[q,q]
    Z=sum(mu);mu=[q/Z for q in mu]; k=rng.randint(2,4); sharp=rng.choice((1,3,9))
    ch=[]
    for _ in mu:
        r=[rng.random()**sharp for _ in range(k)];ch.append([v/sum(r) for v in r])
    PK=[sum(mu[i]*ch[i][j] for i in range(len(mu))) for j in range(k)]
    know=h(PK)-sum(mu[i]*h(ch[i]) for i in range(len(mu)))
    sent=0
    for j in range(k):
        p=[sum(mu[i]*ch[i][j]*st[i][b] for i in range(len(mu)))/PK[j] for b in(0,1)]
        sent+=PK[j]*(h([sum(p)/2,1-sum(p)/2])-sum(h([q,1-q]) for q in p)/2)
    n+=1; bad+=sent>know+1e-12; worst=max(worst,sent/know if know>1e-9 else 0)
print('info sent <= known: exceptions',bad,'of',n,'largest ratio',round(worst,3))
