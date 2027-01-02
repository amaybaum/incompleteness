"""BY on B2 stage 2: own integration of dC/dt = a b, da/dt = -C b*, db/dt = -C a*. Background spread 1 per coordinate. [sample]"""
import numpy as np
R=np.random.default_rng(91)
g=lambda m,q=1.,p=1.:q*R.standard_normal(m)+1j*p*R.standard_normal(m)
def mix(a,b,C,t,n):
    h=t/n; f=lambda y:np.array([-y[2]*y[1].conj(),-y[2]*y[0].conj(),y[0]*y[1]]); y=np.array([a,b,C],complex)
    for _ in range(n): k=f(y);l=f(y+h/2*k);m=f(y+h/2*l);o=f(y+h*m);y=y+h/6*(k+2*l+2*m+o)
    return y
M=8000; x=R.choice([-1.,1.],M); y=R.choice([-1.,1.],M)
print('1. copying marks +-A without and with a pump: least share of wrong q-marks on b (either sign rule), best of several times')
for A in (3.,10.):
    for P in (0.,1.,A,10*A):
        best=1.
        for t in (.3,1.,2.):
            T=t/max(P,1.); n=int(40+60*max(A,P)*T); a=A*(x+1j*y)+g(M); _,b,_=mix(a,g(M),P+g(M),T,n); e=np.mean(b.real*x>0); best=min(best,e,1-e)
        print(f'   A = {A:g}, pump {P:g}: {best:.3f}')
print('   energies |a|^2+|C|^2 and |b|^2+|C|^2 change by',end=' ')
a,b,C=g(M),g(M),9+g(M); o=mix(a,b,C,.3,200); print(f'{np.max(abs(abs(o[0])**2+abs(o[2])**2-abs(a)**2-abs(C)**2)):.0e}, {np.max(abs(abs(o[1])**2+abs(o[2])**2-abs(b)**2-abs(C)**2)):.0e}')
print('2. is the boundary strength?  a mark on q only, A = 0.5, body and helper sharp in q (0.1, p spread 10), pump 2000')
a=.5*x+g(M,.1,10); _,b,_=mix(a,g(M,.1,10),2000+g(M),2/2000,80); print(f'   wrong copies {np.mean(b.real*x>0):.4f} (B2, ordinary background: 0.37)')
print('   a strong body, strength 50, whose two marks are only +-0.5 apart from there:',end=' ')
a=50+.5*(x+1j*y)+g(M); _,b,_=mix(a,g(M),2000+g(M),1/2000,80); s=np.sinh(1); d=-b.real/s; d-=np.mean(d); print(f'wrong {np.mean(d*x<0):.3f}')
def duel(x,y,sh,t,n=120):
    m=len(x); C,a=(x+y)/2**.5,(x-y)/2**.5; b0=g(m,sh,1/sh); a,b,C=mix(a,b0,C,t,n)
    return -b.real,(C+a)/2**.5,(C-a)/2**.5        # b loses (|x|^2-|y|^2)/2 * t
N=1<<15
print('3. quicker meters: right about the quieter wave',end=' ')
for sh,t in ((.1,1.),(.01,.1),(.001,.01)): x_,y_=g(N),g(N); r,_,_=duel(x_,y_,sh,t,300); print(f'(duration {t}, meter strength {1/sh:.0f}) {np.mean((r>0)==(abs(x_)>abs(y_))):.3f};',end=' ')
print('\n4. sorting with a share l of every kept wave replaced by fresh background per round: spread after K = 2, 4, 8, 16, 32; fixed point about 2l')
for l in (0.,.03,.1,.3,1.):
    pool=g(N); out=[]
    for _ in range(5):
        w=np.std(pool.real); r,x1,y1=duel(pool[::2],pool[1::2],.1*w,1/w,120 if l else 600); pool=np.where(r>0,y1,x1); pool=(1-l)**.5*pool+l**.5*g(len(pool)); out.append((np.var(pool.real)*np.var(pool.imag))**.5)
    print(f'   l = {l}:',' '.join(f'{v:.2f}' for v in out))
print('5. a floor as FIXED strength: |a|^2 = |b|^2 = 2, phases unknown; read q1-q2 and p1+p2, solve the two circles')
r=2**.5; u,v=(r*np.exp(2j*np.pi*R.random(M)) for _ in range(2)); z=u-v.conj()     # z = (q1-q2) + i(p1+p2)
h=z/2; k=1j*z/abs(z)*np.sqrt(np.maximum(0,2-abs(z)**2/4)); c1,c2=h+k,h-k; e=np.minimum(abs(c1-u),abs(c2-u)); print(f'   largest distance of body 1 from the nearer of the two solutions: {e.max():.0e}')
a,b,_=mix(u,v,2000+g(M),1/2000,80); print(f'   |a|^2 after one contact with a pump: from {np.min(abs(a)**2):.2f} to {np.max(abs(a)**2):.2f}')
