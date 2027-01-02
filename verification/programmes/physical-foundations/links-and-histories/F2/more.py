# (1) imperfect dark pairs; (2) S=3 joint functional for the complete count in one.c; (3) the S=4 control when its own parts are reused
import sys, itertools, random
from fractions import Fraction as F
from copies import *
if sys.argv[1]=="matrix":
    s=F(3);E=[[s/4,s/4],[s/4,-s/4]];sg=lambda S:E[S[0]][S[1]-2]
    fr=lambda S,T: F(64) if S==T else (sg(S)*sg(T) if len(S)==len(T)==2 and all(i<2<=j for i,j in(S,T)) else F(0))
    D=matrix(moments(E,fr)); assert contexts_ok(D,E)
    print(*(int(4096*D[a][b][0]) for a in range(16) for b in range(16)) if all((4096*x[0]).denominator==1 for r in D for x in r) else (_ for _ in ()).throw(SystemExit("scale")))
    sys.exit()
# (1) t pairs W=[[a,-c],[-c,b]]; event {even number of second ways, T=4} or {odd, T=-4}
random.seed(3); E=[[F(4,5),F(3,4)],[F(7,10),F(-9,10)]]
D=[[x[0] for x in r] for r in matrix(moments(E,lambda S,T:F(random.randint(-4,4),3) if S!=T else F(2)))]
v=[[(C(H[a],H[b])-C(H[b],H[a]))//4 for b in range(16)] for a in range(16)]
def q(x,y):  # (D x D)(x,y)
    M=[[sum(D[a][c]*y[c][b] for c in range(16)) for b in range(16)] for a in range(16)]
    return sum(x[a][b]*M[a][e]*D[e][b] for a in range(16) for b in range(16) if x[a][b] for e in range(16))
av=[[abs(z) for z in r] for r in v]; plus=[[int(z==1) for z in r] for r in v]; minus=[[int(z==-1) for z in r] for r in v]
for a,b,c,t in((F(1),F(1),F(9,10),1),(F(1),F(1),F(9,10),3),(F(2),F(1),F(4,3),3)):
    W=[[a,-c],[-c,b]]; co=[[F(0)]*2 for _ in(0,1)]
    for p in itertools.product((0,1),repeat=t):
        for r in itertools.product((0,1),repeat=t):
            z=F(1)
            for i in range(t): z*=W[p[i]][r[i]]
            co[sum(p)%2][sum(r)%2]+=z
    w=co[0][0]*q(plus,plus)+co[1][1]*q(minus,minus)+2*co[0][1]*q(plus,minus)
    al,ga=a+b+2*c,a+b-2*c
    assert 4*w==al**t*q(v,v)+ga**t*q(av,av) and q(v,av)==0
    print(f"{t} imperfect pair(s), remaining darkness ratio {ga/al}: 4*weight = alpha^t Q(v) + gamma^t Q(|v|), checked exactly")
# (3) configurations 00,01,10,11; Gaussian integers, every act scaled by 2
def mul(A,B): return [[sum(A[i][k]*B[k][j] for k in range(4)) for j in range(4)] for i in range(4)]
h=[[(-1)**((i>>1&j>>1)+(i&j&1)) for j in range(4)] for i in range(4)]
ph=[1,1j,1j,1]; V=[[ph[i]*h[i][j] for j in range(4)] for i in range(4)]
U={(x,y):[h[i^(x&y)] for i in range(4)] for x in(0,1) for y in(0,1)}
dag=lambda A:[[complex(A[j][i]).conjugate() for j in range(4)] for i in range(4)]
ACT={"V":V,"V back":dag(V)}; ACT.update({f"U{x}{y}":U[x,y] for x,y in U}); ACT.update({f"U{x}{y} back":dag(U[x,y]) for x,y in U})
def signal(vec):
    out=[]
    for side,far in((0,1),(1,0)):
        for s in(0,1):
            m=[]
            for o in(0,1):
                u=U[(o,s)] if side else U[(s,o)]
                f=[abs(sum(u[i][k]*vec[k] for k in range(4)))**2 for i in range(4)]
                m.append((f[0]+f[2] if side else f[0]+f[1])/sum(f))
            if m[0]!=m[1]: out.append(("right" if side else "left",s,m))
    return out
for forward in(True,False):
    names=[n for n in ACT if not(forward and "back" in n)]
    for L in range(4):
        found=None
        for word in itertools.product(names,repeat=L):
            for start in range(4):
                vec=[int(k==start) for k in range(4)]
                for n in word: vec=[sum(ACT[n][i][k]*vec[k] for k in range(4)) for i in range(4)]
                sgl=signal(vec)
                if sgl and not found: found=(word,start,sgl[0])
        print("S=4 control,","parts used forwards" if forward else "parts also run backwards",f"- {L} uncopied acts before the last one:","no signal from any configuration" if not found else f"signal after {found[0]}, start {found[1]:02b}: {found[2]}")
        if found: break
M=mul(U[1,1],dag(U[0,1])); print("late change of x from 0 to 1 at y=1 (U11 U01^-1)*4 =",[[int(complex(z).real) for z in r] for r in M])
