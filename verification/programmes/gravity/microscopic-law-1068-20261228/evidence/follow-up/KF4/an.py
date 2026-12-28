import numpy as np,sys
from lin import setup
fn,L,T,kap=sys.argv[1],int(sys.argv[2]),float(sys.argv[3]),int(sys.argv[4]);z=4;K=L//4
a=np.fromfile(fn,complex).reshape(-1,2*K+12);n=len(a)-1;eta=a[1:,:2*K]
W=min(1024,n//4);h=np.hanning(W);h/=np.sqrt((h**2).sum());t=np.arange(W);out=[]
for m in range(1,K+1):
    k=2*np.pi*m/L;w,l=setup(z,kap,(np.cos(k)+1)/2);c2=abs(l @ np.array([0,-1/z,1.]))**2
    v=[]
    for s in(1,-1):
        ph=h*np.exp(-1j*s*w*t)
        for i in range(0,n-W+1,W//2): v+=list(abs(ph @ eta[i:i+W,2*m-2:2*m])**2)
    # d|a|^2/dt = c2*S ; <|a|^2>=T/2 ; Gamma=r/T
    out.append((k,c2*np.mean(v)/T,len(v)))
print(fn,"noise method: k, Gamma, Gamma*T/k^4, Gamma/k^2")
for k,g,c in out: 
    if round(k*L/2/np.pi) in(1,2,3,4,6,8,12,16): print("  %.3f %.3e %.4f %.3e"%(k,g,g*T/k**4,g/k**2))
if len(sys.argv)>5:
    for j,m in enumerate((L//16,L//8)):
        k=2*np.pi*m/L;w,l=setup(z,kap,(np.cos(k)+1)/2);st=2*K
        for d in(0,1):
            Y,X,D=(a[:,st+4*q+2*j+d] for q in range(3));A=[abs(l @ np.array([Y,X,D])),abs(l.conj() @ np.array([Y,X,D]))]
            if sys.argv[5]=='c': q=np.exp(-1j*np.arccos((np.cos(k)+1)/2));A=[abs(X-q*Y),abs(X-q.conj()*Y)]
            A=max(A,key=lambda q:q[0]);t=np.arange(n+1);q=np.log(A);c=np.polyfit(t,q,1);B=[np.polyfit(t[i*n//4:(i+1)*n//4],q[i*n//4:(i+1)*n//4],0)[0] for i in range(4)]
            print("  seeded lambda=%d axis %d |a|=%.0f Gamma=%.2e quarters %s"%(16//(j+1),d,A[0],-c[0],np.round(-(np.array(B)-B[0])*1e4,1)))
