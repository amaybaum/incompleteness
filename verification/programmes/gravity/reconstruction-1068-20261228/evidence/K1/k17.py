# order g^2 series, own evaluation: U^t by Chebyshev, fft per entry; same and opposite handed noise
import numpy as np
fft=np.fft
def run(L,ts):
    k=(2*np.pi*np.fft.fftfreq(L));c,s=np.cos(k),np.sin(k)
    cx,cy,cz=c[:,None,None],c[None,:,None],c[None,None,:];sx,sy,sz=s[:,None,None],s[None,:,None],s[None,None,:]
    # A=(cx-i sx X)(cy-i sy Y)(cz-i sz Z)= n0 - i(n1 X+n2 Y+n3 Z), XY=iZ
    n0=cx*cy*cz-sx*sy*sz;n1=sx*cy*cz+cx*sy*sz;n2=cx*sy*cz-sx*cy*sz;n3=cx*cy*sz+sx*sy*cz
    w=np.arccos(np.clip(n0,-1,1));sw=np.sqrt(np.clip(1-n0*n0,1e-14,None));x=np.fft.fftfreq(L,1/L);out={}
    for t in ts:
        r=np.where(sw>1e-5,np.sin(t*w)/sw,t*np.where(n0>0,1,(-1.)**(t-1)))
        g=[fft.fftn(q.astype(np.complex64)).astype(np.complex64)/L**3 for q in(np.cos(t*w),r*n1,r*n2,r*n3)] # sign: U=g0-i g.s
        # position kernel with e^{+ikx}: fftn gives e^{-ikx}; so index -> -x
        P=2*sum(abs(q)**2 for q in g) # sum over 4 entries |G|^2 = 2 sum|g|^2 only if cross terms cancel; add them
        a0=g[0];v=[-1j*q for q in g[1:]]
        ent=(a0+v[2],v[0]-1j*v[1],v[0]+1j*v[1],a0-v[2]);P=sum(abs(q)**2 for q in ent);R=np.roll(np.flip(P),1,(0,1,2));d=[]
        for f in(P,R):
            for a in range(3):
                pr=((a0+v[a])*f).sum(tuple(i for i in range(3) if i!=a));d.append(((t+x)*pr).sum().real) # x -> -x
        out[t]=np.round(d,5);print(L,t,out[t],"norm",round(float(P.sum())/2,5),flush=True)
run(130,(56,63,64));run(180,(80,89))
