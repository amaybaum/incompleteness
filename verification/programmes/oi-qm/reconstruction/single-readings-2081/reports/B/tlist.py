# World T (READ/D-worldT) against a list world whose parts are records; exact fractions, D=3
import random; from fractions import Fraction as F; from itertools import product
random.seed(7); z=(F(0),F(0),F(1))
def unit():
    while 1:
        q=[random.randint(-3,3) for _ in range(4)]; n=sum(t*t for t in q)
        if n: break
    a,b,c,d=q
    return tuple(tuple(F(x,n) for x in r) for r in ((a*a+b*b-c*c-d*d,2*(b*c-a*d),2*(b*d+a*c)),(2*(b*c+a*d),a*a-b*b+c*c-d*d,2*(c*d-a*b)),(2*(b*d-a*c),2*(c*d+a*b),a*a-b*b-c*c+d*d)))
mul=lambda R,v:tuple(sum(R[i][j]*v[j] for j in range(3)) for i in range(3)); tr=lambda R:tuple(zip(*R)); dot=lambda u,v:sum(x*y for x,y in zip(u,v))
def world(n,ev):                       # D's rule, whole state
    s={v:z for v in range(1,2**n)}
    for e in ev:
        if e[0]=='p': s[1<<e[1]]=e[2]
        if e[0]=='t': s[1<<e[1]]=mul(e[2],s[1<<e[1]])
        if e[0]=='g':
            _,i,j,R=e; t=dict(s)
            for v in s:
                if v>>i&1: t[v^(1<<j)]=s[v]
            t[1<<i]=mul(R,s[1<<i|1<<j]); t[1<<i|1<<j]=mul(tr(R),s[1<<i]); s=t
    return s
def joint(n,s,U):
    P={}
    for o in product((1,-1),repeat=n):
        tot=F(0)
        for f in range(2**n):
            x=F(1)
            for i in range(n):
                if f>>i&1: x*=o[i]
            for v in s:
                if bin(f&v).count('1')&1: x*=dot(s[v],U[v.bit_length()-1] if v&(v-1)==0 else z)
            tot+=x
        P[o]=tot/2**n
    return P
def local(n,k,rec):                    # what cell k computes from its OWN record only (events of its past)
    s={v:(z,None) for v in range(1,2**n)}
    for (nr,e) in rec:
        if e[0]=='p': s[1<<e[1]]=(e[2],None)
        if e[0]=='t': s[1<<e[1]]=(mul(e[2],s[1<<e[1]][0]),None)
        if e[0]=='g':
            _,i,j,R=e; t=dict(s)
            for v in s:
                if v>>i&1: t[v^(1<<j)]=s[v]
            t[1<<i]=(mul(R,s[1<<i|1<<j][0]),None); t[1<<i|1<<j]=(mul(tr(R),s[1<<i][0]),nr); s=t
    return s[1<<k][0],{s[v][1]:dot(s[v][0],z) for v in s if v>>k&1 and v&(v-1) and s[v][1] is not None}
nz=0;N=0;stale=0
for trial in range(60):
    n=random.choice((2,3,3,4)); ev=[]
    for i in range(n): ev.append(('p',i,mul(unit(),z)))
    for _ in range(random.randint(3,9)):
        if random.random()<.35: ev.append(('t',random.randrange(n),unit()))
        else: i,j=random.sample(range(n),2); ev.append(('g',i,j,unit()))
    rec=[{} for _ in range(n)]
    for nr,e in enumerate(ev):
        if e[0]=='g':
            m={**rec[e[1]],**rec[e[2]],nr:e}; rec[e[1]]=dict(m); rec[e[2]]=dict(m)
        else: rec[e[1]][nr]=e
    stale+=any(len(r)<len(ev) for r in rec)
    U=[mul(unit(),z) for _ in range(n)]; A=joint(n,world(n,ev),U); assert min(A.values())>=0 and sum(A.values())==1
    L=[local(n,k,sorted(rec[k].items())) for k in range(n)]
    seeds={}
    for own,c in L:
        for q,m in c.items(): assert seeds.setdefault(q,m)==m     # all holders of a shared sign agree
    ids=[q for q in sorted(seeds) if seeds[q]!=1]; B={o:F(0) for o in A}
    for sg in product((1,-1),repeat=len(ids)):
        w=F(1); S=dict(zip(ids,sg))
        for q in ids: w*=(1+S[q]*seeds[q])/2
        if not w: continue
        means=[]
        for k,(own,c) in enumerate(L):
            x=dot(own,U[k])
            for q in c: x*=S.get(q,1)
            means.append(x)
        for o in B:
            y=w
            for k in range(n): y*=(1+o[k]*means[k])/2
            B[o]+=y
    assert A==B; N+=1; nz+=len(ids)
print("circuits",N,"all joint probabilities equal; shared signs used",nz,"; circuits where some cell lacks events",stale)
