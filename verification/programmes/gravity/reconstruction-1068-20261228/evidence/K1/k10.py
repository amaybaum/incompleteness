import numpy as np
# 2 space dimensions, flat fixed z. two scalar kinds, speeds c1,c2. brackets by functional derivatives (spectral), random fields
n=48;x=2*np.pi*np.arange(n)/n;K=np.fft.fftfreq(n,1/n)*1j;K[n//2]=0;dV=(2*np.pi/n)**2
D=[lambda f:np.fft.ifft(K[:,None]*np.fft.fft(f,axis=0),axis=0).real,lambda f:np.fft.ifft(K[None,:]*np.fft.fft(f,axis=1),axis=1).real]
r=np.random.default_rng(1);X,Y=np.meshgrid(x,x,indexing='ij')
def rf(): return sum(r.normal()*np.cos(a*X+b*Y+r.uniform(0,6)) for a in(0,1,2) for b in(-1,0,1))
I=lambda f:f.sum()*dV
def hN(f,p,c,N): return -c*c*sum(D[i](N*D[i](f)) for i in(0,1)),N*p          # d/dphi,d/dpi of h[N]
def pX(f,p,xi): return -sum(D[i](xi[i]*p) for i in(0,1)),sum(xi[i]*D[i](f) for i in(0,1))
br=lambda A,B:I(A[0]*B[1]-A[1]*B[0])
c=(1.,.6);F=[(rf(),rf()) for _ in c];N,M=rf(),rf();xi=[rf(),rf()]
Z=[N*D[i](M)-M*D[i](N) for i in(0,1)]
en=lambda f,p,c:.5*(p*p+c*c*sum(D[i](f)**2 for i in(0,1)))
L=sum(br(hN(*F[a],c[a],N),hN(*F[a],c[a],M)) for a in(0,1)); R=[I(sum(c[a]**2*F[a][1]*D[i](F[a][0])*Z[i] for i in(0,1))) for a in(0,1)]
print('step (1): bracket %.6f  sum c_a^2 p_a Z %.6f'%(L,sum(R)))
# preservation of the candidate constraint P[xi]=sum_a c_a^2 p_a[xi]
tot=0;flow=0;st=0
for a in(0,1):
    f,p=F[a];h=en(f,p,c[a]);tot+=c[a]**2*br(hN(f,p,c[a],N),pX(f,p,xi))
    flow+=c[a]**2*I(N*sum(D[i](xi[i]*h) for i in(0,1)))
    T=lambda i,j:c[a]**2*D[i](f)*D[j](f)+(i==j)*(.5*p*p-.5*c[a]**2*sum(D[k](f)**2 for k in(0,1)))
    st+=c[a]**2*I(N*sum(T(i,j)*D[i](xi[j]) for i in(0,1) for j in(0,1)))
print('preservation: bracket %.6f  energy-flow part + stress part %.6f ; control without flow part %.6f'%(tot,flow+st,st))
