import itertools as I
from collections import defaultdict
B=(0,1);S=list(I.product(B,repeat=3)) # (x,p,b)
ix={s:i for i,s in enumerate(S)}
w=lambda u,v:(u[0]*v[1]+u[1]*v[0])%2
sh=[(1,0),(0,1),(1,1)]
def pairpart(f,b):
    # affine and pairing-preserving in z at fixed b?
    z=lambda x,p:f[ix[x,p,b]][:2]
    o=z(0,0);d=lambda a:tuple((i+j)%2 for i,j in zip(z(*a),o))
    a,c,e=d((1,0)),d((0,1)),d((1,1))
    return e==tuple((i+j)%2 for i,j in zip(a,c)) and w(a,c)==1
weak=strong=reach=0;gent=tuple((x,p,(b+x)%2) for x,p,b in S);gw=gs=False
for f in I.permutations(S):
    if not(pairpart(f,0) and pairpart(f,1)):continue
    weak+=1;gw|=f==gent
    r=any(f[ix[x,p,b]][2]!=f[ix[0,0,b]][2] for x,p,b in S)
    if not r: strong+=1;gs|=f==gent
print('E1 weak',weak,'contains gentle:',gw,'| strong',strong,'contains gentle:',gs)
# E2: functionals as bit vectors over (x1,p1,x2,p2); present W=<x1,p1,x2>, x2 = bare b
W4=lambda u,v:(u[0]*v[1]+u[1]*v[0]+u[2]*v[3]+u[3]*v[2])%2
V=list(I.product(B,repeat=4));sp=[]
for m in I.product(V[1:],repeat=4):
    if W4(m[0],m[1])==1 and W4(m[2],m[3])==1 and all(W4(m[i],m[j])==0 for i in(0,1) for j in(2,3)): sp.append(m)
R={m[:3] for m in sp if all(v[3]==0 for v in m[:3])}
P=[v for v in V if v[3]==0]
iso={m for m in I.product(P,repeat=3) if W4(m[0],m[1])==1 and W4(m[0],m[2])==0 and W4(m[1],m[2])==0 and m[2]!=(0,0,0,0)}
g=((1,0,0,0),(0,1,0,0),(1,0,1,0))
print('E2 whole maps',len(sp),'restrictions',len(R),'bracket-keeping maps of present digits',len(iso),'equal:',R==iso,'| gentle in either:',g in R or g in iso)
# E3
E=None;sl=(E,0,1)
def strip(st):
    x,s,m,c=st
    return (x,m,s,c) if (s is E)!=(m is E) else st
def copy(st):
    x,s,m,c=st
    return (x,s,m,(c+x)%2) if s is E else st
A=list(I.product(B,sl,sl,B))
one=len({strip(a) for a in A})==len(A)==len({copy(a) for a in A})
ok=all(strip(copy(strip((x,p,E,c))))==(x,p,E,(c+x)%2) for x in B for p in B for c in B)
bad=sum(1 for x in B for p in B for c in B for h in sl if (lambda t:strip((t[0],t[1],h,t[3]))[1])(copy(strip((x,p,E,c))))==p)
print('E3 one-to-one',one,'strip-copy-strip = gentle on all whole pairs:',ok,'| mover exchanged: restored in',bad,'of 24')
# E4
def best(readh):
    T=defaultdict(lambda:defaultdict(int))
    for x1,p1,h in I.product(B,repeat=3):
        f=h if readh else 0          # fact: copy of the arriving loose half
        x2,p2=0,h                    # join to a known bare digit
        x2=(x2+x1)%2;p1_=(p1+p2)%2   # pairing-keeping gate
        a=x2                         # split pair 2, x stays, half leaves
        p1_=(p1_+f)%2                # shift by a fact
        T[(a,p1_,f)][(x1,p1)]+=1     # turn and split the record
    return sum(max(v.values()) for v in T.values())/8
print('E4 best chance to name (x,p): arriving half read',best(True),'| not read',best(False))
