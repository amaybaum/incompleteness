# (a) K1's difference world, MASSIVE, own linear part (unitary symbol, finite reach): loss after T ticks in unit noise. (b) n=1 homogeneous coupling: force on time l^2, no noise.
import numpy as np
rng=np.random.default_rng(3)
def lin(p,m):   # u right, v left half-steps with rotation m : p[...,2,L]
    c,s=np.cos(m),np.sin(m);u,v=p[...,0,:],p[...,1,:]
    u,v=np.roll(u,1,-1),np.roll(v,-1,-1);return np.stack([c*u-1j*s*v,-1j*s*u+c*v],-2)
def nl(p,kind,g):
    if kind=='site': return p*np.exp(-1j*g*(abs(p)**2).sum(-2,keepdims=True))
    for o in(0,1):
        q=np.roll(p,-o,-1);a,b=q[...,0::2],q[...,1::2];d=(a-b)/2**.5;s=(a+b)/2**.5
        d=d*np.exp(-1j*g*(abs(d)**2).sum(-2,keepdims=True));q=np.empty_like(p);q[...,0::2]=(s+d)/2**.5;q[...,1::2]=(s-d)/2**.5;p=np.roll(q,o,-1)
    return p
L=256;B=300;m=.2
def symb(k):
    c,s=np.cos(m),np.sin(m);return np.array([[c*np.exp(-1j*k),-1j*s*np.exp(1j*k)],[-1j*s*np.exp(-1j*k),c*np.exp(1j*k)]])
for kind,g in(('diff',.5),('diff',1.5),('site',.3)):
    p0=(rng.normal(size=(B,2,L))+1j*rng.normal(size=(B,2,L)))/2**.5;p=p0.copy();T=30
    for t in range(T): p=lin(nl(p,kind,g),m)
    f0,f=[np.fft.fft(x,axis=-1)/L**.5 for x in(p0,p)];out=[]
    for j in(0,2,4,8):
        l=0
        for jj in {j,-j%L}:
            U=np.linalg.matrix_power(symb(2*np.pi*(jj if jj<L/2 else jj-L)/L),T);l+=(abs(f[...,jj]-f0[...,jj]@U.T)**2).sum(1).mean()/4/len({j,-j%L})
        out.append(l)
    print("noise",kind,"g",g,"loss k=0, .049,.098,.196:",["%.2e"%x for x in out])
# (b) two kinds, d1,d2 = neighbour differences; generator a|d1|^2|d2|^2/(|d1|^2+|d2|^2): keeps norms, volume, sums, phase symmetry
def nlh(P,a):
    for o in(0,1):
        q=np.roll(P,-o,-1);x,y=q[...,0::2],q[...,1::2];d=(x-y)/2**.5;s=(x+y)/2**.5
        n=(abs(d)**2).sum(1,keepdims=True);r=n.sum(0,keepdims=True)+1e-300;w=n[::-1]/r
        d=d*np.exp(-1j*a*w*w);q=np.empty_like(P);q[...,0::2]=(s+d)/2**.5;q[...,1::2]=(s-d)/2**.5;P=np.roll(q,o,-1)
    return P
def pack(ell,L,x0):
    # positive band at k=0 for m: eigenvector (1,1)/sqrt2 of rotation
    x=np.arange(L);f=np.exp(-(x-x0)**2/(4*ell**2));f/=np.sqrt((f**2).sum());return np.stack([f,f])/2**.5+0j
for amp in(1.,30.):
  for ell in(8,16,32):
    L=20*ell;T=int(1.0*ell**2);P0=amp*np.stack([pack(ell,L,L/2-ell/2),pack(ell,L,L/2+ell/2)]);r=[]
    for both,a in((1,1.5),(1,0.),(0,1.5)):
        P=P0.copy();P[1]*=both
        for t in range(T): P=lin(nlh(P,a),m)
        r.append(P[0])
    N=(abs(r[1])**2).sum()
    print("height",amp,"width",ell,"ticks",T,"change of packet 1 by packet 2: %.4f"%np.sqrt((abs(r[0]-r[1])**2).sum()/N),"; alone: %.1e"%np.sqrt((abs(r[2]-r[1])**2).sum()/N),flush=True)
