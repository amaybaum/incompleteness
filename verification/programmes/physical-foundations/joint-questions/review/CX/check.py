"""CX: exact checks (Fractions; vectors kept as integers times a common factor) unless a line says [sample]."""
from fractions import Fraction as F
from itertools import product
import numpy as np
bad=0
def say(n,ok,x=''):
    global bad; bad+=not ok; print('ok  ' if ok else 'FAIL',n,x)
# 1. world T plus one unequally linked quantum pair
V={'z':(1,0),'-z':(0,1),'x':(1,1),'-x':(1,-1)}           # unnormalised
EV=[('z','-z','x'),('-z','x','z'),('x','z','-z'),('-x','-x','-x')]
psi=[0,0,0,0, 1,0,-1,-2]                                  # |1>(1,0,-1,-2), norm^2 6
amp=[sum(psi[4*a+2*b+c]*V[e[0]][a]*V[e[1]][b]*V[e[2]][c] for a,b,c in product((0,1),repeat=3)) for e in EV]
say('the vector meets none of the four events',amp==[0]*4)
def Pi():
    M=[[F(0)]*8 for _ in range(8)]
    for e in EV:
        v=[V[e[0]][a]*V[e[1]][b]*V[e[2]][c] for a,b,c in product((0,1),repeat=3)]; n=sum(i*i for i in v)
        for i in range(8):
            for j in range(8): M[i][j]+=F(v[i]*v[j],n)
    return M
P=Pi(); eps=F(1,5882450)
W=[[(P[i][j]-(eps if i==j else 0))/(4-8*eps) for j in range(8)] for i in range(8)]
# network: triple (1,2,3), pair (4,5) in the state phi=(1,0,-1,-2)/sqrt6; compare 2-4 and 3-5 (linked vector (1,0,0,1)/sqrt2), ask -z at 1
phi=[1,0,-1,-2]
tot=F(0)
om=lambda a,b: 1 if a==b else 0
for b,c,d,e,B,C,D,E in product((0,1),repeat=8):
    tot+=F(1,4)*om(b,d)*om(c,e)*om(B,D)*om(C,E)*W[4+2*b+c][4+2*B+C]*F(phi[2*d+e]*phi[2*D+E],6)
say('T + one unequally linked quantum pair: two comparisons and one single question give a negative chance',tot==-eps/(4*(4-8*eps)) and tot<0,str(float(tot)))
# leftover 1-Pi as four terms (single) x (pair): orthogonal complements inside span(a,b) and span(c,d), a=|1+>, b=|+0>, c=|01>, d=|-->
kr=lambda u,v:[i*j for i in u for j in v]; dot=lambda u,v:sum(i*j for i,j in zip(u,v))
def rest(a,b): return [dot(a,a)*j-dot(a,b)*i for i,j in zip(a,b)]   # part of b orthogonal to a
a,b,c,d=kr((0,1),(1,1)),kr((1,1),(1,0)),kr((1,0),(0,1)),kr((1,-1),(1,-1))
L=[kr((1,0),rest(a,b)),kr((0,1),rest(b,a)),kr((1,1),rest(c,d)),kr((1,-1),rest(d,c))]
say('1 - Pi = sum of four (single) x (pair) projectors, pairs unequally linked',all(P[i][j]+sum(F(v[i]*v[j],dot(v,v)) for v in L)==(i==j) for i in range(8) for j in range(8)),str(L))
# 2. W_t
X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1]).astype(complex);I=np.eye(2)
k=lambda *a:np.kron(np.kron(a[0],a[1]),a[2])
Mer=k(X,X,X)-k(X,Y,Y)-k(Y,X,Y)-k(Y,Y,X)
want=np.zeros((8,8)); want[0,7]=want[7,0]=4
say('Mermin sum = 4(|000><111| + h.c.) so W_t = (1+t Mer)/8 has least value (1-4t)/8',np.array_equal(Mer,want))
g=np.array([1,0,0,0,0,0,0,-1]); val=(g @ (np.eye(8)+Mer/2) @ g/16).real
say('t = 1/2: weight on (000 - 111)/sqrt2',val==-0.125,val)
ev=np.linalg.eigvalsh
# decomposition over four directions phi=0,90,180,270 (average of cos^2 = 1/2 etc.)
t=F(1,2); dec=np.zeros((8,8),complex)
for c,s in ((1,0),(0,1),(-1,0),(0,-1)):
    r=(I+c*X+s*Y)/2; Fm=(np.eye(4)+2*float(t)*(c*(np.kron(X,X)-np.kron(Y,Y))-s*(np.kron(X,Y)+np.kron(Y,X))))/4
    dec+=np.kron(r,Fm)/4
