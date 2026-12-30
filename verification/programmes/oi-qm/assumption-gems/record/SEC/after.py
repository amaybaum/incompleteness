import sys
sys.argv=['x','6','1'];src=open('many.py').read().split('for mir in')[0];exec(src)
K={0,2};S=set(Q);cnt=[0,0];cellsbad=set()
for b in (0,1):
    W=world((b,))
    for m in itertools.product(range(-3,4),repeat=3):
        if m in S: continue
        for q in Q:
            D={m};late=False
            for t in range(60):
                if t==20: D=D^{q}
                c={p for d in D if (sum(d)+t)%2==1 for p in nbs(d)}
                D=D^{p for p in c if sum(W(x)^(x in D) for x in nbs(p)) in K}
                if t>=50 and D&S: late=True
            cnt[late]+=1
            if late: cellsbad.add(m)
print('one medium flip (cube -3..3), 20 ticks later one store flip: value right late',cnt[0],'wrong',cnt[1],'; harmful medium cells',len(cellsbad),'of 340')
from collections import Counter
g=Counter();ex={}
for m in range(128):
    F=[m>>k&1 for k in range(7)];J=[(i,F[i+1]-F[i]) for i in range(6) if F[i+1]!=F[i]]
    v=min([abs(i-j) for i,a in J for j,b in J if a!=b],default=None);g[v]+=1
    if v and v>=3: ex.setdefault(v,[]).append([k for k in range(7) if F[k]])
print('g(K) counts',dict(g),ex)
