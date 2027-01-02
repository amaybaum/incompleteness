"""Stage 2 of line B2: the full mixing law dC/dt = a b, da/dt = -C conj(b), db/dt = -C conj(a) (one way per wave), nothing linearised.
Background: every wave carries independent random q and p with spread 1 unless stated.  [sample]: 20,000 runs each, seed fixed."""
import numpy as np
from math import erfc,sqrt,cosh,sinh,tanh,log,exp
R=np.random.default_rng(2183); M=20000
Phi=lambda x:erfc(x/sqrt(2))/2
g=lambda sq=1.,sp=1.:sq*R.standard_normal(M)+1j*sp*R.standard_normal(M)
pm=lambda:R.choice([-1.,1.],M)
def mix(a,b,C,t,n):
    h=t/n; f=lambda a,b,C:(-C*b.conj(),-C*a.conj(),a*b)
    for _ in range(n):
        k=f(a,b,C); l=f(a+h/2*k[0],b+h/2*k[1],C+h/2*k[2]); m=f(a+h/2*l[0],b+h/2*l[1],C+h/2*l[2]); o=f(a+h*m[0],b+h*m[1],C+h*m[2])
        a,b,C=(x+h/6*(u+2*v+2*w+y) for x,u,v,w,y in zip((a,b,C),k,l,m,o))
    return a,b,C
split=lambda a,b:((a-b)/sqrt(2),(a+b)/sqrt(2))              # an ordinary half-mirror
def part(x): return x-x.mean()
P=400.; tau=2.; c,s=cosh(tau),sinh(tau)
print('1. one contact, strong body: both marks (q = +-A, p = +-A) read from the copy b; share of errors per mark')
for A in (.5,1,2,3,4):
    x,y=pm(),pm(); a=A*(x+1j*y)+g(); ao,bo,_=mix(a,g(),P+g(),tau/P,80)
    eq=np.mean(-bo.real*x<0); ep=np.mean(bo.imag*y<0); v=sqrt(1+(c/s)**2)
    print(f'   A = {A}: q {eq:.4f}, p {ep:.4f}; formula {Phi(A/v):.4f}; from the kept body {np.mean(ao.real*x<0):.4f}, formula {Phi(A/sqrt(1+(s/c)**2)):.4f}')
print('2. the same contact, two weak bodies: hidden contents as they stand; error of the reading after the gain is taken out')
a,b=g(),g(); ao,bo,_=mix(a,b,P+g(),tau/P,80); d,e=split(ao,bo)
print(f'   q1-q2 : {np.std(d.real*sqrt(2)/(c+s)-(a.real-b.real)):.4f}   p1+p2 : {np.std(e.imag*sqrt(2)/(c+s)-(a.imag+b.imag)):.4f}  (two separate strong bodies, one run)')
print(f'   q1 alone: {np.std(ao.real/c-a.real):.4f}   p1 alone: {np.std(ao.imag/c-a.imag):.4f}  product {np.std(ao.real/c-a.real)*np.std(ao.imag/c-a.imag):.4f} (linear limit for helpers in the background: at least 1 when all is taken; tanh^2 = {tanh(tau)**2:.4f} while the rest sits in b)')
print('3. how strong must the third wave be?  error of q1-q2 against its strength')
for p in (10,30,100,300,1000):
    a,b=g(),g(); ao,bo,_=mix(a,b,p+g(),tau/p,80); d,_=split(ao,bo); print(f'   P = {p}: {np.std(d.real*sqrt(2)/(c+s)-(a.real-b.real)):.4f}, times P: {p*np.std(d.real*sqrt(2)/(c+s)-(a.real-b.real)):.1f}')
print('4. refresh cycles: gain 2, then back to the old strength; spread of q against 1 + 2m(1-1/4)')
A=12.; z=pm(); a=A*z+g(); t=np.arccosh(2.)
for m in range(1,25):
    a,_,_=mix(a,g(),P+g(),t/P,30); a=a/2+sqrt(1-1/4)*g()
    if m in (1,4,12,24): V=1+1.5*m; print(f'   m = {m}: spread {np.var(a.real*z):.2f}, formula {V:.2f}; wrong marks {np.mean(a.real*z<0):.4f}, formula {Phi(A/sqrt(V)):.4f}')
print('5. one history: weak body 1 carries q = +-2 (sharp, 0.3; p wide, 1/0.3); device reads it, keeps the record, the record itself is the strong wave that picks the next question')
x=pm(); a=2*x+g(.3,1/.3); b=g(.3,1/.3); big=5000.; ao,bo,_=mix(a,b,big+g(),4/big,160); rec,_=split(ao,bo)
print(f'   record strength {np.mean(abs(rec)):.0f}; wrong records {np.mean(rec.real*x<0):.4f}; p part against q part {np.std(rec.imag)/np.mean(abs(rec.real)):.4f}')
u,v=pm(),pm()                                                # weak pair 2,3: made so that q2-q3 = 2u, p2+p3 = 2v, q2+q3 and p2-p3 wide
def pair(sgn):
    D=2*u+.3*R.standard_normal(M); S=2*v+.3*R.standard_normal(M); D2=3*R.standard_normal(M); S2=3*R.standard_normal(M)
    return ((D+D2)/2+1j*(S+S2)/2,(D2-D)/2+1j*(S-S2)/2)
a2,a3=pair(1); keep,copyrec=split(rec,0*rec+g()); w=copyrec   # half of the record is used up, half stays
o2,o3,left=mix(a2,a3,w,2.2/np.mean(abs(w.real)),120); dm,dp=split(o2,o3)
plus=x>0                                                     # record + : q2-q3 and p2+p3 become strong; record - : q2+q3 and p2-p3
print(f'   record +: wrong q2-q3 {np.mean(dm.real[plus]*u[plus]<0):.4f}, wrong p2+p3 {np.mean(dp.imag[plus]*v[plus]<0):.4f}; strength {np.median(abs(dm.real[plus])):.1f}')
mn=~plus; print(f'   record -: the same two marks are now as good as unread: wrong {np.mean(dm.real[mn]*u[mn]<0):.4f}, strength {np.median(abs(dm.real[mn])):.2f}; instead q2+q3 strong: {np.median(abs(dp.real[mn])):.1f}')
print(f'   kept half of the record still right: wrong {np.mean(keep.real*x<0):.4f}')
print('6. what a strong body does to a weak one it reads (reading q with strength k, p kicked): products of errors')
for k in (.5,1,2): print(f'   k = {k}: error of q {1/k:.2f}, blur of p {k:.2f}, product 1')
print('7. with a supplied silent link: S <= 2/(1-2e), e = chance that noise of one background unit turns a mark of strength A')
from statistics import NormalDist as ND
for S in (2.8,8**.5,4): e=(1-2/S)/2; print(f'   S = {S:.3f} needs e >= {e:.4f}, so A <= {-ND().inv_cdf(e):.3f} background units')
