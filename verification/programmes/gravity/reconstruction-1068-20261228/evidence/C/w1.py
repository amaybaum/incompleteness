import numpy as np
def run(kind,mu,v,h):   # c=1,m=mu,a=1 ; unknown f on grid step h=1/p
    p=round(1/h); Lx=22/mu; n=int(Lx/h); x=(np.arange(-n,n+1)+0.0)*h
    if kind=='sg':
        U=lambda f:mu**2*(1-np.cos(f));dU=lambda f:mu**2*np.sin(f);d2=lambda f:mu**2*np.cos(f)
        f=4*np.arctan(np.exp(mu*x)); lo,hi=0,2*np.pi
    else:
        U=lambda f:mu**2/8*(f**2-1)**2;dU=lambda f:mu**2/2*f*(f*f-1);d2=lambda f:mu**2/2*(3*f*f-1)
        f=np.tanh(mu*x/2); lo,hi=-1,1
    N=len(x)
    # 8th order second derivative is only multiplied by v^2; odd symmetry pins the centre
    w=np.array([-1/560,8/315,-1/5,8/5,-205/72,8/5,-1/5,8/315,-1/560])/h**2
    w1=np.array([1/280,-4/105,1/5,-4/5,0,4/5,-1/5,4/105,-1/280])/h
    pad=max(p,4)
    def ext(f): return np.concatenate([np.full(pad,lo),f,np.full(pad,hi)])
    A=np.zeros((N,N)); i=np.arange(N)
    for s,c in [(p,1.),(-p,1.),(0,-2.)]:
        k=(i+s>=0)&(i+s<N); A[i[k],i[k]+s]+=c
    for j,c in enumerate(w):
        s=j-4;k=(i+s>=0)&(i+s<N);A[i[k],i[k]+s]-=v*v*c
    for it in range(12):
        F=ext(f);k=pad+i
        R=F[k+p]+F[k-p]-2*F[k]-v*v*sum(c*F[k+j-4] for j,c in enumerate(w))-dU(f)
        J=A-np.diag(d2(f)); 
        g=1e-9
        d=np.linalg.solve(J-0*g,-R); d=(d-d[::-1])/2; f=f+d
        if abs(d).max()<1e-12:break
    F=ext(f);k=pad+i
    f1=sum(c*F[k+j-4] for j,c in enumerate(w1)); I=h*np.sum(f1**2)
    D=np.concatenate([F[k+p]-F[k]]); D=np.append(D,0)
    Mr=h*(np.sum(D**2)/2+np.sum(U(f)))
    E=Mr+v*v*I/2; P=v*I
    return Mr,I,E,P,abs(R).max(),it
for kind,kap in (('sg',1/18),('q',1/30)):
    for mu,p in ((.6,8),(.4,6),(.3,4)):
        v=.25;E1=run(kind,mu,v,1/p); E2=run(kind,mu,v*1.4,1/p)
        # E^2 = A + B P^2 + C P^4 ; use two speeds plus L=vP-E relation: M* from P/v extrapolated, M from E-..
        s1,s2=v*v,(1.4*v)**2
        Ms=(E1[1]*s2-E2[1]*s1)/(s2-s1)            # P/v -> v^2=0
        M0=[(e[2]-1.0*0) for e in (E1,E2)]
        # E = M+ M* v^2/2 + b v^4, solve
        y1=E1[2]-Ms*s1/2; y2=E2[2]-Ms*s2/2
        # remove known relativistic v^4 term 3/8 M* first, then extrapolate remainder
        y1-=3/8*Ms*s1**2+5/16*Ms*s1**3; y2-=3/8*Ms*s2**2+5/16*Ms*s2**3
        r=lambda e,s:e[1]/ (1+ s/2+3/8*s*s)/1.0
        q1=E1[1]*np.sqrt(1-s1);q2=E2[1]*np.sqrt(1-s2); Ms=(q1*s2-q2*s1)/(s2-s1)
        y1=E1[2]-Ms*(1/np.sqrt(1-s1)-1); y2=E2[2]-Ms*(1/np.sqrt(1-s2)-1)
        M=(y1*s2**2-y2*s1**2)/(s2**2-s1**2)
        print(kind,mu,'M',M,'M*',Ms,'(1-ck^2)/mu^2=%.5f'%((1-M/Ms)/mu**2),'pred %.5f'%kap,'res',E1[4],E2[4])
