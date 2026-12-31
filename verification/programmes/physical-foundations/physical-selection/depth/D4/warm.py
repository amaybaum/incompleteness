"""Self-free nearest-neighbour law with a nonlinear part, in warm surroundings:
new = (sum of six)/3 + g*sum_e sin(x_e - mean of the six) - past.  Uniform shifts are a symmetry. Speed of the mean wave?"""
import numpy as np
def nbs(x): return [np.roll(x,s,a) for a in range(3) for s in (1,-1)]
def speed(g,noise,L=32,T=70,reps=6,amp=.3,seed=0):
    r=np.random.default_rng(seed); k=2*np.pi/L; c=np.cos(k*np.arange(L))[:,None,None]; w0=np.arccos((2+np.cos(k))/3); acc=0
    for _ in range(reps):
        n0,n1=r.normal(0,noise,(2,L,L,L)) if noise else np.zeros((2,L,L,L)); s=[]
        for sg in (1,-1):
            o=n0+sg*amp*c; u=n1+sg*amp*np.cos(w0)*c; y=[]
            for t in range(T):
                y.append((o*c).mean()*2); e=nbs(u); m=sum(e)/6
                o,u=u,2*m+(g*sum(np.sin(a-m) for a in e) if g else 0)-o
            s.append(y)
        acc=acc+(np.array(s[0])-s[1])/2
    y=acc/reps/amp; m=6; a,b,d=y[2*m:],y[m:-m],y[:-2*m]
    C,B=np.linalg.lstsq(np.stack([b,-d],1),a,rcond=None)[0]; r_=B**.5
    return np.arccos(C/2/r_)/m/k,-np.log(r_)/m,u.var()
if __name__=='__main__':
    for noise in (0,.5,1.):
        for g in (0,.1,.3): v,d,h=speed(g,noise); print('noise',noise,'g',g,'speed*sqrt3',round(v*3**.5,4),'damping',round(d,4),'variance at end',round(h,2),flush=True)
