import numpy as np
src=open('res.py').read().split('rel=lambda')[0]; exec(src)
for d in (2,3):
  for sc in (.4,.2,.1,.05,.025):
    r=np.random.default_rng(5); a=[]
    for q,w in quart(d,60,sc):
        L=(q*V(q)[:,None]).sum(0); o=w*np.sqrt(d); X=0; pr=1
        for i,j in [(0,1),(0,2),(1,2)]:
            Q=q[i]+q[j]; Om=o[i]+o[j]; pr*=Om; X=X+(Q @ Q-Om**2)*Q/Om
        a.append(np.linalg.norm(L-X*pr/(2*d*d))/np.linalg.norm(X*pr/(2*d*d)))
    print('d',d,'scale',sc,'relative error median %.1e, 90%% %.1e'%tuple(np.quantile(a,(.5,.9))))
