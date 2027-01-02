"""C1: exact counts (Fractions, integers) unless a line says 'numerical'."""
from fractions import Fraction as F
from itertools import product, permutations, combinations
import math, random
pm=(1,-1); bad=0
def say(name, ok, extra=''):
    global bad
    bad+= (not ok); print(('ok   ' if ok else 'FAIL ')+name, extra)

print('== 1. a triple that is not quantum, and comparisons ==')
z,x=(0,0,1),(1,0,0); m=lambda v:tuple(-i for i in v); dot=lambda a,b:sum(i*j for i,j in zip(a,b))
# four events: directions asked at places A, B, C  (answer +1 along the direction)
EV=[(z,m(z),x),(m(z),x,z),(x,z,m(z)),(m(x),m(x),m(x))]
say('any two of the four events exclude each other at some place', all(any(e[i]==m(f[i]) for i in range(3)) for e,f in combinations(EV,2)))
# Pauli means of  W = (sum of the four projectors - eps) / (4 - 8 eps)
P4=[1,0,0,0]
def triple(eps):
    T={}
    for idx in product(range(4),repeat=3):
        s=F(0)
        for e in EV:
            t=F(1,8)
            for i,k in zip(range(3),idx): t*= 1 if k==0 else e[i][k-1]
            s+=t
        if idx==(0,0,0): s-=eps
        T[idx]=8*s/(4-8*eps)            # mean of sigma_i sigma_j sigma_k
    return T
def chance3(T,dirs):
    return sum(T[i]*math.prod([1 if k==0 else d[k-1] for d,k in zip(dirs,i)]) for i in T)/8
p=F(1,343); eps=p*p/50
T=triple(eps); tot=sum(chance3(T,e) for e in EV)
say('total of the four chances = (1-eps)/(1-2eps) > 1', tot==(1-eps)/(1-2*eps) and tot>1, f'eps = 1/{1/eps}, excess {float(tot-1):.2e}')
say('T(000)=1 (chances add to 1)', T[0,0,0]==1)
q=p/2; xx=p/25
say('constants of the network proof: p - 4x(3+3x+x^2) >= q(1+x), eps = xq', p-4*xx*(3+3*xx+xx**2)>=q*(1+xx) and eps==xx*q)
say('1/7 works as tolerance: 2(1-2/7)^2 > 1; 1/98 >= p', 2*(1-F(2,7))**2>1 and F(1,98)>=p)
say('the partially tied vector |1>(1,0,-1,-2)/sqrt6 meets none of the four events', all(
  (0 if e[0]==z else 1)*((lambda b,c: (b[0]*c[0]*1+b[1]*c[0]*-1+b[1]*c[1]*-2)**2)(*[{z:(1,0),m(z):(0,1),x:(1,1),m(x):(1,-1)}[v] for v in e[1:]]))==0 for e in EV))

print('== 2. a pair that passes products and full comparisons, fails a gentle comparison ==')
R=dict(z1=F(1,2),z2=F(1,2),zz=F(2,3),xx=F(5,6),yy=F(-5,6))  # matrix diag(8,1,1,2)/12, corner 5/12
def prod2(a,b): return F(1,4)*(1+R['z1']*a[2]+R['z2']*b[2]+R['zz']*a[2]*b[2]+R['xx']*a[0]*b[0]+R['yy']*a[1]*b[1])
def gentle(a,b): # read ZZ = +, leave everything compatible with ZZ alone, then ask a and b
    return F(1,8)*((1+a[2]*b[2])*(1+R['zz'])+(a[2]+b[2])*(R['z1']+R['z2'])+(a[0]*b[0]-a[1]*b[1])*(R['xx']-R['yy']))
a=(F(4,5),0,F(-3,5)); b=(F(-24,25),0,F(-7,25))
say('unit directions', dot(a,a)==1 and dot(b,b)==1)
say('gentle ZZ=+ then tilted questions: negative chance', gentle(a,b)==F(-2,75), str(gentle(a,b)))
full=[F(1,4)*(1+s*R['xx']+t*R['yy']-s*t*R['zz']) for s in pm for t in pm]
# independent route: matrix diag(8,1,1,2)/12 with corner 5/12 and the vector P(v x w), P = projector on 00, 11
M=[[F(8,12),0,0,F(5,12)],[0,F(1,12),0,0],[0,0,F(1,12),0],[F(5,12),0,0,F(2,12)]]
psi=[F(1)*3,0,0,F(-8)]   # v=(1,2)/sqrt5, w=(3,-4)/5: components 00 and 11 of v x w, times sqrt(125)
say('same number from the matrix', sum(psi[i]*M[i][j]*psi[j] for i in range(4) for j in range(4))/125==F(-2,75))
say('products: corner 5 <= sqrt(8*2)+sqrt(1*1) = 5; comparisons in any direction: 2*5 <= 8+2', 5<=4+1 and 2*5<=8+2 and 8*2<25)
say('full comparison along the axes: chances', min(full)>=0 and sum(full)==1, str([str(i) for i in full]))
# rational directions
def rat(u,v): d=1+u*u+v*v; return (2*u/d,2*v/d,(1-u*u-v*v)/d)
G=[rat(F(i,3),F(j,3)) for i in range(-6,7) for j in range(-6,7)]+[(0,0,-1)]
say('products: least chance on a grid of rational directions [sample]', min(prod2(a,b) for a in G for b in G)>=0, f'{float(min(prod2(a,b) for a in G for b in G)):.4f}')

