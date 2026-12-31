"""Own exact check of the noise limit: full probability law of small observers under the rounded rule, prescribed surroundings, noise d on every written value.
Bound (Lean `forget`): J(2m) <= (1-d)^m * 2 n ln q ; for q = 2 (`forget_two`): (1-d)^(2m) * 2 n ln 2.  Control: noise that resets to 0."""
import numpy as np
from itertools import product
from math import log
def J(f): g=f[f>0]; return float((g*np.log(g)).sum())+log(f.size)
def test(q,cells,d,T,seed,reset=False):
    n=len(cells); S=np.array(list(product(range(q),repeat=n))); N=len(S); w=q**np.arange(n)[::-1]; r=np.random.default_rng(seed)
    adj=np.array([[int(sum(abs(a-b) for a,b in zip(c,e))==1) for e in cells] for c in cells]); out=6-adj.sum(1)
    M=np.full((q,q),0.0 if reset else d/q)+(1-d)*np.eye(q)
    if reset: M[:,0]+=d
    f=np.zeros((N,N)); f[r.integers(N),r.integers(N)]=1; worst=0; js=[]
    for t in range(1,T+1):
        ext=np.array([r.integers(0,q,o).sum() for o in out])               # prescribed values outside, new at every tick
        g=np.empty_like(f)
        fire=((S@adj+ext+1)//3)                                            # for each newer slice v
        for v in range(N):
            new=((fire[v]-S)%q)@w; h=np.zeros(N); h[new]=f[:,v]; h=h.reshape((q,)*n)
            for i in range(n): h=np.moveaxis(np.tensordot(h,M,(i,0)),-1,i)
            g[v]=h.ravel()
        f=g
        if t%2==0:
            b=(1-d)**(t if q==2 else t//2)*2*n*log(q); js.append(J(f)); worst=max(worst,js[-1]/b)
    return worst,js[-1]
line=lambda n:[(i,0,0) for i in range(n)]
sq=[(0,0,0),(1,0,0),(0,1,0),(1,1,0)]
for q,c,d,T in((2,line(4),.1,60),(2,sq,.03,60),(2,line(5),.2,30),(3,line(3),.1,60),(3,line(2),.3,30),(5,line(2),.1,40)):
    w=[test(q,c,d,T,s) for s in range(3)]; print('q',q,'cells',len(c),'d',d,'largest J/bound %.3f'%max(x[0] for x in w),'J at the end %.4f'%max(x[1] for x in w), 'OK' if max(x[0] for x in w)<=1+1e-9 else 'VIOLATED')
print('control, noise resetting to 0: J/bound reaches %.1f'%test(2,line(4),.1,60,0,True)[0])
