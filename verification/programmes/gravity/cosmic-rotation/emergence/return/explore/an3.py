import numpy as np,sys
def load(q):
    r=[np.array([float(x) for x in l.split()]).reshape(q,q) for l in open(f'e{q}')]
    J=np.zeros((q,q,q))
    for a,m in enumerate(r):
        J[a]=m; J[q-1-a]=m[::-1,::-1]
    return J
def info(J):
    q=len(J); P1=J.sum(1); P2=J.sum(0); mx=0;avg=0;cmi=0
    for a in range(q):
        py=J[a].sum(0); pc=J[a].sum(1); C=J[a]/pc[:,None]
        mx=max(mx,max(.5*abs(C[i]-C[j]).sum() for i in range(q) for j in range(q)))
        avg+=(pc*.5*abs(C-py).sum(1)).sum()/q; cmi+=(J[a]*np.log2(C/py)).sum()/q
    u,s,vt=np.linalg.svd(P1)
    return mx,avg,cmi,s,P1,P2,u
if __name__=="__main__":
  for q in map(int,sys.argv[1:]):
    J=load(q); mx,avg,cmi,s,P1,P2,u=info(J)
    print('q',q,'maxTV %.6f mean %.6f CMI %.6f'%(mx,avg,cmi),'sing P1',np.round(s,6))
    for i in range(q):
        if s[i]<1e-9:
            v=u[:,i]; print('  erased mode',np.round(v/abs(v).max(),4),' returns 1-norm fraction %.3e'%(abs(v@P2).sum()/abs(v).sum()), np.round(v@P2,8))
    if s[-1]>1e-9: L=np.linalg.solve(P1,P2); print('  divisor min',L.min())
