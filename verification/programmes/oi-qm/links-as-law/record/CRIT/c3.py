# worlds with one link entry. Written in: the winning table f, blank link, even shared digits k.
import itertools, random
from collections import Counter
from fractions import Fraction as F
R=[r for r in itertools.product((0,1),repeat=3) if sum(r)%2==0]; C=[c for c in itertools.product((0,1),repeat=3) if sum(c)%2==1]
def pick(S,pos,val,bit): return [s for s in S if s[pos]==val][bit]
def askA(r,k,LB): return R[k%4] if LB==0 else pick(R,(LB-1),C[k%4][r],k//4)
def askB(c,k,LA): return C[k%4] if LA==0 else pick(C,(LA-1),R[k%4][c],k//4)
def play(r,c,k,order,LA=0,LB=0):
    if order=='AB': a=askA(r,k,LB); LA=(LA+r+1)%4; b=askB(c,k,LA)
    elif order=='BA': b=askB(c,k,LA); LB=(LB+c+1)%4; a=askA(r,k,LB)
    else: a=askA(r,k,LB); b=askB(c,k,LA)   # same tick, both see the old link
    return a,b
for order in('AB','BA','same tick'):
    w=F(sum(a[c]==b[r] for r in range(3) for c in range(3) for k in range(8) for a,b in[play(r,c,k,order)]),72)
    sig=max(abs(x-y) for c in range(3) for D in[[Counter(play(r,c,k,order)[1] for k in range(8)) for r in range(3)]] for d in D for e in D for s in C for x,y in[(F(d[s],8),F(e[s],8))])
    sigA=max(abs(x-y) for r in range(3) for D in[[Counter(play(r,c,k,order)[0] for k in range(8)) for c in range(3)]] for d in D for e in D for s in R for x,y in[(F(d[s],8),F(e[s],8))])
    print('blank link',order,'wins',w,'signal to B',sig,'to A',sigA)
for order in('AB','BA'):
    w=F(sum(a[c]==b[r] for r in range(3) for c in range(3) for k in range(8) for LA in range(4) for LB in range(4) for a,b in[play(r,c,k,order,LA,LB)]),72*16)
    print('completely even link',order,'wins',w, float(w))
# same kind of link, other table: a+b = r*c
E=lambda r,c,mode: sum((-1)**(k+(k^(r*c if mode else 0))) for k in(0,1))/2
print('same link, table r*c: S =',E(0,0,1)+E(0,1,1)+E(1,0,1)-E(1,1,1),'; link not read: S =',E(0,0,0)+E(0,1,0)+E(1,0,0)-E(1,1,0))
# even start, random one-to-one acts, best answers of A: bound 8/9
random.seed(5)
def best(N,T,G,start):
    s=F(0)
    for r in range(3):
        for z in start:
            row=[T[G[r][z]][c][r] for c in range(3)]
            s+=F(3 if sum(row)%2==0 else 2,3)
    return s/(3*len(start))
mx=0;cnt=0;mb=0;over=0
for _ in range(20000):
    N=random.choice((2,4,6,8)); T=[[random.choice(C) for c in range(3)] for z in range(N)]
    G=[random.sample(range(N),N) for r in range(3)]
    v=best(N,T,G,range(N)); mx=max(mx,v); cnt+=1
    u=best(N,T,G,range(N//2)); mb=max(mb,u); over+=u>F(8,9)
print('random worlds',cnt,'even start: best',mx,'| CONTROL half the states empty at the start: best',mb,'above 8/9 in',over)
