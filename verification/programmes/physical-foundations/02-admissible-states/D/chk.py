import sympy as sp
k,s4,ka,m,al,mu=sp.symbols('k s4 kappa m alpha mu',positive=True)
e=sp.symbols('e')
# K = sum(2-2cos k_i) = k^2 - k^4*s4/12 (s4 = sum n_i^4); scale k->e k
K=(e*k)**2-(e*k)**4*s4/12
X=sp.symbols('X')
w2=lambda X:X+X**2/12            # omega^2 with 4 sin^2(w/2)=X, to X^2
print('series asin', sp.series((2*sp.asin(sp.sqrt(X)/2))**2,X,0,4))
print('series asinh',sp.series((2*sp.asinh(sp.sqrt(X)/2))**2,X,0,4))
ph=sp.expand(w2(ka*K)); print('light k^4/(kappa k^4):',sp.factor(ph.coeff(e,4)/(ka*k**4)))
# massive: w^2(X), X0=4 sin^2(m/2)
w=sp.symbols('w')
d1=w/sp.sin(w); d2=sp.simplify(sp.diff(d1,w)/(2*sp.sin(w)))
print('d2',d2, sp.series(d2/2,w,0,4), sp.series(d1,w,0,5))
avg=sp.Rational(3,5)
for kk in (sp.Rational(1,3),sp.Rational(1,4),0):
    c=(avg-kk)/12; print('kappa',kk,'common coeff (ka)^2',c,'times 6 sigma ->',6*c)
eu=(avg+1)/12; print('Euclid scalar/light',eu,6*eu); print('naive fermion',4*eu,'minus light',3*eu,18*eu)
M=1.22e19;EQ=1.3e11
for c in (2/15,7/40,.3,.8): print(c,'sigma TOF <',(M/EQ)**2/c,' cosmic: sigma <',(2/15)/c)
for lim in (5e-15,1e-21):
    mm=(12*lim)**.5; print(lim,'m<',mm,'M<',mm*M/(.5*6**.5),'GeV; N>',.5/mm,'theta')
# linear check with numbers: 4-axis curl*curl + ring twist; 3-axis with order field
import numpy as np
def curl2(q):
    d=len(q); g=np.exp(1j*q)-1; K=(abs(g)**2).sum()
    return K*np.eye(d)-np.outer(g.conj(),g), K   # acts on A
rng=np.random.default_rng(1)
for _ in range(3):
    q=rng.uniform(-1.5,1.5,4); C,K4=curl2(q); print(np.round(np.linalg.eigvalsh(C),12),K4)
for _ in range(2):
    q=rng.uniform(-1.5,1.5,3); C,K3=curl2(q); g=np.exp(1j*q)-1; kap,a,gv2=.3,.2,.07  # A''=-kap C A + mu2 (grad th - A), th''= a div(...)
    mu2=gv2*a; G=np.zeros((4,4),complex)
    # variables (A, sqrt-normalised theta): energy (a/2)|g^* th - A|^2 with A kinetic 1/gv2
    v=g.conj()
    G[:3,:3]=kap*C+mu2*np.eye(3); G[:3,3]=-mu2*v; G[3,:3]=-a*v.conj(); G[3,3]=a*(abs(v)**2).sum()
    print(np.round(np.sort(np.linalg.eigvals(G).real),12),'expect 0,',kap*K3+mu2,'twice,',a*K3+mu2)
