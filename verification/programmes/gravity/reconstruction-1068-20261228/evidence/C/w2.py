import numpy as np
c=1.
def S(K,mu,M,h2,case,N=20000):
    q=(np.arange(N)+.5)/N*2*np.pi-np.pi
    E2=lambda k,m:m*m+4*np.sin(k/2)**2
    w=np.sqrt(E2(q,mu)); n=np.ones(N) if case=='B' else mu/w   # T=mu so n(0)=1
    Om=np.sqrt(E2(K,M)); s=0
    for e in (1,-1): s=s+1/(E2(K+e*q,M)-(Om+e*w)**2)
    return h2*np.mean(n/(2*w)*s)
def cont(mu,M,h2,case,eta):
    t=np.linspace(-30,30,60001); n=np.ones_like(t) if case=='B' else 1/np.cosh(t)
    return h2*mu**2/(2*np.pi)*np.sum(n/(4*mu*mu*M*M*np.cosh(t-eta)**2-mu**4))*(t[1]-t[0])
if __name__=='__main__':
    print("-dS/dK^2 = change of c^2; h2 n(0)=mu^4")
    for r in (.8,1,2):
        for case in 'BT':
            out=[]
            for mu in (.4,.2,.1,.05):
                M=r*mu;k=.02*mu;out.append(-(S(k,mu,M,mu**4,case)-S(0,mu,M,mu**4,case))/(2-2*np.cos(k)))
            mu=1.;M=r;e=.01;ct=-(cont(mu,M,1,case,e)-cont(mu,M,1,case,0))/(M*np.sinh(e))**2
            print('M/m',r,case,['%.6f'%z for z in out],'continuum %.6f'%ct)
