import sys,re,numpy as np
from collections import defaultdict
g=defaultdict(list)
for f in sys.argv[1:]:
  for l in open(f):
    p=l.split()
    if not p: continue
    if p[0]=='H': 
      k=(int(p[2]),float(p[10]),int(p[12]),int(p[4]),int(p[5])); d=dict(a0=float(p[18]),EL=float(p[22]),E1=float(p[24]),P=[],T=float(p[16]))
    elif p[0]=='P': d['P'].append([float(p[i]) for i in (1,3,5,7,9,11,13,15)])
    elif p[0]=='F':
      d['N']=float(p[4]); d['heat']=float(p[12]); d['max']=float(p[16]); d['ret']=int(p[-1]); d['tend']=int(p[8]); g[k].append(d)
print('rule B w L Ly | n  cross  N_median  geomean  se(log) minN maxN a0 | heat | ret_ok maxu | n~8: rms d, <re>+-se, rms d_oth(per a0) | EL drift/period (to 8), without the wave mode')
for k in sorted(g):
  D=g[k]; N=np.array([d['N'] for d in D]); c=N[N>0]
  s=f"{k[0]} {k[1]:g} {k[2]} {k[3]:4d} {k[4]:3d} | {len(D):2d} {len(c):2d} "
  s+= f"{np.median(np.where(N>0,N,1e9)):8.4g} {np.exp(np.log(c).mean()):8.4g} {np.log(c).std(ddof=1)/len(c)**.5 if len(c)>1 else 0:.2f} {c.min():.3g} {c.max():.3g}" if len(c) else s*0+"  no crossing, nper>=%.0f"%min(d['P'][-1][0] for d in D)
  P=[min(d['P'],key=lambda x:abs(x[0]-8)) for d in D]; a0=np.array([d['a0'] for d in D])
  de=np.array([p[1] for p in P]);re_=np.array([p[2] for p in P]);n=np.array([p[0] for p in P])
  dr=np.array([(p[5]-d['EL'])/d['E1']/p[0] for p,d in zip(P,D)]); dr2=np.array([((p[5]-p[6])-(d['EL']-d['E1']))/d['E1']/p[0] for p,d in zip(P,D)])
  m=len(D)**.5
  s+=f" a0 {a0.mean():.3f} | {np.mean([d['heat'] for d in D]):.5f} | {sum(d['ret']==1 for d in D)} {max(d['max'] for d in D):.0f} | n={n.mean():.1f} {np.sqrt((de**2).mean()):.4g} {re_.mean():.3f}+-{re_.std()/m:.3f} {np.sqrt(np.mean([p[4] for p in P]))/a0.mean():.4f} | {dr.mean():.4f}+-{dr.std()/m:.4f} {dr2.mean():.4f}+-{dr2.std()/m:.4f}"
  print(s if len(c) else f"{k[0]} {k[1]:g} {k[2]} {k[3]:4d} {k[4]:3d} | {len(D):2d}  0 "+s)
