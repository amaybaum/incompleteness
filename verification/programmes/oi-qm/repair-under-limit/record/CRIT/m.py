# own step machine for law KICK (written from REPORT-2 text); per-run faults, counters and ticks are arrays
import numpy as np, itertools, sys
q=3; rg=np.random.default_rng(int(sys.argv[2]) if len(sys.argv)>2 else 1)
base=[(1,0),(0,1),(0,2),(2,0),(0,0)]
CO=[[(-base[(j-k)%5][1]%3,base[(j-k)%5][0]) for j in range(5)] for k in range(4)]
LK=np.zeros((81,3),np.int16); LK[:,0]=-1
for j in range(5):
  for a in range(3):
    for b in range(3):
      if a or b:
        i=0
        for k in range(4): i=i*3+(CO[k][j][0]*a+CO[k][j][1]*b)%3
        assert LK[i,0]==-1; LK[i]=(j,a,b)
C=np.array(list(itertools.product(range(3),repeat=10)),np.int16)
SOL=C[((C @ np.array([[c[0] for c in r]+[c[1] for c in r] for r in CO]).T)%3==0).all(1)]; assert len(SOL)==729
SH=np.array([(a,b) for a in range(3) for b in range(3) if a or b])
def world(n,M,cont):
  P={}
  U=lambda: rg.integers(0,3,n).astype(np.int16); Z=lambda: np.zeros(n,np.int16)
  def add(nm,ty,x,y,vx,vy,**f): P[nm]=dict(ty=ty,x=x,y=y,vx=vx,vy=vy,**f)
  for j in range(5): add(('cell',j),'cell',j,0,0,0,j=j,c=Z(),X=cont[:,j].copy(),p=cont[:,5+j].copy())
  for m in range(M):
    for i in range(8):
      a=32*m+10+2*i
      add(('probe',m,i),'probe',-a,0,1,0,i=i,c=Z(),X=Z(),p=U()); add(('tok',m,i),'tok',6,a+6,0,-1,d=U(),t=Z())
    add(('car',m),'car',32*m+38,0,-1,0,m=Z(),**{'r%d'%i:Z() for i in range(8)})
  return P,add,U,Z
def question(P,add,U,Z,T,d):
  add('q','quest',-T,0,1,0,c=Z(),X=d.astype(np.int16).copy(),p=U()); add('qt','tok',-3,T-3,0,-1,d=U(),t=Z())
  for j in range(5): add(('at',j),'tok',j,T+8,0,-1,d=U(),t=Z())
  add('ad','add',-(T+12),0,1,0,c=Z(),X=Z(),p=U())
PAIR=('cell','probe','quest','add')
def act(S):
  by={}
  for p in S: by.setdefault(p['ty'],[]).append(p)
  one=lambda t: by[t][0] if len(by.get(t,()))==1 else None
  c,h,qu,ad,tk,car=(one(t) for t in('cell','probe','quest','add','tok','car'))
  if h and c:
    al,be=CO[h['i']%4][c['j']]
    h['X'][:]=(h['X']+al*c['X']+be*c['p'])%3; c['X'][:]=(c['X']+be*h['p'])%3; c['p'][:]=(c['p']-al*h['p'])%3
  if qu and c:
    f=qu['c']; x,p=c['X'].copy(),c['p'].copy(); c['X'][:]=np.where(f==1,p,np.where(f==2,(x+p)%3,x)); c['p'][:]=np.where(f==1,-x%3,p)
  if ad and c: ad['c'][:]=(ad['c']+c['c'])%3
  if tk:
    prs=[p for t in PAIR for p in by.get(t,())]
    if len(prs)==1:
      z=prs[0]; o=tk['t']==0; z['c'][:]=np.where(o,(z['c']+z['X'])%3,z['c']); a=z['p'].copy(); z['p'][:]=np.where(o,tk['d'],a); tk['d'][:]=np.where(o,a,tk['d']); tk['t']+=1
  if car and h:
    o=car['m']==0; r=car['r%d'%h['i']]; a=h['c'].copy(); h['X'][:]=np.where(o,(h['X']-a)%3,h['X']); h['c'][:]=np.where(o,r,a); r[:]=np.where(o,a,r)
  if car and c:
    i0=((car['r0']*3+car['r1'])*3+car['r2'])*3+car['r3']; i1=((car['r4']*3+car['r5'])*3+car['r6'])*3+car['r7']
    L=LK[i0]; g=(i0==i1)&(L[:,0]==c['j']); c['X'][:]=(c['X']-g*L[:,1])%3; c['p'][:]=(c['p']-g*L[:,2])%3; car['m']+=1
def go(P,E,faults=()):
  # faults: list of (tick array, name, field, amount array); applied at the start of the tick
  pl=list(P.values()); ft=[(np.asarray(t),P[nm][f],np.asarray(a),f in('t','m')) for t,nm,f,a in faults if nm in P]
  for t in range(E):
    for tt,arr,a,cnt in ft:
      h=tt==t
      if h.any(): arr[h]=(arr[h]+(a[h] if a.ndim else a)) if cnt else (arr[h]+(a[h] if a.ndim else a))%3
    s={}
    for p in pl: s.setdefault((p['x'],p['y']),[]).append(p)
    for S in s.values():
      if len(S)>1: act(S)
    for p in pl: p['x']+=p['vx']; p['y']+=p['vy']
