import numpy as np
def pair(m,chi,K,Rm):
    n=2*Rm+1;s=[1,-1];c,t=np.cos(m),-1j*np.sin(m);C=np.array([[c,t],[t,c]]);C2=np.kron(C,C)
    U=np.zeros((4*n,4*n),complex)
    for j in range(n):
        ph=np.exp(-1j*chi) if j==Rm else 1
        for a in range(4):
            d=np.where(np.array([1,0,0,1]),1,ph)
            s1,s2=s[a//2],s[a%2];jj=(j+(s1-s2)//2)%n
            U[4*jj+a,4*j:4*j+4]+=np.exp(-1j*K*(s1+s2)/2)*C2[a]*d
    w,v=np.linalg.eig(U);e=-np.angle(w)
    p=(abs(v)**2).reshape(n,4,-1).sum(1);W=p[abs(np.arange(n)-Rm)<=Rm//4].sum(0)
    return e,W
for chi in(1.,):
  for m in(.4,.2,.1):
    Rm=int(14/m); out=[]
    for K in(0,.3*m,.6*m):
        e,W=pair(m,chi,K,Rm);top=2*np.arccos(np.cos(m)*np.cos(K/2));k=np.where((W>.9)&(abs(e)<top))[0];k=k[np.argsort(-W[k])]
        out.append([round(float(x),6) for x in e[k][:4]])
    print(chi,m,'2m',2*m,out)
    try:
        E=[o[0] for o in out];q=[(0.3*m)**2,(.6*m)**2];y=[(E[i+1]**2-E[0]**2)/q[i] for i in(0,1)]
        print('   M/2m %.4f  c_in^2 %.5f'%(E[0]/2/m,(4*y[0]-y[1])/3),' single m cot m %.5f'%(m/np.tan(m)),flush=True)
    except Exception as x:print(x)
