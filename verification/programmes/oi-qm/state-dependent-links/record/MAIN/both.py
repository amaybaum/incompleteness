"""Own check: under the rounded and the additive law, do prepared surroundings compare both x's and both p's of two sites in one run? And greatest mean S for N pairs."""
import itertools
from fractions import Fraction as F
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
def tick(o,x,rule):
    cells=set(o)|set(x)|{tuple(a+b for a,b in zip(c,e)) for c in x for e in E}
    n={}
    for c in cells:
        s=sum(x.get(tuple(a+b for a,b in zip(c,e)),0) for e in E)
        v=((s+1)//3 if rule=='rounded' else s)-o.get(c,0)
        if v%2: n[c]=1
    return x,n
P,Q,C=(-1,-1,0),(1,1,0),(0,0,0)
for rule in('rounded','additive'):
    for core in({(0,0,0):1,(0,0,-1):1},{(0,0,-1):1},{}):
        seen={}
        for x1,p1,x2,p2 in itertools.product((0,1),repeat=4):
            x=dict(core); o=dict(core); x.update({P:x1,Q:x2}); o.update({P:p1,Q:p2})
            tr=[]
            for t in range(4):
                o,x=tick(o,x,rule); tr.append(x)
            for t in range(4):
                for c in itertools.product((-1,0,1),repeat=3):
                    seen.setdefault((t+1,c),[]).append((tr[t].get(c,0),x1^x2,p1^p2))
        hit={'x':[], 'p':[]}
        for k,v in seen.items():
            for n,i in(('x',1),('p',2)):
                if len({a^b[0] for a,b in((r[i],r) for r in v)})==1: hit[n].append(k)
        print(rule,'core',sorted(core),'| cells showing "x\'s agree":',hit['x'][:3],'| "p\'s agree":',hit['p'][:3])
print('greatest mean S for N pairs, any dependence, no signals (d = shifts up minus down, s = number of shifts):')
for N in range(1,9):
    pts=[(d,d*d-s) for s in range(N+1) for d in range(-s,s+1,2)]
    best=max([F(d) for d,g in pts if g==0]+[F(d1*g2-d2*g1,g2-g1) for d1,g1 in pts for d2,g2 in pts if g1<0<g2])
    print(N,float(2+2*best/N) if N>1 else 4.0,end=' | ')
print()
