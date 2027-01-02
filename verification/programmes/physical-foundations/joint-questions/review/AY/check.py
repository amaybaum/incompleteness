# exact checks for AY (fractions); no floating point in verdicts
from fractions import Fraction as F
import itertools as I, math
def two(u):  # exact two-copy premise: max|sum|+max|difference| <= 2
    a=max(abs(p[0]*q[0]+p[1]*q[1]) for p in u for q in u); b=max(abs(p[0]*q[0]-p[1]*q[1]) for p in u for q in u); return a,b,a+b
W=[(F(1),F(1,2)),(F(-9,20),F(3,5))]
print('my table, two copies:',*two(W),'| x0=1 forces g=1/2; quantum needs',(W[1][0]-W[1][1]/2)**2,'<=',F(3,4)*(1-W[1][1]**2), '| S',W[0][0]+W[0][1]+W[1][1]-W[1][0])
print('quantum table, near cosine 3/5, two copies:',two([(F(4,5),F(24,25)),(F(1),F(3,5))])[2],'> 2')
print('A1 table A:',two([(F(1),F(2,5)),(F(2,5),F(-1))])[2],' A1 table Q:',two([(F(4,5),F(4,5)),(F(3,5),F(-3,5))])[2])
# rebuild: table A fails for three copies, with A1's weight from its check.log and my own search for the ordinary maximum
def viol(u,M):
    S=[s for s in I.product((0,1),repeat=3) if sum(s)%2==0]; B=list(I.product(range(2),repeat=3))
    v=sum(M[i][j]*math.prod(u[b[k]][s[k]] for k in range(3)) for i,s in enumerate(S) for j,b in enumerate(B))
    return v,max(sum(abs(sum(r[i]*M[i][j] for i in range(4))) for j in range(8)) for r in I.product((1,-1),repeat=4))
M=[[200,54,54,99,52,92,94,-47],[99,-59,-58,200,-51,-96,-100,56],[92,-51,-46,-96,-53,200,-101,54],[94,-49,-54,-100,-57,-101,200,56]]
print('A, three copies: value %s, ordinary maximum %s'%viol([(F(1),F(2,5)),(F(2,5),F(-1))],M))
# sharper finite-n constant: CHSH weight, even rows: S^n <= sqrt2*(2sqrt2)^n
for n in (2,4,6,10): print('n',n,'S bound A1 %.3f  from its own core %.3f  sharpened %.3f'%tuple(2*2**.5*2**(k/n) for k in (2,1,.5)))
# three-copy strings XXX,XZZ,ZXZ,ZZX: mean over four far sign patterns of |sum|
pat=[(1,s[1]*s[2],s[0]*s[2],s[0]*s[1]) for s in I.product((1,-1),repeat=3)]
for p in (1,-1): print('product of the four strings',p,'-> mean |sum| in',{F(sum(abs(sum(a*b for a,b in zip(r,q))) for q in pat),8) for r in I.product((1,-1),repeat=4) if math.prod(r)==p})
print('needed: sqrt2, so product -1 in at least sqrt2-1 = %.3f of runs'%(2**.5-1))
# A1's written-down law (right_angle) at n=2: chance (1+r*W*Re prod(x+i t z))/2^(n+2), used on two near carriers that are themselves perfectly linked (XX=ZZ=+1).
# Far factor dropped; near chance (1+r*(xx - t1 t2 zz)) up to scale:
print('A1 law on two halves of one link, smallest chance (scale 1/8):',min(1+r*(1-t*1) for r in (1,-1) for t in (1,-1)))
