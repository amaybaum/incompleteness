"""Exact.  1. Table A = (1,2/5;2/5,-1), two independent pairs, both sides free to ask singly, straight comparisons (XX,ZZ) or crossed ones (XZ,ZX).
All 36 joint laws exist, with one fixed law per side and question: both sides silent, all sum rules, straight and crossed.
2. The passing condition against quantum tables.  3. errors needed by quantum tables at other angles."""
from fractions import Fraction as F
from itertools import product
import math
c=[[F(1),F(2,5)],[F(2,5),F(-1)]]; e={'str':F(4,25),'cro':F(-4,25)}
Q=[('one',a,b) for a in (0,1) for b in (0,1)]+['str','cro']
two={'str':[(0,0),(1,1)],'cro':[(0,1),(1,0)]}
bad=0
for n,f in product(Q,Q):
    if n[0]=='one' and f[0]=='one': continue     # product of the two pair laws
    # characters: near (1,2,12), far (1,2,12)
    def side(q): return [(3,(q[1],q[2]))] if q[0]=='one' else [(1,two[q][0]),(2,two[q][1])]
    M={}
    for i,s in side(n):
        for j,t in side(f): M[i,j]=c[s[0]][t[0]]*c[s[1]][t[1]]
    if n[0]!='one': M[3,0]=e[n]
    if f[0]!='one': M[0,3]=e[f]
    M[0,0]=F(1); ok=False
    for q in [F(0)]+[F(k,100) for k in range(-100,101)]:
        if (3,3) not in M or True:
            m=dict(M)
            if (3,3) not in M: m[3,3]=q
            chi=lambda i,x:1 if i==0 else x[0] if i==1 else x[1] if i==2 else x[0]*x[1]
            if all(sum(v*chi(i,x)*chi(j,y) for (i,j),v in m.items())>=0 for x in product((1,-1),repeat=2) for y in product((1,-1),repeat=2)): ok=True;break
    bad+=not ok
    if not ok: print('no law for',n,f)
print('table A: S =',c[0][0]+c[0][1]+c[1][0]-c[1][1],'; question pairs without a law:',bad,'of 36')
def need(c):
    R=max(abs(c[0][b]*c[0][d]+c[1][b]*c[1][d]) for b in (0,1) for d in (0,1)); D=max(abs(c[0][b]*c[0][d]-c[1][b]*c[1][d]) for b in (0,1) for d in (0,1)); return R+D-2
Qt=[[F(4,5),F(3,5)],[F(4,5),F(-3,5)]]
print('excess over the two-copy condition: A',need(c),' quantum table Q',need(Qt),'-> comparison error at least',need(Qt)/4)
print('near angle t, far questions along and across the bisector: needed error (cos t + sin t - 1)/4, largest at 45 degrees:',round((math.sqrt(2)-1)/4,4))
# five copies by pencil: weight (M,t;t,-M) optimal for A has value sqrt(1+4/25); even strings with equal weights give V^n <= sqrt 2
print('1.16^4, 1.16^5 against 2:',float(F(29,25)**4),float(F(29,25)**5))
