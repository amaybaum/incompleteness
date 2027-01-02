import random, itertools, collections, math
from sympy.combinatorics import Permutation as P, PermutationGroup as PG
random.seed(5)
def name(gens,n):
    o=PG([P(list(g)) for g in gens]).order();return f'A{n}/S{n}' if o>=math.factorial(n)//2 else o
def table(q,n,f):
    pts=list(itertools.product(range(q),repeat=2*n));ix={p:i for i,p in enumerate(pts)}
    r=[ix[tuple(c%q for c in f(list(p)))] for p in pts];assert len(set(r))==len(r);return r
def gens(q,n):
    G=[]
    for c in range(n):
        def sh(v,c=c): v[2*c]+=1;return v
        def tu(v,c=c): v[2*c],v[2*c+1]=v[2*c+1],-v[2*c];return v
        def sq(v,c=c): v[2*c+1]+=v[2*c];return v
        G+=[table(q,n,f) for f in(sh,tu,sq)]
    for a in range(n-1):
        def ga(v,a=a): v[2*a+2]+=v[2*a];v[2*a+1]-=v[2*a+3];return v
        G.append(table(q,n,ga))
    return G
def prod(v): x1,p1,x2,p2,x3,p3=v;return [x1,p1+x2*p3,x2,p2+x1*p3,x3+x1*x2,p3]
def sqg(v): x1,p1,x2,p2=v;return [x1,p1-2*x1*p2,x2+x1*x1,p2]
def lq(v): x1,p1,x2,p2=v;return [x1,p1+x1*x1,x2,p2]
g=gens(2,3);print('q=2, 3 cells: control',name(g,64),'expected',64*1451520,'| with kicked product gate',name(g+[table(2,3,prod)],64))
g=gens(3,2);print('q=3, 2 cells: control',name(g,81),'expected',81*51840,'| with kicked square gate',name(g+[table(3,2,sqg)],81),'| with local p+=x^2',name(g+[table(3,2,lq)],81))
# 4 states, fewer local maps: shifts + turn (8). state = 4*a+b, a=(x,p) as 2x+p
def onb(p,c): return [ (4*p[a]+b if c==0 else 4*a+p[b]) for a in range(4) for b in range(4)]
L=[onb(p,c) for p in([2,3,0,1],[1,0,3,2],[0,2,1,3]) for c in(0,1)]
def mono(g):
    f=[g[4*a+b] for a in range(4) for b in range(4)]
    s=all(g[4*a+b]//4==g[4*a]//4 and g[4*a+b]%4==g[b]%4 for a in range(4) for b in range(4))
    t=all(g[4*a+b]%4==g[4*a]%4 and g[4*a+b]//4==g[b]//4 for a in range(4) for b in range(4));return s or t
def kind(g):
    s=g[0];h=[x^s for x in g]
    if any(h[a^b]!=h[a]^h[b] for a in range(16) for b in range(16)): return 'nonlinear'
    w=lambda u,v:((u>>3&1)&(v>>2&1))^((u>>2&1)&(v>>3&1))^((u>>1&1)&(v&1))^((u&1)&(v>>1&1))
    return 'pairing' if all(w(h[a],h[b])==w(a,b) for a in range(16) for b in range(16)) else 'affine, no pairing'
def limit(G,role,cap):
    """search over plans; knowledge = weights on (state now, content u at start). True = some history names u"""
    inv=[]
    for g in G:
        i=[0]*16
        for a,b in enumerate(g): i[b]=a
        inv.append(i)
    M=[tuple(g) for g in G]+[tuple(i) for i in inv]
    st=[0]*64
    for u in range(4):
        for p in(0,1): st[(4*u+p if role==0 else 4*p+u)*4+u]=1
    st=tuple(st);seen={st};Q=[st];i=0
    while i<len(Q) and len(Q)<cap:
        s=Q[i];i+=1;new=[]
        for m in M:
            t=[0]*64
            for z in range(16): t[4*m[z]:4*m[z]+4]=s[4*z:4*z+4]
            new.append(t)
        for c in(0,1):
            xb,pb=(3,2) if c==0 else(1,0)
            for o in(0,1):
                t=[0]*64
                for z in range(16):
                    if z>>xb&1==o:
                        for u in range(4): t[4*z+u]=s[4*z+u]+s[4*(z^(1<<pb))+u]
                if any(t): new.append(t)
        for t in new:
            d=math.gcd(*t);t=tuple(x//d for x in t)
            if t in seen: continue
            if sum(any(t[u::4]) for u in range(4))==1: return True,len(Q)
            seen.add(t);Q.append(t)
    return (None if i<len(Q) else False),len(Q)
cn=[0]*16
for z in range(16):
    x1,p1,x2,p2=z>>3&1,z>>2&1,z>>1&1,z&1;x2^=x1;p1^=p2;cn[z]=8*x1+4*p1+2*x2+p2
cc=[0]*16
for z in range(16): cc[z]=z^(z>>2&2)
print('controls: pairing gate',kind(cn),limit(L+[cn],0,4000),limit(L+[cn],1,4000),'| copy without kick',kind(cc),limit(L+[cc],0,4000),limit(L+[cc],1,4000))
C=collections.Counter();keep=[]
def samp(k):
    g=list(range(16))
    if k%3==0:
        for _ in range(random.randint(1,4)): i,j=random.sample(range(16),2);g[i],g[j]=g[j],g[i]
    elif k%3==1:
        for r in range(random.randint(1,3)):
            loc=[[0,1,2,3],[2,3,0,1],[1,0,3,2],[3,2,1,0],[0,2,1,3],[3,1,2,0],[1,3,0,2],[2,0,3,1]]
            s=[random.choice(loc) for _ in range(4)]
            g=[ (x//4)*4+s[x//4][x%4] if (r+k//3)%2 else s[x%4][x//4]*4+x%4 for x in g]
    else:                                       # commutes with shifting both cells by a common pattern, else random involution
        i=list(range(16));random.shuffle(i)
        for a in range(0,2*random.randint(1,8),2): g[i[a]],g[i[a+1]]=i[a+1],i[a]
    return g
for k in range(700):
    g=samp(k)
    if mono(g): continue
    r=[limit(L+[g],c,1500)[0] for c in(0,1)]
    v='broken' if True in r else 'limit kept' if r==[False,False] else 'undecided'
    C[(kind(g),v)]+=1
    if v!='broken' and kind(g)!='pairing': keep.append((v,g))
print('4 states, shifts+turn, contact laws g:',dict(C));print(keep[:4])