say('W_(1/2) = average of four (single) x (pair) terms',np.array_equal(dec,(np.eye(8)+Mer/2)/8))
# product positivity of the pair term: (a1b1-a2b2)^2+(a1b2+a2b1)^2=(a1^2+a2^2)(b1^2+b2^2) identity
say('identity behind positivity on products',all((a*c-b*d)**2+(a*d+b*c)**2==(a*a+b*b)*(c*c+d*d) for a,b,c,d in product(range(-3,4),repeat=4)))
# 3. every cubic multigraph: choose one cut per triple so that only paths remain (all pairings of 3n legs, n=2; random n=4,6)
import random; random.seed(1)
def cut(pairs,n):
    mate={};
    for a,b in pairs: mate[a]=b; mate[b]=a
    c={v:0 for v in range(n)}
    live=lambda v,i:(v,i) in mate and c[v]!=i and c[mate[v,i][0]]!=mate[v,i][1]
    def ring():
        for v in range(n):
            a=(v,min(i for i in range(3) if i!=c[v])); p=a
            while True:
                if not live(*p): break
                u,i=mate[p]; j=[j for j in range(3) if j not in (i,c[u])][0]; p=(u,j)
                if p==a: return a
        return None
    steps=0
    while (r:=ring()) is not None:
        c[r[0]]=r[1]; steps+=1
        if steps>n: return False
    return True
def pairings(l):
    if not l: yield []; return
    for i in range(1,len(l)):
        for r in pairings(l[1:i]+l[i+1:]): yield [(l[0],l[i])]+r
legs=lambda n:[(v,i) for v in range(n) for i in range(3)]
say('two triples: all 15 pairings cut into paths',all(cut(p,2) for p in pairings(legs(2))))
say('four triples: all 10395 pairings cut into paths',all(cut(p,4) for p in pairings(legs(4))))
def rnd(n):
    l=legs(n); random.shuffle(l); m=random.choice((0,2,4)); l=l[m:]; return list(zip(l[::2],l[1::2]))
say('20 triples, 300 random networks with open ends [sample]',all(cut(rnd(20),20) for _ in range(300)))
# 4. T4 table
E=[(F(1),F(2,5)),(F(2,5),F(-1))]; kk=F(4,25)
say('two comparisons: one-run table exists for all far settings',all(1+s*o*E[b][0]*E[d][0]+u*o*E[b][1]*E[d][1]+s*u*kk>=0 for b in (0,1) for d in (0,1) for s in (1,-1) for u in (1,-1) for o in (1,-1)))
say('S = 14/5; E0X = 1, E1Z = -1 would force E0Z = -E1X',E[0][0]+E[0][1]+E[1][0]-E[1][1]==F(14,5) and E[0][1]!=-E[1][0])
# 5. gentle reading derived: branch means from the two-sided conditions equal those of PWP
rng=np.random.default_rng(3); A=rng.normal(size=(4,4))+1j*rng.normal(size=(4,4)); A=A @ A.conj().T; A/=np.trace(A).real
m=lambda O,R=A:np.trace(O @ R).real
K=np.kron; PP=(np.eye(4)+K(Z,Z))/2; B=PP @ A @ PP
say('gentle branch: Z1=(z1+z2)/2, XX=(xx-yy)/2, XY=(xy+yx)/2, X1=0 [sample]',all(abs(a-b)<1e-12 for a,b in [(m(K(Z,I),B),(m(K(Z,I))+m(K(I,Z)))/2),(m(K(X,X),B),(m(K(X,X))-m(K(Y,Y)))/2),(m(K(X,Y),B),(m(K(X,Y))+m(K(Y,X)))/2),(m(K(X,I),B),0)]))
print('all as expected' if not bad else f'{bad} FAILED')
