# own check: random plans of world.py against projectors on state vectors; start chances from my own formula, not from check.py
import sys,time; sys.path.insert(0,'BUILD'); from world import World
import numpy as np, itertools as I, random
random.seed(int(sys.argv[1])); W=World(3); r2=2**-.5
X=np.diag([1.,-1]);P=np.array([[0,1.],[1,0]]);E=np.eye(2)
def op(w):
    m=np.ones((1,1))
    for c in w: m=np.kron(m,{'X':X,'P':P,'I':E}[c])
    return m
menu=[''.join(w) for w in I.product('IXP',repeat=3) if 1<=sum(c!='I' for c in w)<=2]; O={m:op(m) for m in menu}
def law(x,p,s,a):   # fits 1/sqrt2 to x and to (-1)^s p; E[xp]=(-1)^s(sqrt2-1), so x=p=wrong never happens
    u,v,A,k=1-2*x,1-2*p,1-2*a,1-2*s
    return (1+A*u*r2+A*k*v*r2+k*u*v*(2**.5-1))/4
cols=[(s,a) for s in I.product((0,1),repeat=3) for a in I.product((0,1),repeat=3)]
pr=np.array([np.prod([(l[3*i+2]==s[i])*law(l[3*i],l[3*i+1],s[i],a[i]) for i in range(3)]) for l in W.lam for s,a in cols]).reshape(len(W.lam),64)
psi=[]
for s,a in cols:
    v=np.ones(1)
    for i in range(3):
        g=(1-2*a[i])*(X+(1-2*s[i])*P)*r2; q=(E+g)/2 @ np.array([.6,.37]); v=np.kron(v,q/np.linalg.norm(q))
    psi.append(v)
psi=np.array(psi).T
for L,N in((4,200),(3,60),(5,60)):
  worst=0;bad=[]
  for _ in range(N):
    plan=[random.choice(menu) for _ in range(L)]; st=W.start(); w=np.ones((1,len(W.lam))); ps=psi[None]
    for a in plan:
        st,ch=W.act(st,W.ix[a]); w=(w[:,:,None]*ch).transpose(0,2,1).reshape(-1,len(W.lam))
        ps=np.stack([(ps+O[a] @ ps)/2,(ps-O[a] @ ps)/2],1).reshape(-1,8,64)
    d=abs(w @ pr-(ps**2).sum(1)).max(); worst=max(worst,d)
    if d>1e-9: bad.append((plan,round(d,3)))
  print('acts',L,'plans',N,'wrong',len(bad),bad[:2],'largest %.1e'%worst,'cpu %.1f'%time.process_time(),flush=True)