print('== 3. two comparisons only, or three but pairwise ==')
g=F(1,4); far=[(F(1),F(1,2)),(F(1,4),F(-4,5))]     # (c(X,b), c(Z,b))
J=[1+s*o*far[b][0]*far[d][0]+t*o*far[b][1]*far[d][1]+s*t*g for b in (0,1) for d in (0,1) for s in pm for t in pm for o in pm]
say('two copies: joint run of XX and ZZ beside the far answers, all chances >= 0, silent', min(J)>=0, f'least {min(J)}/16')
(u1,v1),(u2,v2)=far
gram=1-v1**2-u2**2-v2**2+2*v1*u2*v2
say('not quantum: with c(X,1)=1 the three unit vectors would have Gram determinant < 0', gram<0, f'{gram}; S = {u1+v1+u2-v2}')
t=F(7,10); C4=[s for s in product(pm,repeat=3) if s[0]*s[1]*s[2]==1]
J=[1+s*o*t*t*b[i]*d[i]+r*o*t*t*b[j]*d[j] for b in C4 for d in C4 for i,j in combinations(range(3),2) for s in pm for r in pm for o in pm]
val=sum(t*3 for b in C4)
Smax=max(t*abs(b[i]+d[i])+t*abs(b[j]-d[j]) for b in C4 for d in C4 for i,j in combinations(range(3),2))
say('3 near x 4 far questions, each two comparisons in one run: chances >= 0', min(J)>=0, f'least {min(J)}/16')
say('each 2x2 part S <= 2.8, whole value above the quantum limit 4 sqrt 3', Smax==F(14,5) and val**2>48, f'value {val}, square {val**2} > 48')
say('all three in one run (odd) would need 3t^2 <= 1', 3*t*t>1)

print('== 4. seven questions, seven comparisons, seven-dimensional ball ==')
pts=[i for i in range(1,8)]
code=[tuple(-(-1)**bin(w&i).count('1') for i in pts) for w in range(8)]
say('8 patterns, one of them "all differ", different patterns have product sum -1', len(set(code))==8 and (-1,)*7 in code and all(sum(a*b for a,b in zip(c,d))==-1 for c,d in combinations(code,2)))
lines=[(i,j,i^j) for i,j in combinations(pts,2) if i^j>j]
say('on each of the 7 lines the three comparisons multiply to -1', len(lines)==7 and all(c[i-1]*c[j-1]*c[k-1]==-1 for c in code for i,j,k in lines))
say('each comparison is fair and uncorrelated over the patterns', all(sum(c[i] for c in code)==0 for i in range(7)) and all(sum(c[i]*c[j] for c in code)==0 for i,j in combinations(range(7),2)))
say('8 linked pairs told apart with certainty by one comparison run', all((8 if c==d else 0)==1+sum(a*b for a,b in zip(c,d)) for c in code for d in code))
# turns: affine maps of the 8 points acting on the seven characters; 1+trace = number of fixed points
n=0; least=99
for cols in product(pts,repeat=3):
    a,b,c=cols
    if len({0,a,b,a^b,c,a^c,b^c,a^b^c})<8: continue
    L=[(a if w&1 else 0)^(b if w&2 else 0)^(c if w&4 else 0) for w in range(8)]
    for s in range(8):
        n+=1; least=min(least,sum((L[w]^s)==w for w in range(8)))
say('1344 turns; every closed loop of links and comparisons has chance weight = number of fixed points >= 0', n==1344 and least==0)

