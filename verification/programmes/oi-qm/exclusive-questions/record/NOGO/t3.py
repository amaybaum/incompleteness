# cubic lattice, q=2, rounded law, T=3: exact joint fact although no outside cell is known in both digits
from t import *
random.seed(5)
o=(0,0,0);e=(1,0,0);v=lambda a,b=0,c=0:(a,b,c)
par=lambda s:sum(s)%2
SA=ball(cube,v(3),3)-{o}; SB=ball(cube,v(-2),3)-{o,e}
print('overlap of the two known sets:',SA&SB)
Z=ball(cube,o,7)
R=[[v(2),v(-1)],[v(3),v(-2)]]
def start(law):
    # family A: even now / odd before.  family B: odd now / even before.  unknown digits random
    now={s:random.randrange(2) for s in Z};bef={s:random.randrange(2) for s in Z}
    def sA(s,x): (bef if par(s) else now)[s]=x
    def sB(s,x): (now if par(s) else bef)[s]=x
    for s in SA: sA(s,0)
    for s in SB: sB(s,0)
    now[o]=bef[o]=0
    return now,bef
def good(now,bef,law):
    res=[]
    for RR in R:
        seen={}
        for x in (0,1):
            for p in (0,1):
                now[o]=x;bef[o]=p; seen.setdefault(cells(law,2,cube,now,bef,RR,3),set()).add((x,p))
        res.append(len(seen)==4)
    return all(res)
# search over the known digits with random unknowns; then test the found start against all values of the unknown digits that can matter
import time
found=None
law='round'
KA=[(('b' if par(s) else 'n'),s) for s in SA]; KB=[(('n' if par(s) else 'b'),s) for s in SB]
def want(now,bef):   # the six passing conditions, each a sum of five that must be 1 or 4; one blocking condition 2 or 3
    m={};E=lambda s,t:ev('round',2,cube,now,bef,s,t,m)
    now[o]=0;bef[o]=0
    f=lambda s,t,ex:sum(E(k,t) for k in cube(s) if k!=ex)
    c=[f(e,0,o)in(1,4),f(v(2),1,e)in(1,4),f(v(3),2,v(2))in(1,4),
       f(v(-1),1,o)in(1,4),f(v(-2),2,v(-1))in(1,4),sum(now[k] for k in cube(o) if k!=e)in(2,3)]
    return sum(c)
tries=0
while not found and tries<4000:
    tries+=1
    now,bef=start(law)
    for w,s in KA+KB: (now if w=='n' else bef)[s]=random.randrange(2)
    if want(now,bef)==6: found=(now,bef)
print('tries',tries,'found',bool(found))
now,bef=found
K={(w,s) for w,s in KA+KB}
print('cells known in both digits:',sum((('n',s) in K) and (('b',s) in K) for s in Z))
ok=0;dec=[set(),set(),set(),set()]
D=[(v(2),2),(v(3),3),(v(-1),2),(v(-2),3)]
for i in range(100):
    n2={s:(now[s] if ('n',s) in K else random.randrange(2)) for s in Z};b2={s:(bef[s] if ('b',s) in K else random.randrange(2)) for s in Z}
    n2[e]=i%2      # the only unknown digit inside the two cones
    ok+=good(n2,b2,law)
    ta=[]
    for x in (0,1):
        for p in (0,1):
            n2[o]=x;b2[o]=p;m={};ta.append([ev(law,2,cube,n2,b2,s,t,m) for s,t in D])
    for z in range(4): dec[z].add(tuple(r[z] for r in ta))
print('rounded, T=3: both digits readable in {2e1,-e1} and in {3e1,-2e1}:',ok,'of 100 fillings of the unknown digits')
# additive control, same knowledge: exact linear algebra for the whole content
n0={s:0 for s in Z};b0={s:0 for s in Z}
def vec(): return [z for RR in R for c in cells('add',2,cube,n0,b0,RR,3) for z in c]
def resp(d,s): d[s]^=1;r=vec();d[s]^=1;return r
near=ball(cube,o,6)
U=[resp(d,s) for w,d in(('n',n0),('b',b0)) for s in near if s!=o and (w,s) not in K]
rx,rp=resp(n0,o),resp(b0,o)
for g,RR in enumerate(R):
    piv=[];left=set()
    for i in range(4*g,4*g+4):
        u=sum(c[i]<<j for j,c in enumerate(U));r=rx[i]|rp[i]<<1
        for pu,pr in piv:
            if u^pu<u:u^=pu;r^=pr
        if u:piv.append((u,r));piv.sort(reverse=True)
        elif r:left.add({1:'x',2:'p',3:'x+p'}[r])
    print('additive, same knowledge, region',g+1,'fixes',sorted(left))
print('digits 2e1@2, 3e1@3, -e1@2, -2e1@3 as tables over (x,p)=00,01,10,11, all fillings:',[sorted(d) for d in dec])
