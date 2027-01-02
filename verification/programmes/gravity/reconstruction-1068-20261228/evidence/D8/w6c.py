import numpy as np
def U(m,chi,K,Rm):
    n=2*Rm+1;s=[1,-1];c,t=np.cos(m),-1j*np.sin(m);C=np.array([[c,t],[t,c]]);C2=np.kron(C,C)
    U=np.zeros((4*n,4*n),complex)
    for j in range(n):
        ph=np.exp(-1j*chi) if j==Rm else 1
        for a in range(4):
            s1,s2=s[a//2],s[a%2];jj=(j+(s1-s2)//2)%n
            U[4*jj+a,4*j:4*j+4]+=np.exp(-1j*K*(s1+s2)/2)*C2[a]*np.where(np.array([1,0,0,1]),1,ph)
    return U
def it(m,K,Rm,E,sgn):
    A=U(m,1.,K,Rm);n=2*Rm+1;I=np.eye(4*n)
    inv=np.linalg.inv(A-np.exp(-1j*E)*1.0000001*I)
    # exchange symmetry sector sgn: r->-r, swap components
    rng=np.random.default_rng(0);r=np.arange(n)-Rm;v=np.exp(-m*abs(r))[:,None]*(1+.3*rng.normal(size=(1,4)));P=[0,2,1,3]
    v=(v+sgn*v[::-1][:,P]).ravel().astype(complex)
    for _ in range(60):
        v=inv @ v;v/=np.linalg.norm(v)
    e=-np.angle(np.vdot(v,A @ v));w=(abs(v)**2).reshape(n,4).sum(1)
    return e,w[abs(r)<=Rm//4].sum(),np.linalg.norm(A @ v-np.vdot(v,A @ v)*v)
for m,Rm,g in((.1,120,(.0096,.088)),(.05,200,(.0026,.0458)),(.025,300,(.0007,.0234))):
    for sgn,E in((1,g[0]),(-1,g[1])):
        try:
            M,w,res=it(m,0,Rm,E,sgn);o=[]
            for f in(.3,.6):
                K=f*M;e,w2,r2=it(m,K,Rm,np.sqrt(M*M+K*K),sgn);o.append((e*e-M*M)/K**2)
            print(m,'sector',sgn,'M/m %.5f'%(M/m),'loc %.3f res %.0e'%(w,res),'c_in^2 %.4f'%((4*o[0]-o[1])/3),'loc %.3f res %.0e'%(w2,r2),flush=True)
        except Exception as x:print(m,sgn,x)
