import numpy as np
mu=.025;N=4600;dt=.2
def Y(z,e):return 1+e*(1-np.cos(z))
def force(f,e,F):
    d=np.diff(f);m=(f[1:]+f[:-1])/2
    fl=Y(m,e)*d; g=.25*e*np.sin(m)*d*d
    a=np.zeros_like(f);a[:-1]+=fl-g;a[1:]+=-fl-g
    return a-mu*mu*np.sin(f)+F
def pos(f):
    i=np.argmax(f<np.pi) ; return i-1+(f[i-1]-np.pi)/(f[i-1]-f[i])
ph=np.linspace(0,2*np.pi,200001)[1:-1];dp=ph[1]-ph[0]
for e in (-.4,):
    U=mu*mu*(1-np.cos(ph));M=np.sum(np.sqrt(2*U*Y(ph,e)))*dp;Ms=np.sum(np.sqrt(2*U/Y(ph,e)))*dp
    # static profile by integrating dx=dphi sqrt(Y/2U)
    xx=np.cumsum(np.sqrt(Y(ph,e)/2/U))*dp;xx-=xx[len(xx)//2]
    n=np.arange(N);x0=900.;f=np.interp(-(n-x0),xx,ph,left=0,right=2*np.pi)
    F=.02*mu*mu; off=np.arcsin(F/mu**2); f=f+off; p=np.zeros(N)
    Pend=18*mu; Ton=Pend/(2*np.pi*F);Tfree=600.
    log=[];a=force(f,e,F);t=0.;S=int((Ton+Tfree)/dt);x_prev=pos(f-off)
    for s in range(S):
        Fon=F if t<Ton else 0.
        p+=dt/2*a;f=f+dt*p;t+=dt;a=force(f,e,Fon);p+=dt/2*a
        if (s+1)%1250==0:
            xk=pos(f);log.append((t,2*np.pi*F*min(t,Ton)/mu,(xk-x_prev)/250));x_prev=xk
    print('e',e,'M/mu %.4f M*/mu %.4f c_in^2 %.4f'%(M/mu,Ms/mu,M/Ms),'x end %.0f'%xk)
    print('  P/mu(mid),v:',[(round(l[1]-2*np.pi*F/mu*125*(l[0]<Ton),2),round(l[2],4)) for l in log][::2],flush=True)
