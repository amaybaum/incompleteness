import numpy as np
L=12;k=2*np.pi/L; n=np.arange(L); X,Y=np.meshgrid(n,n,indexing='ij'); C=lambda q:np.cos(q).mean()
qs=np.array([(2,1),(1,-1),(-2,1),(-1,-1)])*k; w=np.arccos([C(q) for q in qs])*[1,1,-1,-1]
def S(x): return np.roll(x,1,0)+np.roll(x,-1,0)+np.roll(x,1,1)+np.roll(x,-1,1)
def ang(x,y):
    c=S(np.cos(x)); s=S(np.sin(x)); return 2*np.arctan2(s,c)-y
def lin(x,y): return S(x)/2-y
def qua(x,y): return S(x)/2-y-.25*sum((np.roll(x,j,a)-x)**3 for j in(1,-1) for a in(0,1))
def P(x,y): return -(x*(np.roll(y,-1,1)-np.roll(y,1,1))).sum()   # weight sin q_2
def E(x,y): return (x*x+y*y-x*S(y)/2).sum()
ph=np.array([0,0,0,np.pi/2])
def init(e,t): return e*sum(np.cos(q[0]*X+q[1]*Y-W*t+p) for q,W,p in zip(qs,w,ph))
for nm,f in (('angle',ang),('quartic control',qua),('wave rule control',lin)):
  for sg in (1,-1):
    for e in (.02,.04,.08):
      ph=np.array([0,0,0,sg*np.pi/2]); x,y=init(e,0),init(e,-1); p=[];en=[]
      for t in range(401): p.append(P(x,y)); en.append(E(x,y)); x,y=f(x,y),x
      a=np.polyfit(np.arange(401),p,1)[0]; ab=2*sum(abs(np.sin(q[1])*np.sin(W))*e*e*L*L/2 for q,W in zip(qs,w))
      print(nm,'phase',sg,'eps',e,'slope/eps^4 %.4f'%(a/e**4),'relative per tick %.2e'%(a/ab),'P0/abs %.1e'%(p[0]/ab),'max|dP|/abs %.1e'%(np.ptp(p)/ab))
A,B=C(qs[0]),C(qs[1]); s=C(qs[0]+qs[1]);u=C(qs[0]+qs[2]);v=C(qs[0]+qs[3]); b=qs[0][1]
print('predicted |slope|/eps^4 (first order): %.4f'%abs(2*np.sin(b)*(A-B)*(1+s+v-u-2*A*B)*4*L*L/8))
