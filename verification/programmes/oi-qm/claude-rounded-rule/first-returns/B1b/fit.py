import numpy as np
rng=np.random.default_rng(5)
def load(fs):
  o=[]
  for f in fs:
    for l in open(f):
      p=l.split()
      if not p: continue
      if p[0]=='H': d=dict(B=float(p[10]),L=int(p[4]),W=int(p[5]),q=int(p[8]),r=int(p[2]),a0=float(p[18]),EL=float(p[22]),E1=float(p[24]),P=[])
      elif p[0]=='P': d['P'].append((float(p[1]),float(p[3]),float(p[11]),float(p[13]),float(p[5])))
      elif p[0]=='F': d['N']=float(p[4]);d['nper']=float(p[10]);d['mx']=float(p[16]); o.append(d)
  return o
def boot(x,y,g,n=2000):
  s=np.polyfit(x,y,1)[0]; gs=[np.flatnonzero(g==u) for u in np.unique(g)]; b=[]
  for _ in range(n):
    i=np.concatenate([rng.choice(j,len(j)) for j in gs]); b.append(np.polyfit(x[i],y[i],1)[0])
  return "%.3f  95%% [%.3f, %.3f]"%(s,*np.percentile(b,[2.5,97.5]))
def arr(D,f): return np.array([f(d) for d in D])
def rep(D,name,key='L'):
  c=[d for d in D if d['N']>0]; x=np.log(arr(c,lambda d:d[key])); g=arr(c,lambda d:d[key]); y=np.log(arr(c,lambda d:d['N']))
  print(name,'runs',len(D),'crossed',len(c)); print('   exponent of N:',boot(x,y,g)); 
  if key=='L': print('   exponent of N/a0^2:',boot(x,y-2*np.log(arr(c,lambda d:d['a0'])),g))
  for u in np.unique(g): 
    s=[d for d in c if d[key]==u]; n=np.array([d['N'] for d in s]); print('    %s=%g n=%d median N %.4g geomean %.4g (se log %.2f), N/a0^2 geomean %.4g'%(key,u,len(s),np.median(n),np.exp(np.log(n).mean()),np.log(n).std(ddof=1)/len(n)**.5,np.exp(np.mean([np.log(d['N']/d['a0']**2) for d in s]))))
def noise(D,name):
  print(name,'noise coefficient mean(a0^2 delta^2/n) at n=2,4,8 (white-noise value 0.00975) and long-wave drift per period to n=8, times a0^2')
  X=[];Y=[];Z=[]
  for u in sorted({d['L'] for d in D}):
    s=[d for d in D if d['L']==u]; v=[]
    for n in (2,4,8): v.append(np.array([ (lambda p:d['a0']**2*p[1]**2/p[0])(min(d['P'],key=lambda p:abs(p[0]-n))) for d in s]))
    e=np.array([(lambda p:(p[2]-d['EL'])/d['E1']*d['a0']**2/p[0])(min(d['P'],key=lambda p:abs(p[0]-8))) for d in s])
    print('    L=%d n=%d'%(u,len(s)),' '.join('%.5f+-%.5f'%(a.mean(),a.std()/len(a)**.5) for a in v),' drift*a0^2 %.3f+-%.3f'%(e.mean(),e.std()/len(e)**.5)); X+=[np.log(u)]*len(s);Z+=list(e)
  X=np.array(X);Z=np.array(Z);b=[np.polyfit(X[i],Z[i],1)[0] for i in (rng.integers(0,len(X),len(X)) for _ in range(1000))]
  print('    d(drift*a0^2)/d ln L = %.3f 95%% [%.3f, %.3f]'%(np.polyfit(X,Z,1)[0],*np.percentile(b,[2.5,97.5])))
w1=load(['W1a.txt','W128.txt']); w2=load(['W2a.txt','W2b.txt']); w2s=load(['W1c.txt']); bs=load(['W2c.txt'])
rep(w1,'WARM B=1 q=4096'); noise(w1,'WARM B=1'); print('   B=2 series max|u|>4750:',sum(d['mx']>4750 for d in w2)); rep(w2,'WARM B=2 q=10000'); noise(w2,'WARM B=2')
rep(w2s,'WARM B=2 q=4096 (some reached the ends)')
rep([d for d in w1+w2+bs if d['L']==32],'WARM L=32, against B','B')
K=load(['K.txt']); noise([d for d in K if d['r']==2],'CONTROL iid'); noise([d for d in K if d['r']==3],'CONTROL links')
A=load(['A.txt'])
for W in (16,32,64,128): 
  s=[d for d in A if d['W']==W]; v=np.array([d['a0']**2*d['P'][-1][1]**2/d['P'][-1][0] for d in s]);print('BOX 32xWxW W=%d n=%d a0^2 d^2/n = %.5f +- %.5f  (white: %.5f)'%(W,len(s),v.mean(),v.std()/len(v)**.5,.00975*(32/W)**2))
C=load(['C2.txt'])
for B in (1,2,4,8): 
  s=[d for d in C if d['B']==B and d['W']==1]; x=np.log(arr(s,lambda d:d['L'])); g=arr(s,lambda d:d['L']); y=np.log(arr(s,lambda d:d['N']));print('COLD B=%g L=16..1024 exponent of N:'%B,boot(x,y,g,500),' in ticks: +1 ')
s=[d for d in C if d['L']==64 and d['N']>0 and 8<=d['B']<=256]; print('COLD L=64, N against B (8..256):',boot(np.log(arr(s,lambda d:d['B'])),np.log(arr(s,lambda d:d['N'])),arr(s,lambda d:d['B']),500))
