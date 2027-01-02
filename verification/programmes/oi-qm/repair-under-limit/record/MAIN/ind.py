# written from the text of BUILD/REPORT-2.md only; law of motion KICK, q=3; numpy, many runs side by side
import numpy as np, sys
rng=np.random.default_rng(5)
q=3
# code: S_k = sum over cells of (al x + be p); generator X Z Z^-1 X^-1 1 shifted. Pairing with shift operators:
base=[(1,0),(0,1),(0,2),(2,0),(0,0)]   # (a,b) = X^a Z^b
G=[[base[(j-k)%5] for j in range(5)] for k in range(4)]
# digit read by generator (a,b) on (x,p): a*p - b*x
def coef(k,j): a,b=G[k][j]; return (-b%q,a)          # al,be
tab={}
for j in range(5):
  for a in range(3):
    for b in range(3):
      if (a,b)!=(0,0):
        s=tuple((coef(k,j)[0]*a+coef(k,j)[1]*b)%q for k in range(4)); assert s not in tab and any(s); tab[s]=(j,a,b)
assert len(tab)==40
look=np.zeros((81,3),int); look[:,0]=-1
for s,(j,a,b) in tab.items(): look[s[0]*27+s[1]*9+s[2]*3+s[3]]=(j,a,b)
class W: pass
def build(n,ncyc,Tq,dist):
  # particle lists; every run has same places, different digits. dist: list of (tick,cell,a[],b[]) handled as real particles from above
  P=[]  # dict
  def add(ty,x,y,vx,vy,**k): P.append(dict(ty=ty,x=x,y=y,vx=vx,vy=vy,**k)); return P[-1]
  U=lambda: rng.integers(0,q,n)
  Z=lambda: np.zeros(n,int)
  # contents: random p-linear: choose x,p uniform on S=0 : enumerate solutions
  return P,add,U,Z
sol=None
def solutions():
  import itertools
  C=np.array(list(itertools.product(range(3),repeat=10)))   # x0..x4,p0..p4
  M=np.array([[coef(k,j)[0] for j in range(5)]+[coef(k,j)[1] for j in range(5)] for k in range(4)])
  return C[((C@M.T)%3==0).all(1)]
