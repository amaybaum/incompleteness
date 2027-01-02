import sys,json
src=open('CRIT/more2.py').read().split("lu=lm=0")[0]
sys.argv=['x','out/long_V3x2o0_p4e2_c16D4n_col10_1_m3.json','120']; exec(src.replace('T=52','T=120'))
sys.path.insert(0,'MAIN'); from tfollow import *
Tb=Tube(J); mid=st; N=120
from collections import Counter
C=Counter(); ex=[]
for x in range(3):
  for y in range(2):
    for z in range(10,14):
      for c in(0,1):
        for t0 in range(4):
          a=A[c][t0].copy(); a[x+1,y+1,z-Z0]^=1
          tr=run(a,t0,N-t0); w=[];we=[]
          D=Tb.H[c][t0]^{(x,y,z)}; v=[]
          for t in range(t0,N):
            D=Tb.step(D,t)
            if (t+1)%4==0:
              e=tr[t+1-t0]!=A[c][t+1]
              w.append(int((e&mm).sum())); we.append(int((e&mask).sum())); v.append(len((D^Tb.H[c][0])&mid))
          k='value' if (x,y,z) in st else 'same' if (x,y)==(1,0) else 'side'
          C[k,'agree' if w==v else 'DIFFER','mid ok' if not any(w[-10:]) else 'mid wrong','allvalue ok' if not any(we[-10:]) else 'value wrong', 'theirs ok' if not any(v[-10:]) else 'theirs wrong']+=1
          if w!=v and len(ex)<2: ex.append(((x,y,z),c,t0,w[:12],v[:12]))
for k,n in C.items(): print(k,n)
print(ex)
