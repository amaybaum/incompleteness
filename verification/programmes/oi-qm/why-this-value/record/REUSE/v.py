import itertools as I, random
from fractions import Fraction as F
# even start on ALL cells (u,w,a,b); A shows u at time 1; one-to-one step u'=w, w'=u+ab; B shows w' at time 2; settings are read off cells a,b
st=list(I.product((0,1),repeat=4)); step=lambda z:(z[1],(z[0]+z[2]*z[3])%2,z[2],z[3])
print('one-to-one',len({step(z) for z in st})==16)
def E(f,a,b): 
    s=[z for z in st if z[2:]==(a,b)]; return F(sum((-1)**f(z) for z in s),len(s))
c=lambda z:z[0]^step(z)[1]
print('settings read off cells: S =',E(c,0,0)+E(c,0,1)+E(c,1,0)-E(c,1,1),'B alone:',[E(lambda z:step(z)[1],a,b) for a in(0,1) for b in(0,1)])
def E2(i,j): return F(sum((-1)**(z[0]^((z[0]+(z[2]^i)*(z[3]^j))%2)) for z in st),16)
print('settings chosen outside, added to the same even cells: S =',E2(0,0)+E2(0,1)+E2(1,0)-E2(1,1))
# both results kept in cells at the end, everything even: random one-to-one maps, A,B,a,b four cells of the final state
random.seed(3); full=list(I.product((0,1),repeat=6)); m=0
for t in range(300):
    p=full[:];random.shuffle(p)
    e={k:sum((-1)**(z[0]^z[1]) for z in p if z[2:4]==k) for k in I.product((0,1),repeat=2)}; m=max(m,*map(abs,e.values()))
print('results and settings all kept in cells at the end: largest correlation',m)
# CRIT 1: S/8 bound and even start S<=2, own code
def world(even):
    n=16; z0=range(n) if even else random.sample(range(n),5)
    g=[random.sample(range(n),n) for _ in(0,1)]; q=[[random.choice((1,-1)) for _ in range(n)] for _ in(0,1)]
    e0=sum(abs(q[0][g[0][z]]+q[1][g[0][z]]) for z in z0); e1=sum(abs(q[0][g[1][z]]-q[1][g[1][z]]) for z in z0)
    ch=max(sum(q[b][g[a][z]]!=q[b][z] for z in z0) for a in(0,1) for b in(0,1)); N=len(z0)
    return F(e0+e1,N),F(ch,N)
for ev in(True,False):
    r=[world(ev) for _ in range(4000)]; print('even' if ev else 'uneven','largest S',max(s for s,_ in r),'S>2:',sum(s>2 for s,_ in r),'breaks of (S-2)/8:',sum(c<(s-2)/8 for s,c in r),'smallest ratio',min([c/((s-2)/8) for s,c in r if s>2],default=None))
