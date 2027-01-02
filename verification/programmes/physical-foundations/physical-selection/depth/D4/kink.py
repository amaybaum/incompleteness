"""Bodies in a medium of two mutually converting waves. c1^2=1, c2^2=.25 (separately), K = conversion.
A pushed and rubbed step ("kink", a turn by 2 pi) reaches v = c/sqrt(1+(4 eta m/(pi F))^2) (known one-field formula).
Which c enters?"""
import numpy as np
def kink(K,eta,which,m=.2,F=.012,dx=.5,dt=.25,L=1600.,T=900.):
    x=np.arange(0,L,dx); s=4*np.arctan(np.exp((x-150)*m/.8)); c=(1.,.25)
    u=[s.copy() if which in (0,2) else 0*s, s.copy() if which in (1,2) else 0*s]; o=[a.copy() for a in u]; tr=[]
    def lap(a):
        r=np.empty_like(a); r[1:-1]=a[2:]-2*a[1:-1]+a[:-2]; r[0]=a[1]-a[0]; r[-1]=a[-2]-a[-1]; return r/dx**2
    ref=u[which%2]
    for n in range(int(T/dt)):
        g=K*np.sin(u[0]-u[1]); new=[]
        for i in (0,1):
            acc=c[i]*lap(u[i])-m*m*np.sin(u[i])+(-g if i==0 else g)+F*(-1)
            new.append(((2*u[i]-(1-eta*dt/2)*o[i])+dt*dt*acc)/(1+eta*dt/2))
        o,u=u,new
        if n*dt>T-150 and n%40==0:
            a=u[0 if which!=1 else 1]; j=np.argmax(a>a[0]+np.pi); tr.append((n*dt,x[j]-dx*(a[j]-a[0]-np.pi)/(a[j]-a[j-1])))
    t=np.array(tr); return float(np.polyfit(t[:,0],t[:,1],1)[0])
if __name__=='__main__':
    for r in (1.,1/3,1/8):
        eta=r*np.pi*.012/.8; f=1/(1+r*r)**.5
        print('r',round(r,3),'locked',round(kink(3.,eta,2)/f,4),'separate 1',round(kink(0.,eta,0)/f,4),'separate 2',round(kink(0.,eta,1)/f,4),' (speed / one-field factor; c-bar =',round(.625**.5,4),')')
