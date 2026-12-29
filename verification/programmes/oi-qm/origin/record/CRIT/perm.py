# laws that need not be linear: cells with 3 and 4 states, all local maps
import random, itertools, collections, math
from sympy.combinatorics import Permutation as P, PermutationGroup as PG
random.seed(3)
def loc(d):
    def on(p,c): return [ (p[a]*d+b if c==0 else a*d+p[b]) for a in range(d) for b in range(d)]
    t=[1,0]+list(range(2,d)); r=list(range(1,d))+[0]
    return [on(p,c) for p in(t,r) for c in(0,1)]
def mul(a,b): return tuple(a[i] for i in b)          # a after b
def oneway(gens,d):                                   # keeps "state of cell c" as a block system
    for c in(0,1):
        f=(lambda i:i//d) if c==0 else (lambda i:i%d)
        if all(len({f(g[i]) for i in range(d*d) if f(i)==s})==1 for g in gens for s in range(d)): return True
    return False
def mono(g,d):
    a=all(g[a*d+b]//d==g[a*d]//d and g[a*d+b]%d==g[b]%d for a in range(d) for b in range(d))
    b=all(g[a*d+b]%d==g[a*d]%d and g[a*d+b]//d==g[b]//d for a in range(d) for b in range(d)); return a or b
def lin2(g):  # affine over bits? keeps pairing?
    s=g[0]; h=[x^s for x in g]
    if any(h[a^b]!=h[a]^h[b] for a in range(16) for b in range(16)): return None
    w=lambda u,v:bin((u&(((v&5)<<1)|((v&10)>>1)))).count('1')&1
    return 'pairing' if all(w(h[a],h[b])==w(a,b) for a in range(16) for b in range(16)) else 'affine'
# d=3: every g in S9 up to double cosets
d=3;L=loc(3);el={tuple(range(9))};q=list(el)
for x in q:
    for g in L:
        y=mul(g,x)
        if y not in el: el.add(y);q.append(y)
seen=set();C=collections.Counter()
for g in itertools.permutations(range(9)):
    if g in seen: continue
    for a in el:
        t=mul(a,g)
        for b in el: seen.add(mul(t,b))
    C[(PG([P(list(x)) for x in L+[list(g)]]).order(),'no contact' if mono(g,3) else 'contact, one-way' if oneway([g],3) else 'contact both ways')]+=1
print('d=3 all g in S9: (order of group, type): number of double cosets',dict(C))
# contact with a wholly known helper b=0 for d=3: can a be read with a left recoverable? (a,0)->(a',b'): is there a law without it
d=4;L=loc(4);C=collections.Counter()
def samp(k):
    if k%4==0: g=list(range(16));random.shuffle(g);return g
    if k%4==1:                                  # a few swaps after a product
        g=list(range(16))
        for _ in range(random.randint(1,4)): i,j=random.sample(range(16),2);g[i],g[j]=g[j],g[i]
        return g
    if k%4==2:                                  # controlled local maps, both directions in turn
        g=list(range(16))
        for r in range(random.randint(1,2)):
            s=[random.sample(range(4),4) for _ in range(4)]
            g=[ (x//4)*4+s[x//4][x%4] if (r+k//4)%2 else s[x%4][x//4]*4+x%4 for x in g]
        return g
    while 1:                                    # affine
        b=[random.randrange(1,16) for _ in range(4)];h=[0]*16
        for i in range(16):
            for j in range(4):
                if i>>j&1:h[i]^=b[j]
        if len(set(h))==16:return h
for k in range(1200):
    g=samp(k);o=PG([P(x) for x in L+[g]]).order()
    ty='no contact' if mono(g,4) else 'one-way' if oneway([g],4) else (lin2(g) or 'not affine')
    C[(ty,'A16/S16' if o>=math.factorial(16)//2 else o)]+=1
print('d=4, 1200 g: (type of g, order of group):',{str(k):v for k,v in sorted(C.items(),key=str)})
g=samp(3)
sp=[x if not (x>>0&1) else x for x in range(16)]
cn=[ (x^((x>>2&1)<<0)) ^ (((x>>1)&1)<<3) for x in range(16)]   # x1+=x2, p2+=p1 (bits x1 p1 x2 p2)
print('control pairing gate:',lin2(cn),PG([P(x) for x in L+[cn]]).order(),'= 16*720 =',16*720)
C=collections.Counter()
for k in range(40):
    g=list(range(25));random.shuffle(g)
    if k%2:
        s=[random.sample(range(5),5) for _ in range(5)];u=[random.sample(range(5),5) for _ in range(5)]
        g=[(x//5)*5+s[x//5][x%5] for x in range(25)];g=[u[x%5][x//5]*5+x%5 for x in g]
    o=PG([P(x) for x in loc(5)+[g]]).order();C['A25/S25' if o>=math.factorial(25)//2 else o]+=1
print('d=5, 40 g:',dict(C))
