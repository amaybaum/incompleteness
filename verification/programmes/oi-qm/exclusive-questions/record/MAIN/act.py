"""Coordinator's independent check of the builder's joint act: rounded rule, q=2, torus 8^3.
Start: every outside cell has exactly one known digit. x>=1: the digit of world 1 (even site: now, odd site: before); other cells: the digit of world 2.
Known digits 0 except now(2,0,0)=before(3,0,0)=before(-2,0,0)=1. All partner digits are random."""
import random, itertools
L=8; q=2; random.seed(7)
S=list(itertools.product(range(-3,5),repeat=3)); W=lambda a:(a+3)%L-3
def nb(n):
    for i in range(3):
        for e in(1,-1):
            m=list(n); m[i]=W(m[i]+e); yield tuple(m)
N={n:list(nb(n)) for n in S}
def step(rule,now,bef):
    if rule=='round': return {n:((sum(now[m] for m in N[n])+1)//3-bef[n])%q for n in S}
    return {n:(sum(now[m] for m in N[n])-bef[n])%q for n in S}
r=(0,0,0); C=[(1,0,0),(0,0,0)]; D=[(2,0,0),(-1,0,0)]
def run(rule):
    seen={'C':{}, 'D':{}}
    for trial in range(60):
        rn={n:random.randrange(q) for n in S}; rb={n:random.randrange(q) for n in S}
        now=dict(rn); bef=dict(rb)
        for n in S:
            if n==r: continue
            even=sum(n)%2==0; one = n[0]>=1
            if even==one: now[n]=0      # world 1 & even -> now ; world 2 & odd -> now
            else: bef[n]=0
        assert (sum((2,0,0))%2==0)
        now[(2,0,0)]=1; bef[(3,0,0)]=1; bef[(-2,0,0)]=1
        for v in range(q):
            for w in range(q):
                now[r]=v; bef[r]=w
                a=step(rule,now,bef); b=step(rule,a,now)
                for nm,reg in(('C',C),('D',D)):
                    key=tuple((b[c],a[c]) for c in reg); seen[nm].setdefault(key,set()).add((v,w))
    return {k:max(len(s) for s in d.values()) for k,d in seen.items()}
for rule in('round','add'): print(rule,'largest number of (x,p) pairs left open by region C, D (1 = the pair is given):',run(rule))