def test(n,M,faults=(),mod=None,T=None,E=None):
  c=SOL[rg.integers(0,729,n)]; d=np.arange(n)%3; P,add,U,Z=world(n,M,c); T=T or 32*M+10; question(P,add,U,Z,T,d)
  if mod: mod(P)
  go(P,T+20,faults)
  X=c[:,:5].sum(1)%3; Q=c[:,5:].sum(1)%3; tr=np.where(d==0,X,np.where(d==1,Q,(X+Q)%3))
  return P['ad']['c']!=tr if 'ad' in P else None
def shifts(tick,j,ab):   # as faults on cells
  out=[]
  for i in range(5):
    for f,k in(('X',0),('p',1)): out.append((np.where(j==i,tick,-1),('cell',i),f,ab[:,k]))
  return out
if __name__=='__main__':
  w=sys.argv[1]
  if w=='1':
    M=4; tk=np.repeat(np.arange(42,32*M+30),40*18); n=len(tk); j=(np.arange(n)//3)%5; ab=SH[(np.arange(n)//15)%8]
    b=test(n,M,shifts(tk,j,ab)); W=np.array([b[tk==t].mean() for t in range(42,32*M+30)])
    print('one shift, question at tick 138: runs',n,'; wrong share per tick of the shift, ticks with any wrong:',[(t+42,round(x,2)) for t,x in enumerate(W) if x>0])
  if w=='2':
    M=5; R=30; tot={}
    for ty,fs in(('probe',('X','p','c')),('tok',('d',)),('car',['r%d'%i for i in range(8)]),('cell',('X','p','c'))):
      for f in fs:
        FL=[];lab=[]
        names=[('probe',1,i) for i in range(8)] if ty=='probe' else [('tok',1,i) for i in range(8)] if ty=='tok' else [('car',1)] if ty=='car' else [('cell',i) for i in range(5)]
        TK=np.arange(42,42+48); K=len(names)*len(TK)*2; n=K*R; u=np.arange(n)//R; a=u%2+1; tk=TK[(u//2)%len(TK)]; who=u//2//len(TK)
        b=test(n,M,[(np.where(who==i,tk,-1),nm,f,a) for i,nm in enumerate(names)]).reshape(K,R)
        bad=b.any(1); lt=[(names[who[k*R]],int(tk[k*R])) for k in np.nonzero(bad)[0]]
        tot.setdefault(ty,[0,0]); tot[ty][0]+=bad.sum(); tot[ty][1]+=K
        print('fault',ty,f,': fatal',bad.sum(),'of',K,'; at',sorted(set(lt),key=str)[:12] if ty!='cell' else '',flush=True)
    print({k:(int(v[0]),v[1]) for k,v in tot.items()})
  if w=='3':
    M=5;R=60
    for f,ty in(('t','tok'),('m','car')):
      names=[('tok',1,i) for i in range(8)] if ty=='tok' else [('car',1)]
      TK=np.arange(42,42+48); am=np.array([1,-1,2]); K=len(names)*len(TK)*3; n=K*R; u=np.arange(n)//R; who=u//3//len(TK); tk=TK[(u//3)%len(TK)]
      b=test(n,M,[(np.where(who==i,tk,-1),nm,f,am[u%3]) for i,nm in enumerate(names)]).reshape(K,R)
      print('wrong count',ty,f,'(+1,-1,+2): fatal',b.any(1).sum(),'of',K,flush=True)
    names=[('probe',1,i) for i in range(8)]+[('tok',1,i) for i in range(8)]+[('car',1)]+[('cell',i) for i in range(5)]
    for what in('missing','1 late','2 late','1 early'):
      r1=[];r2=[]
      for nm in names:
        def mod(P):
          if what=='missing': P.pop(nm)
          else:
            p=P[nm]; k={'1 late':1,'2 late':2,'1 early':-1}[what]
            if nm[0]=='cell': p['x']+=k
            else: p['x']-=k*p['vx']; p['y']-=k*p['vy']
        n=960; b=test(n,M,mod=mod); r1.append(b.mean())
        tk=rg.integers(33,80,n); b=test(n,M,shifts(tk,rg.integers(0,5,n),SH[rg.integers(0,8,n)]),mod=mod); r2.append(b.mean())
      f=lambda r:{'probe':int((np.array(r[:8])>0).sum()),'tok':int((np.array(r[8:16])>0).sum()),'car':round(r[16],2),'cell':[round(x,2) for x in r[17:]]}
      print(what,': alone fatal:',f(r1),'; with one shift nearby:',f(r2),flush=True)
  if w=='4':
    M=6; G=np.arange(1,75); R=60; ph=np.arange(32); K=len(G)*32; n=K*R; u=np.arange(n)//R; g=G[u//32]; t1=42+u%32
    b=test(n,M,shifts(t1,rg.integers(0,5,n),SH[rg.integers(0,8,n)])+shifts(t1+g,rg.integers(0,5,n),SH[rg.integers(0,8,n)])).reshape(len(G),32,R).mean(2)
    print('two shifts: distance -> phases (of 32) with wrong answers, worst share'); print([(int(G[i]),int((b[i]>0).sum()),round(b[i].max(),2)) for i in range(len(G)) if G[i]%4==0 or G[i]>48])
