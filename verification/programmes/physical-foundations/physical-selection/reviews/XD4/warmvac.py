"""Classical laws only. zero(): a real wave field on a cubic net, energy sum p^2/2 + (df)^2/2 + lam f^4/4, started at random
with a chosen action per mode; action per mode s_k = sqrt(<|p_k|^2><|f_k|^2>). stiff(): two kinds of warm rotors, own labels,
coupled through cos*cos; squared speeds = stiffness matrix (inertia is exactly 1), by box size."""
import numpy as np
def zero(lam,start,L=16,dt=.1,times=(0,20,80,240),seed=2,mean=5.):
    r=np.random.default_rng(seed); q=2*np.pi*np.fft.fftfreq(L); K=np.meshgrid(q,q,q,indexing='ij'); w=np.sqrt(sum(2-2*np.cos(k) for k in K)); w[0,0,0]=1
    s=np.full(w.shape,.5) if start=='flat' else .5*w.mean()/w
    n=lambda:np.fft.fftn(r.normal(size=w.shape))
    a,b=n()*np.sqrt(s/w),n()*np.sqrt(s*w); a[0,0,0]=b[0,0,0]=0; f,p=np.fft.ifftn(a).real,np.fft.ifftn(b).real
    F=lambda f:sum(np.roll(f,1,x)+np.roll(f,-1,x) for x in range(3))-6*f-lam*f**3
    bins=[(w>0)&(w<.6),(w>1.5)&(w<2),(w>3)]; bins[0][0,0,0]=False; out=[]; t=0; g=F(f)
    for T in times:
        A=B=0; m=0
        while t<T+mean:
            p+=dt/2*g; f+=dt*p; g=F(f); p+=dt/2*g; t+=dt
            if t>T and int(round(t/dt))%5==0: A=A+abs(np.fft.fftn(p))**2; B=B+abs(np.fft.fftn(f))**2; m+=1
        out.append([float(np.sqrt(A[z].mean()*B[z].mean())/m/L**3) for z in bins])
    return np.array(out)
def stiff(L,J=(1.5,.4),G=.5,D=.3,T=.3,sweeps=1500,dt=.15,inner=8,seed=3):
    """energy also has -D sin*sin (drag between the kinds); momenta redrawn from heat; stiffness matrix by the exact response formula"""
    r=np.random.default_rng(seed); a=np.zeros((2,)+(L,)*3); M=np.zeros((2,2)); C=np.zeros((2,2)); V=L**3; n=0
    def cur(a):
        out=[]
        for x in range(3):
            d=np.roll(a,-1,x+1)-a; out.append((np.sin(d),np.cos(d)))
        return out
    def force(a):
        f=np.zeros_like(a)
        for x,(s,c) in enumerate(cur(a)):
            j=np.stack([s[0]*(J[0]+G*c[1])-D*c[0]*s[1],s[1]*(J[1]+G*c[0])-D*c[1]*s[0]]); f+=j-np.roll(j,1,x+1)
        return f
    for k in range(sweeps):
        p=r.normal(0,T**.5,a.shape); g=force(a)
        for _ in range(inner): p+=dt/2*g; a+=dt*p; g=force(a); p+=dt/2*g
        if k>=sweeps//5:
            n+=1
            for s,c in cur(a):
                j=np.array([(s[0]*(J[0]+G*c[1])-D*c[0]*s[1]).sum(),(s[1]*(J[1]+G*c[0])-D*c[1]*s[0]).sum()]); C+=np.outer(j,j)/3
                od=(-G*s[0]*s[1]-D*c[0]*c[1]).sum(); M+=np.array([[(c[0]*(J[0]+G*c[1])+D*s[0]*s[1]).sum(),od],[od,(c[1]*(J[1]+G*c[0])+D*s[0]*s[1]).sum()]])/3
    Y=(M-C/T)/n/V; return Y,np.sqrt(np.linalg.eigvalsh(Y))
if __name__=='__main__':
    import time; t=time.time()
    for lam,st in ((0,'flat'),(3.,'flat'),(3.,'heat')): print(lam,st,'\n',zero(lam,st).round(3),round(time.time()-t,1),flush=True)
    for L in (4,6,8,12): Y,c=stiff(L,sweeps=700 if L>8 else 1500); print(L,Y.round(3).tolist(),c.round(4),round(time.time()-t,1),flush=True)
