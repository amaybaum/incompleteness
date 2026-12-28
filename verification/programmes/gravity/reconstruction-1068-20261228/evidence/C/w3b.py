import numpy as np
# exact continuum curve v(P) for L=f_t^2/2-Y f_x^2/2-U, units mu=1
ph=(np.arange(2000000)+.5)/2000000*2*np.pi;s2=np.sin(ph/2)**2;d=ph[1]-ph[0]
def P(v,e): return v*np.sum(2*np.sqrt(s2)/np.sqrt(1+2*e*s2-v*v))*d
for e,vs,Ps in ((0,1-1e-9,(1.571,4.084,9.111,18)),(1.,1-1e-12,(1.571,2.827,4.084,5.341,6.597,7.854)),(-.4,np.sqrt(.2)-1e-9,(1.571,2.827,4.084,5.341,6.597,9.11,18))):
    o=[]
    for p in Ps:
        a,b=0,vs
        for _ in range(34):
            m=(a+b)/2
            if P(m,e)<p:a=m
            else:b=m
        o.append((p,round(a,4)))
    print('e',e,'P at top',P(vs,e),o)
