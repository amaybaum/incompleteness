# exact checks for section A: explicit strong link, two links, mixture, note, algebra, quantum equality
import itertools, sympy as sp, random
from fractions import Fraction as F
I='1xpy'
rule=dict(zip('11 x1 1p xp 1x xx p1 pp y1 yp 1y xy yx py px yy'.split(),[(k,1) for k in '11 x1 1p xp xx 1x pp p1 yp y1 xy 1y py yx'.split()]+[('yy',-1),('px',-1)]))
def con(s,u,v):
    t={}
    for k in s:
        (a,b),g=rule[k[u]+k[v]]; l=list(k); l[u],l[v]=a,b; t[k]=g*s[''.join(l)]
    return t
def turn(s,u):
    m={'x':('p',1),'p':('x',1),'y':('y',-1),'1':('1',1)}
    return {k:m[k[u]][1]*s[k[:u]+m[k[u]][0]+k[u+1:]] for k in s}
def prod(cells): return {''.join(k):sp.prod([c[I.index(q)] for q,c in zip(k,cells)]) for k in itertools.product(I,repeat=len(cells))}
def least(s):
    n=len(next(iter(s)))
    return min(sum(s[''.join(o[i] if m>>i&1 else '1' for i in range(n))]*(-1)**bin(m&f).count('1') for m in range(2**n))/sp.Integer(2)**n for o in itertools.product('xpy',repeat=n) for f in range(2**n))
W=(1,1,1,0); B=(1,1,0,0)
# cells: 0=A1,1=A2,2=B1,3=B2
def link(s,a,b): return con(turn(con(s,a,b),a),a,b)
def bell(s,a,b): return con(turn(s,a),a,b)
def two(s,i): return [[s[''.join({(0,2,0):q,(0,2,2):r,(1,3,1):q,(1,3,3):r}.get(i+(j,),'1') for j in range(4))] for r in 'px'] for q in 'xp']
def S(e): return e[0][0]+e[0][1]+e[1][0]-e[1][1]
s1=bell(link(prod([W,B,B,B]),0,2),1,3); s2=bell(link(prod([B,W,B,B]),1,3),0,2)
mix={k:sp.Rational(s1[k]+s2[k],2) for k in s1}; ss=link(link(prod([W,W,B,B]),0,2),1,3)
for n,s in(('strong+Bell',s1),('mixture',mix),('two strong',ss)):
    print(n,'S',[ (two(s,i),S(two(s,i))) for i in((0,2),(1,3))],'least',least(s),'after A contact',least(con(s,0,1)))
random.seed(3); bad=0; s=s1
for t in range(60):
    s=con(s,*random.sample(range(4),2)) if random.random()<.6 else turn(s,random.randrange(4))
    bad+=bool(least(s)<0)
print('60 random acts on strong+Bell, tables with a negative chance:',bad)
e=sp.symbols('e00 e01 e10 e11'); f=sp.symbols('f00 f01 f10 f11')
u,v,uu,vv=e[0]+e[1],e[2]-e[3],f[0]+f[1],f[2]-f[3]
print('alike identity',sp.expand((e[0]**2+e[2]**2+e[1]**2+e[3]**2)/2+e[0]*e[1]-e[2]*e[3]-(u**2+v**2)/2)==0)
print('unlike identity',sp.expand((e[0]*f[0]+e[2]*f[2]+e[1]*f[1]+e[3]*f[3]+e[0]*f[1]-e[2]*f[3]+e[1]*f[0]-e[3]*f[2])-(u*uu+v*vv))==0)
g=(f[2],-f[3],f[0],-f[1]); print('turned link: u,v exchange',sp.expand(g[0]+g[1]-vv)==0,sp.expand(g[2]-g[3]-uu)==0)
print('note identity',sp.expand((sp.Symbol('r')*u+sp.Symbol('q')*v+sp.Symbol('q')*u+sp.Symbol('r')*v)-(sp.Symbol('r')+sp.Symbol('q'))*(u+v))==0)
