import numpy as np, sympy as sp
# 1 matter speed m/sin m by direct dispersion, own route (finite difference on asin formula)
def w(k,ka,ph): return 2*np.arcsin(np.sqrt(ka*(2-2*np.cos(k)+2-2*np.cos(ph)))/2)
for ph in (.4,.2,.1):
    h=1e-3; ka=.25; m=w(0,ka,ph); c2=(w(h,ka,ph)**2-m*m)/h**2
    print('phi',ph,'dc/c /(m^2/12)=',(np.sqrt(c2/ka)-1)/(m*m/12),'dc/c/(kappa phi^2/12)=',(np.sqrt(c2/ka)-1)/(ka*ph*ph/12))
# 2 proca/order field: 5x5 in (A0,A,theta) avoided; energy form with continuous time, longitudinal along g
for kap,al in ((.3,.2),(.2,.2)):
    q=np.array([.03,.02,.05]); g=np.exp(1j*q)-1; K=(abs(g)**2).sum(); mu2=1e-6
    # independent route: rest-frame plus group velocity from numeric eigenvalues of quadratic energy in rescaled basis
    s=np.sqrt(mu2/al)  # g v
    B=np.zeros((3,4),complex); B[:,:3]=-s*np.eye(3); B[:,3]=g      # D=g th - A s
    C=np.array([[0,-g[2],g[1]],[g[2],0,-g[0]],[-g[1],g[0],0]]); C=np.hstack([C,np.zeros((3,1))])
    H=al*B.conj().T@B+kap*C.conj().T@C
    ev=np.sort(np.linalg.eigvalsh(H)); print('kap,al',kap,al,'(X-mu2)/K:',(ev-mu2)/K)
# 3 k^4 averages: direction average by quadrature of full dispersion
rng=np.random.default_rng(3); n=rng.normal(size=(200000,3)); n/=np.linalg.norm(n,axis=1)[:,None]; k=.05
for name,ka,eu in (('1/3',1/3,0),('1/4',.25,0),('0',1e-9,0),('weight',1,1)):
    X=ka*(2-2*np.cos(k*n)).sum(1); W=2*(np.arcsinh if eu else np.arcsin)(np.sqrt(X)/2)
    A=((1-W**2/(ka*k*k))/k**2).mean(); print(name,'A=',A,' 6A=',6*A,'min A(dir)',((1-W**2/(ka*k*k))/k**2).min())
S=(np.sin(k*n)**2).sum(1); print('fermion',((1-np.arcsinh(np.sqrt(S))**2/k**2)/k**2).mean())
# 4 loop for noise action J=F^(s/2)*c: E-term J F_z^2/(8F^2.5), g'=J/sqrt F, magnetic -(1/12)g''FxxFyy, (1/12) g''' Fxx F4^2 ; + gap term
def loop(N,n,s,c):
    q=(np.arange(n)+.5)*np.pi/n; f=2-2*np.cos(q);f1=2*np.sin(q);f2=2*np.cos(q)
    x,y,z=np.ix_(*[range(n)]*3); K=f[x]+f[y]+f[z]; D=0;gap=0; e=(s-1)/2
    for j in range(N//2):
        p=(2*j+1)*np.pi/N; F=K+2-2*np.cos(p);F4=2*np.sin(p);W=2/n**3
        ZE=c*F**(s/2-2.5)/8; g2=c*e*F**(e-1); g3=c*e*(e-1)*F**(e-2)
        D+=W*((g3*f2[x]*F4**2/12-ZE*F4**2)-(-g2*f2[x]*f2[y]/12-ZE*f1[z]**2)).sum()
        # U''(A)=2 sum J w_zz , w_zz=(F_zz/(2 sqrtF)-F_z^2/(4F^1.5)); J attached to conserved label
        gap+=W*(2*c*F**(s/2)*(f2[z]/(2*F**.5)-f1[z]**2/(4*F**1.5))).sum()
    return D,gap/N
for s,c in ((0,.5),(-1,1),(-.5,1),(.5,1)):
    r=[]
    for N,n in ((4,32),(8,56),(16,88)):
        D,G=loop(N,n,s,c); r.append(D); print('J~w^%g'%s,N,'D=%.6f D*N^2=%.5f D/N=%.5f'%(D,D*N*N,D/N),'gap^2/g0^2=%.5f'%G)
    print('   local powers of N in D:',np.log2(abs(r[1]/r[0])),np.log2(abs(r[2]/r[1])))
# 5 counterexample: 2+1, exact swap t<->x, local explicit: 2-2cos2(w+k)=al(2-2cos(w-k))+be(2-2cos ky)
al,be=.5,.4; worst=0
for kx,ky in rng.uniform(-np.pi,np.pi,(3000,2)):
    zx=np.exp(1j*kx); c0=-2+2*al+2*be-2*be*np.cos(ky)
    r=np.roots([zx**2,-al/zx,c0,-al*zx,zx**-2]); worst=max(worst,abs(abs(r)-1).max())
print('swap law: worst | |z|-1 | =',worst)
