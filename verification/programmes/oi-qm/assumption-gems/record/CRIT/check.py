# follow the found worlds literally: hidden cause, A's answer, digits x,p, notes. No reuse of the search code.
import numpy as np,sys
from itertools import product
o=list(product((1,-1),repeat=3)); W=np.load(sys.argv[1]); d={1:0,-1:1}
W[:,0]/=W[:,0].sum(); W=np.vstack([W,np.hstack([W[:,:1],W[:,1:9][:,::-1],W[:,9:17][:,::-1],W[:,17:][:,::-1]])]); W[:,0]/=2; S=0; res={}; single={}   # every cause also with all signs turned
for r in W:
    w=r[0]; Q=(r[1:9]/r[1:9].sum(),r[9:17]/r[9:17].sum()); g=r[17:33]
    S+=w*sum(Q[0][i]*(a*x+a*p)+Q[1][i]*(a*x-a*p) for i,(a,x,p) in enumerate(o))
    for s in (0,1):
        for i,(a,x,p) in enumerate(o): single[s]=single.get(s,np.zeros(3))+w*Q[s][i]*np.array([a,x,p])
    for s,t in product((0,1),repeat=2):
        v=res.setdefault((s,t),dict(tab=np.zeros((2,2)),far=0,true=0,farx=0,truex=0))
        for (i,(a,x,p)),(j,(b,y,q)) in product(enumerate(o),repeat=2):
            c=w*Q[s][i]*Q[t][j]; k=g[8*d[x]+4*d[p]+2*d[y]+d[q]]; n1=x*y
            for ch in (1,-1):
                n2=p*q*ch; cc=c*(1+ch*k)/2; v['tab'][d[n1],d[n2]]+=cc; v['far']+=cc*n2*a*b; v['true']+=cc*p*q*a*b
print("S",S,"single means a,x,p per question",single)
for k,v in res.items(): print(k,"table n1,n2",v['tab'].ravel().round(9),"n2*a*b",round(v['far'],9),"separate",round(v['true'],9))
