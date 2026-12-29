import numpy as np
src=open('res.py').read().split('rel=lambda')[0]; exec(src)
P=[(0,1),(0,2),(1,2)]
for d in (2,3):
    a=[];b=[]
    for q,w in quart(d,40,.05):
        L=(q*V(q)[:,None]).sum(0); o=w*np.sqrt(d); X=0; Y=0; pr=1
        for i,j in P:
            Q=q[i]+q[j]; Om=o[i]+o[j]; pr*=Om; X=X+(Q @ Q-Om**2)*Q/Om; Y=Y+Q @ Q*Q/Om
        a.append((L @ X)/(X @ X)/pr); a.append(np.linalg.norm(L)/np.linalg.norm(X*pr)); b.append((L @ Y)/(Y @ Y)/pr)
    a=np.array(a); print('d',d,'constant',np.median(a[::2]),'max dev',abs(abs(a[::2])/np.median(abs(a[::2]))-1).max(),'length/projection dev',abs(a[1::2]/abs(a[::2])-1).max(),'control spread',np.std(b)/abs(np.mean(b)))