sol=solutions(); assert len(sol)==729
def run(content,shifts,ncyc,tq,dirs,back=False):
  """content (n,10); shifts list of (tick,cell array?,a,b) : cell per run given -> 5 disturbers with zero amounts where not hit"""
  n=len(content); P,add,U,Z=build(n,0,0,0)
  cells=[add('cell',j,0,0,0,j=j,c=Z(),X=content[:,j].copy(),p=content[:,5+j].copy()) for j in range(5)]
  for m in range(ncyc):
    t0=32*m+10
    for i in range(8):
      at=t0+2*i
      add('probe',-at,0,1,0,k=i%4,e=i//4,c=Z(),X=Z(),p=U())
      add('tok',6,(at+6),0,-1,d=U(),t=0)
    # carrier flies left, meets probe 8 (last) just behind column 6: last probe at x=7 at t0+14+7
    T=t0+14+7
    add('car',7+T,0,-1,0,r=[[Z() for _ in range(4)] for _ in range(2)],m=0)
  qx=add('quest',-tq,0,1,0,c=Z(),X=dirs.copy(),p=U()); add('tok',-3,(tq-3),0,-1,d=U(),t=0)
  # five tokens fall on cells at once after the questioner has passed; then adder
  for j in range(5): add('tok',j,tq+8,0,-1,d=U(),t=0)
  ad=add('add',-(tq+12),0,1,0,c=Z())
  for (tk,cell,a,b) in shifts:
    for j in range(5):
      h=(cell==j); add('dis',j,-tk,0,1,a=np.where(h,a,0),b=np.where(h,b,0))
  E=tq+25
  snap=[{k:(v.copy() if isinstance(v,np.ndarray) else v) for k,v in p.items() if k!='r'} for p in P]
  F=('cell','probe','quest')
  pairs=[]
  def meet(A,B):
    s={}
    for p in P:
      k='a' if p['ty'] in A else 'b' if p['ty'] in B else None
      if k: s.setdefault((p['x'],p['y']),{'a':[],'b':[]})[k].append(p)
    return [(v['a'][0],v['b'][0]) for v in s.values() if len(v['a'])==1 and len(v['b'])==1]
  def sub(r,sg):
    if r==1:
      for d,c in meet(('dis',),('cell',)): c['X']=(c['X']+sg*d['a'])%q; c['p']=(c['p']+sg*d['b'])%q
    if r==2:
      for h,c in meet(('probe',),('cell',)):
        al,be=coef(h['k'],c['j'])
        h['X']=(h['X']+sg*(al*c['X']+be*c['p']))%q
        c['X']=(c['X']+sg*be*h['p'])%q; c['p']=(c['p']-sg*al*h['p'])%q
    if r==3:
      for h,c in meet(('quest',),('cell',)):
        x,p,f=c['X'],c['p'],h['c']
        if sg==1: c['X'],c['p']=np.where(f==1,p,np.where(f==2,(x+p)%q,x)),np.where(f==1,-x%q,p)
        else: c['X'],c['p']=np.where(f==1,-p%q,np.where(f==2,(x-p)%q,x)),np.where(f==1,x,p)
    if r==4:
      for h,c in meet(('add',),('cell',)): h['c']=(h['c']+sg*c['c'])%q
    if r==5:
      for t,c in meet(('tok',),F):
        if sg==-1: t['t']-=1
        if t['t']==0:
          if sg==1: c['c']=(c['c']+c['X'])%q; c['p'],t['d']=t['d'],c['p']
          else: c['p'],t['d']=t['d'],c['p']; c['c']=(c['c']-c['X'])%q
        if sg==1: t['t']+=1
    if r==6:
      for c,h in meet(('car',),('probe',)):
        if c['m']==0:
          e,k=h['e'],h['k']
          if sg==1: h['X']=(h['X']-h['c'])%q; h['c'],c['r'][e][k]=c['r'][e][k],h['c']
          else: h['c'],c['r'][e][k]=c['r'][e][k],h['c']; h['X']=(h['X']+h['c'])%q
    if r==7:
      for c,z in meet(('car',),('cell',)):
        if sg==-1: c['m']-=1
        R=c['r']; same=np.all([R[0][k]==R[1][k] for k in range(4)],0)
        L=look[R[0][0]*27+R[0][1]*9+R[0][2]*3+R[0][3]]; g=same&(L[:,0]==z['j'])
        z['X']=(z['X']-sg*np.where(g,L[:,1],0))%q; z['p']=(z['p']-sg*np.where(g,L[:,2],0))%q
        if sg==1: c['m']+=1
  for t in range(E):
    for r in range(1,8): sub(r,1)
    for p in P: p['x']+=p['vx']; p['y']+=p['vy']
  out=ad['c'].copy()
  if back:
    for t in range(E):
      for p in P: p['x']-=p['vx']; p['y']-=p['vy']
      for r in range(7,0,-1): sub(r,-1)
    ok=all(np.array_equal(p[k],s[k]) for p,s in zip(P,snap) for k in s)
    return out,ok
  return out,None
def truth(c,d):
  X=c[:,:5].sum(1)%3; Pp=c[:,5:].sum(1)%3
  return np.where(d==0,X,np.where(d==1,Pp,(X+Pp)%3))
if __name__=='__main__':
  # A: all 40 shifts x 32 ticks, random contents/directions, 4 cycles
  n=40*int(sys.argv[1]); bad=0; tot=0; S=[(j,a,b) for j in range(5) for a in range(3) for b in range(3) if (a,b)!=(0,0)]
  S=np.array(S*int(sys.argv[1]))
  for tk in range(40,72):
    c=sol[rng.integers(0,729,n)]; d=rng.integers(0,3,n)
    o,ok=run(c,[(tk,S[:,0],S[:,1],S[:,2])],4,150,d,back=(tk%8==0)); bad+=(o!=truth(c,d)).sum(); tot+=n
    if ok is not None: assert ok
  print('one shift, all 40 x 32 ticks:',tot,'wrong',bad,'; run back exact')
  c=sol[rng.integers(0,729,n)]; d=rng.integers(0,3,n)
  o,_=run(c,[(45,S[:,0],S[:,1],S[:,2]),(47,(S[:,0]+1)%5,S[:,1],S[:,2])],4,150,d); print('control two shifts: wrong',(o!=truth(c,d)).sum(),'of',n)
  o,_=run(c,[(45,S[:,0],S[:,1],S[:,2])],0,150,d); print('control no repair: wrong',(o!=truth(c,d)).sum(),'of',n)
  nc=20; sh=[]; t=33
  while t<32*nc-70: sh.append((t,rng.integers(0,5,n),rng.integers(0,3,n),rng.integers(0,3,n))); t+=int(rng.integers(62,75))
  o,_=run(c,sh,nc,32*nc+30,d); print('20 cycles,',len(sh),'shifts: wrong',(o!=truth(c,d)).sum(),'of',n)
