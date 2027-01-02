import re,math,random,glob
from collections import defaultdict
random.seed(1)
runs=[];cur=None
for f in 'out2.txt out3.txt out5.txt out6.txt out8.txt out9.txt out12.txt out13.txt out14.txt'.split():
  for l in open(f):
    m=re.match(r'# rule(\d) q(\d+) box (\d+)x(\d+)x(\d+) B(\S+) w(\d)',l)
    if m: cur=dict(rule=int(m[1]),q=int(m[2]),L=int(m[5]),B=float(m[6]),d={},e={},h={},mx=0);runs.append(cur)
    m=re.match(r'n=(\S+) .*heat/tick=(\S+) Elow/L0=(\S+) k0share=(\S+) mx=(\d+).*d:(.*)\|a\|',l)
    if m:
      n=float(m[1]);r=2**round(math.log2(max(n,.5)));cur['mx']=max(cur['mx'],int(m[5]))
      if abs(n-r)<.1: cur['d'][r]=[float(x)**2 for x in m[6].split()];cur['e'][r]=float(m[3])-1;cur['h'][r]=float(m[2])
    if l.startswith('LIFE'):
      m=re.search(r'N= (\S+) (\S+)',l);cur['N']=float(m[1]);cur['ok']=m[2]=='reached'
      m=re.search(r'ENDS t=(\S+)',l);cur['t']=float(m[1]) if m else None
mean=lambda v:sum(v)/len(v)
def slope(pts): # weighted by 1/var ln; pts (x,y,w)
  W=sum(p[2] for p in pts);xm=sum(p[0]*p[2] for p in pts)/W;ym=sum(p[1]*p[2] for p in pts)/W
  return sum(p[2]*(p[0]-xm)*(p[1]-ym) for p in pts)/sum(p[2]*(p[0]-xm)**2 for p in pts)
def boot(groups,stat,wt,n=2000):
  Ls=sorted(groups);f=lambda g:slope([(math.log(L),math.log(stat(g[L])),wt(groups[L])) for L in Ls])
  c=f(groups);b=sorted(f({L:[random.choice(groups[L]) for _ in groups[L]] for L in Ls}) for _ in range(n))
  return c,b[int(.025*n)],b[int(.975*n)]
print('runs near end of q=10000 (mx>4900):',[(r['L'],r['B'],r['N'],r['mx']) for r in runs if r['q']==10000 and r['mx']>4900])
expm=lambda v:sum(r['N'] for r in v)/max(1,sum(r['ok'] for r in v))
for B in (1,2,3):
  g=defaultdict(list)
  for r in runs:
    if r['rule']==0 and r['q']==10000 and r['B']==B and (r['ok'] or r['N']>50): g[r['L']].append(r)
  print('LIFE warm B',B,{L:(len(v),round(expm(v),1),'cross %.1f'%(expm(v)*2*math.pi/math.acos((2+math.cos(2*math.pi/L))/3)/L/3**.5)) for L,v in sorted(g.items())},'s=%.2f [%.2f,%.2f]'%boot(g,expm,len))
for n in (2,4,8):
  g=defaultdict(list)
  for r in runs:
    if r['rule']==0 and r['q']==10000 and n in r['d']: g[r['L']].append(r)
  st=lambda v:mean([x*r['B']**2/n for r in v for x in r['d'][n]])
  print('NOISE n=%d'%n,{L:(len(v),round(st(v),5)) for L,v in sorted(g.items())},'-slope as s: %.3f [%.3f,%.3f]'%tuple(-x for x in boot(g,st,len)))
  own={L:round(mean([r['d'][n][0]*r['B']**2/n for r in v])/mean([x*r['B']**2/n for r in v for x in r['d'][n][1:]]),2) for L,v in sorted(g.items())};print('   wave own mode / other five:',own)
  g=defaultdict(list)
  for r in runs:
    if r['rule']==1 and n in r['d']: g[r['L']].append(r)
  print('   link control',{L:round(st(v),5) for L,v in g.items()},'s=%.2f [%.2f,%.2f]'%tuple(-x for x in boot(g,st,len)))
for B in (1,2,3):
 for n in (4,8):
  g=defaultdict(list)
  for r in runs:
    if r['rule']==0 and r['q']==10000 and r['B']==B and n in r['e']: g[r['L']].append(r['e'][n]/n)
  if len(g)<2: continue
  se={L:math.sqrt(sum((x-mean(v))**2 for x in v)/(len(v)-1)/len(v)) for L,v in g.items()}
  P=[(math.log2(L),mean(v),1/se[L]**2) for L,v in g.items()];sl=slope(P);W=sum(p[2] for p in P);xm=sum(p[0]*p[2] for p in P)/W
  print('LONGWAVE E drift/period B',B,'n',n,{L:'%.3f+-%.3f'%(mean(v),se[L]) for L,v in sorted(g.items())},'change per doubling of L %.4f +- %.4f'%(sl,1/math.sqrt(sum(p[2]*(p[0]-xm)**2 for p in P))))
h=defaultdict(list)
for r in runs:
  if r['rule']==0 and r['q']==10000 and 4 in r['h']:h[r['L']].append(r['h'][4])
print('HEAT/tick',{L:'%.5f+-%.5f'%(mean(v),math.sqrt(sum((x-mean(v))**2 for x in v)/(len(v)-1)/len(v))) for L,v in sorted(h.items())},'2/27=%.5f'%(2/27))
for q in (32,64,128,256):
  g=defaultdict(list)
  for r in runs:
    if r['rule']==0 and r['q']==q: g[r['L']].append(r)
  print('Q',q,{L:(len(v),'N %.2f'%mean([r['N'] for r in v]),'ends %.0f'%mean([r['t'] for r in v if r['t']>0])) for L,v in sorted(g.items())},'s=%.2f [%.2f,%.2f]'%boot(g,lambda v:mean([r['N'] for r in v]),len))
C=defaultdict(dict)
for l in open('out1b.txt'):
  m=re.match(r'COLD L(\d+) B(\d+) .*geo=(\S+) se_ln=(\S+).*lower=(\d+)/(\d+)',l)
  if m:C[int(m[2])][int(m[1])]=(float(m[3]),max(.03,float(m[4])),int(m[5]))
for B in sorted(C):
  P=[(math.log(L),math.log(v[0]),1/v[1]**2) for L,v in C[B].items() if L<=128 and v[2]==0]
  if len(P)<3: continue
  s=slope(P);W=sum(p[2] for p in P);xm=sum(p[0]*p[2] for p in P)/W;ym=sum(p[1]*p[2] for p in P)/W
  chi=sum(p[2]*(p[1]-ym-s*(p[0]-xm))**2 for p in P)/(len(P)-2);e=math.sqrt(max(1,chi)/sum(p[2]*(p[0]-xm)**2 for p in P))
  t={1:12.7,2:4.3}[len(P)-2];print('COLD B',B,'s=%.2f'%s,'95%%: [%.2f,%.2f]'%(s-t*e,s+t*e),'points',len(P))
