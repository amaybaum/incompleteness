"""Joint task: word tables of three bodies under gentle comparisons.  Exact (Fractions) except section 4 (floating point)."""
from fractions import Fraction as F
from itertools import product
import math
pm=(1,-1); bad=0
def say(n,ok,e=''):
    global bad; bad+=not ok; print(('ok   ' if ok else 'FAIL ')+n,e)
L='oXYZ'
def mul(a,b):
    """product of two letters as names only, plus +1/-1 for cyclic/anticyclic order, 0 if equal or one is 'o'"""
    if a=='o': return b,0
    if b=='o': return a,0
    if a==b: return 'o',0
    c=(set('XYZ')-{a,b}).pop(); return c, 1 if a+b in('XY','YZ','ZX') else -1
def gentle(T,i,j,q,t,s):
    """read comparison qq of bodies i,j, answer t; s = sign of XX.YY.ZZ for the couple.  Returns (chance, table).
    Words that fit qq: u -> (u + t u*qq)/2; the others -> 0 (forced by the ball: after qq=t, a certain q leaves the other letters fair)."""
    N={}
    for w in T:
        a,ea=mul(w[i],q); b,eb=mul(w[j],q)
        if (ea==0)!=(eb==0): N[w]=F(0); continue
        sg=1 if ea==0 else s*ea*eb       # same order on both bodies: sign s; opposite order (one body a quarter turn further): -s
        v=list(w); v[i],v[j]=a,b
        N[w]=(T[w]+t*sg*T[''.join(v)])/2
    p=N['o'*len(w)]; return p,({k:x/p for k,x in N.items()} if p else None)
words=[''.join(w) for w in product(L,repeat=3)]
start={w:F(int(set(w)<={'o','X'})) for w in words}        # three X+ bodies
print('== 1. three X+ bodies, ZZ read on 12 and on 23 ==')
def run(s12,s23,t,r):
    p,T=gentle(start,0,1,'Z',t,s12); q,T=gentle(T,1,2,'Z',r,s23); return p*q,T
res={}
for s12,s23 in product(pm,repeat=2):
    ok=True
    for t,r in product(pm,repeat=2):
        p,T=run(s12,s23,t,r)
        s13=T['XXX']*T['YXY']*T['ZoZ']              # XX.YY.ZZ of couple 13 beside X2 (all certain)
        ok&= p==F(1,4) and abs(T['XXX'])==1 and T['ZoZ']==t*r and s13==-s12*s23
    res[s12,s23]=ok
say('XXX, ZZ12, ZZ23, ZZ13 certain, and the sign of couple 13 comes out as -s12*s23, all answers', all(res.values()))
p,T=run(1,1,1,1)
T13=[T['XXX'],T['YXY'],T['ZoZ']]
ch=[F(1,4)*(1+sum(a*b for a,b in zip(c,T13))) for c in product(pm,repeat=3) if math.prod(c)==1]
say('all three even would need the full comparison of 1 and 3 with a negative chance', min(ch)==F(-1,2), str([str(c) for c in ch]))
say('2 XXX + ZZ12 + ZZ13 + ZZ23 = 5 after gentle reading; even bodies with a quarter turn allow at most 3', 2*T['XXX']+T['ZZo']+T['ZoZ']+T['oZZ']==5)

print('== 2. hidden kicks: the bound 1 is reached ==')
ctx=[(0,1,2),(3,4,5),(6,7,8),(0,3,6),(1,4,7),(2,5,8)]; want=[-1,-1,-1,1,1,1]
runs=[]
for v in product(pm,repeat=9):
    viol=[c for c in range(6) if math.prod(v[i] for i in ctx[c])!=want[c]]
    if len(viol)==1: runs.append((v,viol[0]))
n=len(runs); seen=[dict() for _ in ctx]; first=[0]*9; kick=0
for v,c0 in runs:
    for i in range(9): first[i]+=v[i]
    for c in range(6):
        u=[v[i] for i in ctx[c]]
        if c==c0: u[2]=-u[2]; kick+=1
        seen[c][tuple(u)]=seen[c].get(tuple(u),0)+1
