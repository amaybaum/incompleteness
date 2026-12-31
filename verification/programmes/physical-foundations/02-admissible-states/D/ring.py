# scalar loop on Z^3 x ring(N), antiperiodic. vac: noise 1/(2w) per mode (record O5, control). th: equipartition T/w^2 (T=1)
import numpy as np
def run(N,n):
    q=(np.arange(n)+.5)*np.pi/n                    # octant midpoint
    f=2-2*np.cos(q); f1=2*np.sin(q); f2=2*np.cos(q)
    x,y,z=np.ix_(range(n),range(n),range(n)); K=f[x]+f[y]+f[z]
    r=dict(vac=[0]*4,th=[0]*4)
    for j in range(N//2):
        p=(2*j+1)*np.pi/N; F=K+2-2*np.cos(p); F4=2*np.sin(p); w=2/n**3
        a=F**-1.5; b=F**-2.5
        def S(u): return w*float(u.sum())
        r['vac']=[u+v for u,v in zip(r['vac'],[S(f1[z]**2*b)/16, S(f2[x]*f2[y]*a)/48, S(F4**2*b)/16, S(f2[x]*F4**2*b)/32])]
        a=F**-2; b=F**-3
        r['th']=[u+v for u,v in zip(r['th'],[S(f1[z]**2*b)/8, S(f2[x]*f2[y]*a)/12, S(F4**2*b)/8, S(f2[x]*F4**2*b)/6])]
    out=[]
    for k in r:
        ZE,ZB,E4,B4=r[k]; out.append((B4-E4)-(ZB-ZE))
    return out
for N,n in ((4,24),(4,48),(8,48),(8,80),(16,96),(16,128)):
    v,t=run(N,n); print(N,n,'vac D*N^2 = %.5f'%(v*N*N),' thermal D/N = %.5f'%(t/N))
