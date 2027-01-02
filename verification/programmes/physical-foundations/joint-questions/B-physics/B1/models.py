"""Exact small models and numerical checks."""
from fractions import Fraction as Q
from itertools import product
import numpy as np, math
# 1. two-of-three contents: a body holds settled answers for two of X,Y,Z; the third is open. Odd contact.
C=[(m,v) for m in range(3) for v in product((1,-1),repeat=2)]          # m = open letter
def val(c,a): m,v=c; r=[i for i in range(3) if i!=m]; return None if a==m else v[r.index(a)]
def prep(a,s): L=[c for c in C if val(c,a)==s]; return {c:Q(1,len(L)) for c in L}
def contact(c,d,par):                                                  # answers (XX,YY,ZZ), product = par
    fix=[val(c,a)*val(d,a) if c[0]!=a and d[0]!=a else 0 for a in range(3)]
    O=[o for o in product((1,-1),repeat=3) if o[0]*o[1]*o[2]==par and all(f in(0,x) for f,x in zip(fix,o))]
    return {o:Q(1,len(O)) for o in O}
def law(P,R,par):
    r={}
    for (c,p),(d,q) in product(P.items(),R.items()):
        for o,k in contact(c,d,par).items(): r[o]=r.get(o,0)+p*q*k
    return r
bad=0
for a,s,b,t in product(range(3),(1,-1),range(3),(1,-1)):
    L=law(prep(a,s),prep(b,t),-1)
    for o in product((1,-1),repeat=3):
        want=Q(1,4)*(1+(o[a]*s*t if a==b else 0)) if o[0]*o[1]*o[2]==-1 else 0
        bad+=L.get(o,0)!=want
print('two-of-three law, odd sign, 36 pairs of preparations: wrong chances',bad)
ov=lambda *P:sum(min(p.get(c,Q(0)) for p in P) for c in C)
print('overlap of contents X+,Z+ :',ov(prep(0,1),prep(2,1)),'; X+,Y+,Z+ :',ov(*[prep(a,1) for a in range(3)]))
# 2. full contents (x,y,z all settled, contents show nothing): even sign exact for y=xz; odd sign: smallest total error
E=[(x,x*z,z) for x in(1,-1) for z in(1,-1)]
mix=[{c:Q(1,4) for c in E}]*3
print('reciprocal bits: even comparisons right in',sum((c[0]*d[0])*(c[2]*d[2])==c[1]*d[1] for c in E for d in E),'of 16; overlap of X+,Y+,Z+ =',sum(min(Q(1,2)*(c[a]==1) for a in range(3)) for c in E))
# 3. fair capture: lumps of energy pass between channels at random until one has all: chance = share (exact, 6 lumps, 4 channels)
n=6; S=[s for s in product(range(n+1),repeat=4) if sum(s)==n]; ok=True
for s in S:
    live=[i for i in range(4) if s[i]]
    if len(live)<2: continue
    mv=[(i,j) for i in live for j in live if i!=j]; e=Q(0)
    for i,j in mv: t=list(s); t[i]-=1; t[j]+=1; e+=Q(t[0],n)
    ok&= e/len(mv)==Q(s[0],n)
print('fair capture: share is kept on average in all',len(S),'divisions:',ok)
# 4. mixing of two waves: dC=a b^T, da=-C conj b, db=-C^T conj a, conserves energy; names no axis
rng=np.random.default_rng(1)
def unit(): v=rng.normal(size=2)+1j*rng.normal(size=2); return v/np.linalg.norm(v)
def d(y): a,b,c=y; return [-c @ b.conj(),-c.T @ a.conj(),np.outer(a,b)]
def rk(y,T,n):
    h=T/n
    for _ in range(n):
        k1=d(y);k2=d([u+h/2*k for u,k in zip(y,k1)]);k3=d([u+h/2*k for u,k in zip(y,k2)]);k4=d([u+h*k for u,k in zip(y,k3)])
        y=[u+h/6*(p+2*q+2*r+s) for u,p,q,r,s in zip(y,k1,k2,k3,k4)]
    return y
st=lambda a:np.array([2*(a[0].conj()*a[1]).real,2*(a[0].conj()*a[1]).imag,abs(a[0])**2-abs(a[1])**2])
m=0
for _ in range(5):
    a,b=unit(),unit(); A,B,Cc=rk([a,b,np.zeros((2,2),complex)],6,600)
    m=max(m,abs(Cc-math.tanh(6)*np.outer(a,b)).max(),abs(A-a/math.cosh(6)).max())
    u,v=st(a),st(b); K=np.outer(a,b)
    for s in(1,-1):
        for t in(1,-1):
            amp=(K[0,0]+s*K[1,1]) if t==1 else (K[0,1]+s*K[1,0])
            m=max(m,abs(abs(amp)**2/2-(1+s*u[0]*v[0]+t*u[2]*v[2]-s*t*u[1]*v[1])/4))
print('two waves pass wholly into the product wave (tanh law), shares as in Lean: largest deviation %.1e'%m)
# 5. same law, strong prepared product wave: amplifies one body without noise, hence X, Y and Z of it all readable
a=unit(); G=1000.; A,B,Cc=rk([a,np.zeros(2,complex),G*np.eye(2,dtype=complex)],4/G,800)
n2=np.linalg.norm(A)**2; print('strong wave: energy of the body grows x%.0f, direction error %.1e'%(n2,abs(st(A)/n2-st(a)).max()),'; copy on the partner x%.0f'%(np.linalg.norm(B)**2))
# 6. background waves of half a quantum per way: contents overlap, so the odd sign can't be exact (error >= overlap^2/3, summed over three)
def logi0(x): return np.log(np.i0(np.minimum(x,600)))
for nu in (.5,.1,.02):
    s2=nu/2; N=100000; ps=[np.array([1,1])/2**.5,np.array([1,1j])/2**.5,np.array([1,0])]
    ph=np.exp(2j*np.pi*rng.random(N)); z=ph[:,None]*ps[0]+(rng.normal(size=(N,2))+1j*rng.normal(size=(N,2)))*s2**.5
    l=[logi0(abs(z @ p.conj())/s2) for p in ps]; w=np.exp(np.minimum(0,np.minimum(l[1],l[2])-l[0])).mean()
    print('background %.2f quantum per way: overlap %.3f, so average comparison error at least %.4f'%(nu,w,w*w/3))
