"""Exact small laws and the wave law with a background."""
from fractions import Fraction as Q
from itertools import product
import numpy as np
from math import lgamma
# contents: ('m',v) v=(x,y,z), open letter None: two-of-three; or all three settled (no mark). Share w of bodies without mark.
S=[1,-1]
def prep(a,w):                                     # question a, sign at random; gives {(content): [mass+, mass-]} by sign of a
    d={}
    for s in S:
        for o in product(S,repeat=2):
            v=list(o); v.insert(a,s); d.setdefault(tuple(v),{1:Q(0),-1:Q(0)})[s]+=Q(1,8)*w
        for m in range(3):
            if m==a: continue
            for o in S:
                v=[o]*3; v[a]=s; v[m]=0; d.setdefault(tuple(v),{1:Q(0),-1:Q(0)})[s]+=Q(1,8)*(1-w)
    return d
ODD=[o for o in product(S,repeat=3) if o[0]*o[1]*o[2]==-1]
def contact(v,w):                                   # keep as many letters as an odd answer allows, evenly among the best
    p=[a*b for a,b in zip(v,w)]; c=[sum(x!=0 and x!=y for x,y in zip(p,o)) for o in ODD]; B=[o for o,k in zip(ODD,c) if k==min(c)]
    return [(o,Q(1,len(B))) for o in B]
for w in (Q(0),Q(1,4),Q(1,2),Q(1)):
    P=[prep(a,w) for a in range(3)]; E=Q(0)
    for a in range(3):
        for (c,x),(d,y) in product(P[a].items(),P[a].items()):
            k=contact(c,d); E+=sum(x[s]*y[t]*q for s in S for t in S for o,q in k if o[a]!=s*t)/3
    ov=sum(min(sum(p.get(c,{0:Q(0)}).values()) for p in P) for c in set().union(*P))
    print('share without mark',w,': overlap',ov,' average comparison error',E,' bound overlap^2/6 =',ov**2/6,'reached' if E==ov**2/6 else '')
# six contents (last question, sign): mark fully shown, overwritten at each asking; all 36 pairs right?
def law6(c,d):
    F=[o for o in ODD if not(c[0]==d[0] and o[c[0]]!=c[1]*d[1])]; return {o:Q(1,len(F)) for o in F}
six=list(product(range(3),S)); print('six-content law: wrong chances',sum(law6(c,d).get(o,0)!=Q(1,4)*(1+(o[c[0]]*c[1]*d[1] if c[0]==d[0] else 0)) for c in six for d in six for o in ODD),'')
from itertools import permutations
same=lambda c,d:c[0]==d[0]
rel=[(pm,fl) for pm in permutations(range(3)) for fl in product(S,repeat=3)]
act=lambda g,c:(g[0][c[0]],c[1]*g[1][c[0]])
print('contact "same question?": unchanged by all',len(rel),'relabellings:',all(same(act(g,c),act(g,d))==same(c,d) for g in rel for c in six for d in six),'; undone by repetition on a blank:',all(((b^same(c,d))^same(c,d))==b for b in(0,1) for c in six for d in six))
# mark hidden by a background b in 0,1,2: body shows k=m+b and the two settled signs in the order m+1,m+2
def padded(a,with_b):
    d={}
    for b in range(3):
        for m in range(3):
            if m==a: continue
            for v in product(S,repeat=2): k=((m+b)%3,v)+((b,) if with_b else ()); d[k]=d.get(k,0)+Q(1,24)
    return d
for wb in (0,1):
    P=[padded(a,wb) for a in range(3)]; print('mark hidden by the background, seen','with' if wb else 'without','it: overlap',sum(min(p.get(c,Q(0)) for p in P) for c in set().union(*P)))
def refs(a,n):                                      # the same with n reference bodies prepared by X
    d={}
    for b in range(3):
        for m in range(3):
            if m==a: continue
            for mr in product((1,2),repeat=n): k=((m+b)%3,)+tuple((x+b)%3 for x in mr); d[k]=d.get(k,0)+Q(1,6*2**n)
    return d
for n in (1,2,4,8):
    P=[refs(a,n) for a in range(3)]; print('background never read, but',n,'own X-bodies as reference: overlap',sum(min(p.get(c,Q(0)) for p in P) for c in set().union(*P)))
# waves with background: nu = energy per way in every channel
rng=np.random.default_rng(2)
B=[np.array(v)/np.linalg.norm(v) for v in ([1,1],[1,-1],[1,1j],[1,-1j],[1,0],[0,1])]
def logI0(x): return np.where(x<50,np.log(np.i0(np.minimum(x,50))),x-.5*np.log(2*np.pi*np.maximum(x,1)))
def overlap(s2,N=60000):
    z=np.exp(2j*np.pi*rng.random(N))[:,None]*B[0]+(rng.normal(size=(N,2))+1j*rng.normal(size=(N,2)))*s2**.5
    l=np.stack([logI0(abs(z @ p.conj())/s2) for p in B]); m=l.max(0); e=np.exp(l-m); q=[e[2*i]+e[2*i+1] for i in range(3)]
    return (np.minimum(np.minimum(q[0],q[1]),q[2])/q[0]).mean(), ((2*(z[:,0].conj()*z[:,1]).real)/(abs(z)**2).sum(1)).mean()
print('background | comparison error | bound | error of naming an unused question: complete look, look through an amplifier with the same background | largest message')
for nu in (0.02,.05,.1,.25,.5,1.,2.):
    O,V=overlap(nu/2); O2,_=overlap(nu); print('%.2f | %.3f | %.4f | %.3f  %.3f | %.2f'%(nu,(1-V*V)/2,O*O/6,O/3,O2/3,(1-O2)/2))