print('== 5. the sign ==')
kindA=[c for c in product(pm,repeat=3) if c[0]*c[1]*c[2]==1]; kindB=[c for c in product(pm,repeat=3) if c[0]*c[1]*c[2]==-1]
say('ordinary carriers of two kinds: all three comparisons, odd sign in every run', all(math.prod(i*j for i,j in zip(a,b))==-1 for a in kindA for b in kindB))
say('ordinary carriers of one kind: even sign', all(math.prod(i*j for i,j in zip(a,b))==1 for a in kindA for b in kindA))
def squares(s): return sum(all(v[3*r]*v[3*r+1]*v[3*r+2]==s for r in range(3)) and all(v[c]*v[c+3]*v[c+6]==1 for c in range(3)) for v in product(pm,repeat=9))
say('three carriers, comparisons 12, 23, 13 of X, Y, Z: lists of answers with sign odd / even', (squares(-1),squares(1))==(0,16), f'{squares(-1)} / {squares(1)}')
even=[c for c in product(pm,repeat=3) if math.prod(c)==1]
pt=(F(3,5),F(1,2),F(7,10))
say('even sign, s beside -s: chance of (+,+,+) is (1-|s|^2)/4, here for a point outside the ball', (1,1,1) in even and F(1,4)*(1+sum(c*a*-a for c,a in zip((1,1,1),pt)))==(1-dot(pt,pt))/4<0)
print('== 5b. which number of questions survives free turning? ==')
# linked pair 'always differ' (T=-1), one half turned by R in SO(d), then 'all differ' has weight 1 + trace R >= 0
low=lambda d: min(1+(d-2*k) for k in range(0,d+1,2))     # diagonal turns with an even number of -1
say('least 1+trace over diagonal turns, d=1..8: only d=1 and d=3 stay >= 0', [d for d in range(1,9) if low(d)>=0]==[1,3], str([low(d) for d in range(1,9)]))

print('== 6. each assumption of the ball theorem removed ==')
odd=[c for c in product(pm,repeat=3) if math.prod(c)==-1]
mean=lambda d,i:sum(q*c[i] for c,q in d.items())
one=(1,1,1)
say('no sum rule: state (1,1,1), fair odd comparisons', all(mean({c:F(1,4) for c in odd},i)==0 for i in range(3)))
say('only two of the three in one run, or no sign rule: state (1,1,1), all agree, sign even and not odd', one not in odd and all(i*j==1 for i,j in combinations(one,2)))
say('two different preparations: (1,1,1) beside (-1,-1,-1), always "all differ"', (-1,-1,-1) in odd)
d={c:F(1,3) for c in odd if c!=(-1,-1,-1)}
e=mean(d,0); tt=F(2,3)
say('dependent copies: x=y=z=2/3, sum of squares 4/3', all(mean(d,i)==e for i in range(3)) and min(1+s*tt+r*tt+s*r*e for s in pm for r in pm)>=0 and 3*tt*tt==F(4,3))

print('== 7. law M with one added contact: largest difference between two far settings ==')
# near half of a linked pair (relation +,+): far asks Z or X with a fair answer. Near content: +-(5,0) or +-(0,5); before: 'link'
def near(f): return {(5*r,0) if f=='Z' else (0,5*r):F(1,2) for r in pm}
def tv(a,b): return sum(abs(a.get(k,0)-b.get(k,0)) for k in set(a)|set(b))/2
def law(f,read):
    o={}
    for c,q in (near(f).items() if f else {('link',):F(1)}.items()):
        for r,w in read(c).items(): o[r]=o.get(r,0)+q*w
    return o
ch=lambda c,axis,r: F(1,2) if c==('link',) else F(1,2)+F(r*c[axis],10)
single=lambda c:{r:ch(c,0,r) for r in pm}
show=lambda c:{c:F(1)}
settled=lambda c:{c!=('link',):F(1)}
def twins(k): return lambda c:{rs:math.prod(ch(c,0,r) for r in rs) for rs in product(pm,repeat=k)}
def knowndigit(c): return {(d, 1 if F(d,10)<ch(c,0,1) else -1):F(1,10) for d in range(10)}   # digit seen beforehand, threshold rule
say('listed contact: no difference', tv(law('Z',single),law('X',single))==0==tv(law('Z',single),law(None,single)))
say('reading the direction (or catching the overwritten one)', tv(law('Z',show),law('X',show))==1)
say('reading "was it still linked?"', tv(law('Z',settled),law(None,settled))==1)
say('copying the content, then asking Z on 2, 3, 6 copies', [tv(law('Z',twins(k)),law('X',twins(k))) for k in (2,3,6)]==[F(1,2),F(3,4),F(31,32)])
say('seeing the fresh digit beforehand', tv(law('Z',knowndigit),law('X',knowndigit))==F(1,2))
print('== 8. world Z with one added contact that copies q and spares p ==')
# fresh pair: all four bits r. A asks X (no turn: q survives, nothing happens) or Z (turn: the original p survives, far p turns over)
def Zhalf(f,r): return (r, r^(f=='Z'))
out={f:{(q,pp) for r in (0,1) for q,pp in [Zhalf(f,r)]} for f in 'XZ'}
say('copy q, turn, copy again: agreement of the two notes names the far setting with certainty', {q^pp for q,pp in out['X']}=={0} and {q^pp for q,pp in out['Z']}=={1})
print('all as expected' if not bad else f'{bad} FAILED')
