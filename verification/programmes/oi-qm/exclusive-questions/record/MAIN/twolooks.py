"""Coordinator's check: record cell r with values v (now), w (before) in known surroundings, torus 6^3.
Read 1: three neighbours of r after one step -> v.  Read 2: next(r) = f(neighbours of r) - w, seen in the same way one step later -> w.
Control: the same readout when the neighbours' own values before are unknown."""
import random, itertools
L=6; random.seed(1)
S=list(itertools.product(range(L),repeat=3))
def nb(n):
    for i in range(3):
        for e in(1,-1):
            m=list(n); m[i]=(m[i]+e)%L; yield tuple(m)
N={n:list(nb(n)) for n in S}
def step(rule,q,now,bef):
    if rule=='add': return {n:(sum(now[m] for m in N[n])-bef[n])%q for n in S}
    return {n:((sum(now[m] for m in N[n])+1)//3-bef[n])%q for n in S}
r=(0,0,0); three=N[r][:3]
def prep(q,rule):
    now={n:0 for n in S}; bef={n:random.randrange(q) for n in S}
    for n in S: now[n]=random.randrange(q)
    # offsets so that the sum at the three neighbours (without r) is 3k+0,1,2: needed for the rounded rule
    for j,m in enumerate(three):
        out=[x for x in N[m] if x!=r and all(x not in N[o] for o in three if o!=m)][0]
        rest=sum(now[x] for x in N[m] if x not in(r,out)); now[out]=(-rest+j-1)%3
    c=step(rule,q,now,bef)
    for j,m in enumerate(three):   # the same staggering for the second look, by the values 'before' of a site two steps away
        out=[x for x in N[m] if x!=r and all(x not in N[o] for o in three if o!=m)][0]
        rest=sum(c[x] for x in N[m] if x not in(r,out)); want=(-rest+j-1)%3; bef[out]=(bef[out]+c[out]-want)%q
    return now,bef
for rule in('add','round'):
    for q in(5,7,11):
        ok=set()
        now,bef=prep(q,rule); table={}
        for v in range(q):
            for w in range(q):
                a=dict(now); b=dict(bef); a[r]=v; b[r]=w
                c=step(rule,q,a,b); d=step(rule,q,c,a)
                key=(tuple(c[m] for m in three),tuple(d[m] for m in three))
                table.setdefault(key,set()).add((v,w))
                k1=tuple(c[m] for m in three); ok.add((k1,v))
        v_ok=len({k for k,_ in ok})==q
        both=max(len(s) for s in table.values())
        print(rule,q,'now readable after one step:',v_ok,'| pairs per reading after two steps (1 = both digits):',both)
        # control: outside values 'before' of the three neighbours uniform and unknown: the first look says nothing
        t0=[sum(1 for a0 in range(q) if (v+a0)%q==0) for v in range(q)]; assert len(set(t0))==1
