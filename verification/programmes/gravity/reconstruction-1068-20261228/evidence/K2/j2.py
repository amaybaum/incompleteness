import numpy as np,sys
def fit(r,K,c0,t0=6):
    y=np.stack([(r[t0:,0]+1j*r[t0:,1])/6.,(r[t0:,2]+1j*r[t0:,3])/2.65],1);t=np.arange(t0,len(r));n=int(min(len(t),2.5/(.19*K*K)));y=y[:n];t=t[:n]
    def cost(W,G):
        A=np.stack([np.exp((-1j*W-G)*t),np.exp((1j*W-G)*t)],1);q=np.linalg.qr(A)[0];return (abs(y-q@(q.conj().T@y))**2).sum()
    W,G=c0*K,.19*K*K;dw,dg=.12*W,.6*G
    for _ in range(9):
        g=[(cost(W+i*dw/3,G+j*dg/3),W+i*dw/3,G+j*dg/3) for i in range(-3,4) for j in range(-3,4)];_,W,G=min(g);dw*=.55;dg*=.55
    return np.hypot(W,G)/K,G/K/K
def load(f,LX,LY):
    r=np.fromfile(f).reshape(-1,4,4);return [fit(r[:,j],2*np.pi*m/L,.7559) for j,(m,L) in enumerate(((1,LX),(2,LX),(1,LY),(2,LY))) if j<2 or LX==LY]
LX,LY=int(sys.argv[1]),int(sys.argv[2])
R=np.array([load(f,LX,LY) for f in sys.argv[3:]]);m,e=R.mean(0),R.std(0,ddof=1)/np.sqrt(len(R)) if len(R)>1 else 0*R[0]
for j,l in enumerate(['x m=1','x m=2','y m=1','y m=2'][:R.shape[1]]):print(l,'c/0.7559 = %.4f +- %.4f   fade/k^2 %.3f'%(m[j,0]/.7559,e[j,0]/.7559,m[j,1]),R[:,j,0].round(4))
