# (1) duller y: do the two laws with the wrong turn sign die with more cells?  (2) halves law with a fresh partner on ONE side only
import itertools, numpy as np
from fractions import Fraction as F
src=open('f.py').read(); exec(src[:src.index('def run')]); exec(src[src.index('# (2)'):src.index("print('halves, y1 beside")])
rng=np.random.default_rng(5)
def walk(n,c,q,eta,steps):
    g=law(*c); N=4**n; keys=[''.join(t) for t in itertools.product(I,repeat=n)]; pos={k:i for i,k in enumerate(keys)}
    A=[]
    for u in range(n):
        for v in range(n):
            if u!=v:
                ix=[];sg=[]
                for k in keys:
                    l=list(k); l[u],l[v]=pi[k[u]+k[v]]; ix.append(pos[''.join(l)]); sg.append(g[k[u]+k[v]])
                A.append((np.array(ix),np.array(sg,float)))
    for u in range(n):
        A+= [(np.array([pos[k[:u]+{'x':'p','p':'x'}.get(k[u],k[u])+k[u+1:]] for k in keys]),np.array([q if k[u]=='y' else 1. for k in keys]))]*(n-1)
    B={}
    for o in 'xpy':
        m=np.zeros((2,4)); m[:,0]=1; m[0,I.index(o)]=1; m[1,I.index(o)]=-1
        if o=='y': m[:,3]*=eta
        B[o]=m
    big=np.concatenate([B['x'],B['p'],B['y']]) if eta else np.concatenate([B['x'],B['p']])
    least=1; s=np.zeros(N)
    for k in keys: s[pos[k]]=1. if all(ch in('1','x') for ch in k) else 0.
    for t in range(steps):
        ix,sg=A[rng.integers(len(A))]; s=sg*s[ix]
        T=s.reshape((4,)*n)
        for a in range(n): T=np.moveaxis(np.tensordot(big,T,axes=(1,a)),0,a)
        least=min(least,T.min())
        if least<-1e-9: return round(float(least),4),t+1
    return round(float(least),4),steps
for q,c in ((1,(1,1,1,1)),(-1,(1,1,1,-1)),(1,(1,1,1,-1)),(-1,(1,1,1,1))):
    print('turn',q,'p1x2 sign',c[3],{(n,eta):walk(n,c,q,eta,1200) for n in(3,4,5) for eta in(0,.3,.6,.9,1)},flush=True)
# halves on three cells: contacts (0,1),(0,2) only, cell 0 always in the first role
def con(s,u,v):
    t={}
    for k in s:
        l=list(k); val=F(0)
        for j,g in M[k[u]+k[v]].items(): l[u],l[v]=j; val+=g*s[''.join(l)]
        t[k]=val
    return t
K=[''.join(t) for t in itertools.product(I,repeat=3)]
s={k:F(1) if k[0] in'1p' and k[1] in'1x' and k[2] in'1p' else F(0) for k in K}
s={k:(-v if k[2]=='p' else v) for k,v in s.items()}
def least(s): return min(sum(s[''.join(o[i] if m>>i&1 else '1' for i in range(3))]*(-1)**bin(m&f).count('1') for m in range(8))/8 for o in itertools.product('xpy',repeat=3) for f in range(8))
w=con(s,0,1); a=con(w,0,2); b=con(a,0,2); 
print('halves, one side only: least chances after 01; 01,02; 01,02,01; 01,02,02,01:',[str(least(z)) for z in(w,a,con(a,0,1),con(b,0,1))])