say('96 contents, each run kicked in 1/6, total 1; products always right', (n,F(kick,n))==(96,1) and all(math.prod(u)==want[c] for c in range(6) for u in seen[c]))
say('no statistic shows it: every answer fair first or later, each run uniform on its four patterns', all(f==0 for f in first) and all(sorted(s.values())==[n//4]*4 for s in seen))
say('kicks only in the three lines are enough: total over lines 1', len([1 for v,c in runs if c<3])==48)

print('== 3. spinning bodies with reciprocal kicks ==')
# {x,y}=z and cyclic; comparison f(x1,x2) against g(z1,z2): bracket = -(f1 g1 y1 + f2 g2 y2)
def br(a,b): # x1 x2 against z1 z2
    (x1,y1,z1),(x2,y2,z2)=a,b; return -(x2*z2*y1+x1*z1*y2)
P=(F(2,7),F(3,7),F(6,7)); Q=(F(6,7),F(2,7),F(3,7)); m=lambda v:(v[0],-v[1],v[2])
say('two bodies, same x and z, other side of y: the kicks can cancel only if each vanishes', br(P,Q)!=0 and br(m(P),Q)!=0 and br(P,Q)+br(m(P),Q)==2*(-(P[0]*P[2]*Q[1])), f'{br(P,Q)}, {br(m(P),Q)}')

print('== 4. control: the word rule with s=-1 is quantum theory (floating point) ==')
import numpy as np
rng=np.random.default_rng(3)
S={'o':np.eye(2),'X':np.array([[0,1],[1,0]]),'Y':np.array([[0,-1j],[1j,0]]),'Z':np.diag([1,-1])}
W={w:np.kron(np.kron(S[w[0]],S[w[1]]),S[w[2]]) for w in words}
err=0
for _ in range(6):
    g=rng.normal(size=(8,8))+1j*rng.normal(size=(8,8)); rho=g @ g.conj().T; rho/=np.trace(rho)
    T={w:np.trace(rho @ W[w]).real for w in words}
    for (i,j),q,t in product([(0,1),(1,2),(0,2)],'XYZ',pm):
        w=['o']*3; w[i]=w[j]=q; Pj=(np.eye(8)+t*W[''.join(w)])/2; r=Pj @ rho @ Pj; p=np.trace(r).real
        # the rule keeps only fitting words; quantum theory gives 0 for the others by itself
        a,N=gentle({k:x for k,x in T.items()},i,j,q,t,-1)
        err=max(err,abs(a-p),max(abs(N[k]-np.trace(r @ W[k]).real/p) for k in words))
say('largest difference', err<1e-12, f'{err:.1e}')
print('== 5. a world whose averages are not linear in direction (DX): +-1 within 45 degrees of the axis, 0 elsewhere ==')
# always-differ pair, E(a,b) = -f(a.b), f = 1 if the angle is below 45 degrees.  Frames (u,v,z) and the same tilted by h about x, both right-handed.
f=lambda c:0 if 2*c*c<1 else (1 if c>0 else -1)
dot=lambda a,b:sum(i*j for i,j in zip(a,b)); cr=lambda a,b:(a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
c,s=F(4,5),F(3,5); a3=(0,0,1); b3=(0,-s,c); u=(1,0,0); v=(c,s*c,s*s); u2=cr(a3,u); v2=cr(b3,v)
E=[-f(dot(u,v)),-f(dot(u2,v2)),-f(dot(a3,b3))]
say('two right-handed orthonormal frames', dot(b3,b3)==dot(v,v)==1 and dot(v,b3)==0 and v2==(-s,c*c,c*s))
low=min(F(1,4)*(1+p*E[0]+q*E[1]+r*E[2]) for p,q,r in product(pm,repeat=3) if p*q*r==-1)
say('averages of the three comparisons; the odd product would need a negative chance', E==[-1,0,-1] and low==F(-1,4), f'{E}, {low}')
print('all as expected' if not bad else f'{bad} FAILED')
