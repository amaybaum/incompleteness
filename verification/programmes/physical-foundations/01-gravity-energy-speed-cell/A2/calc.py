from math import *
Mpl=1.22e19
L0=39.4; b=[41/10,-19/6,-7]; obs=[59.00,29.57,8.47]; ia0=23.36; g2=4*pi/ia0
x2,x3=2*g2,3*g2
def lam(s): return -0.5*log(6*s)          # ln(Lambda/Mpl), Lambda=1/eps_lat
def inv(s): 
    L=lam(s); return [o-bi/(2*pi)*(L0+L) for o,bi in zip(obs,b)]
def fitB(r):
    f=lambda B: log(1+B*x3)/log(1+B*x2)-r
    lo,hi=1e-12,1e12
    if f(lo)<0 or f(hi)>0: return None
    for _ in range(200):
        m=sqrt(lo*hi); lo,hi=(m,hi) if f(m)>0 else (lo,m)
    return lo
print("coupling fit; control sigma=1/6 (Lambda=Mpl) must give 9.91, 16.17, 19.13, B 5.62, A 8.3")
print("sigma  Lam/Mpl  1/a1 1/a2 1/a3 | delta0  T2 T3 ratio B A A*B | a2-a3  0.80*(a2-a3)  0.80*4/3*a3")
for s in [1/6,1.4e-6,7.5e-3,0.0217,0.3466,log(2),1,log(3),2*log(2),log(20),log(200),1e3]:
    i=inv(s); d=i[0]-ia0; T2=i[1]-i[0]; T3=i[2]-i[0]; r=T3/T2; B=fitB(r); A=T2/log(1+B*x2) if B else None
    da=1/i[1]-1/i[2]
    print(f"{s:.4g} {exp(lam(s)):.4g} {i[0]:.2f} {i[1]:.2f} {i[2]:.2f} | {d:.2f} {T2:.2f} {T3:.2f} {r:.3f} "+(f"{B:.3g} {A:.3g} {A*B:.3g}" if B else "none")+f" | {da:.3e} {0.8*da:.2e} {0.8*4/3/i[2]:.2e}")
# range of L with 1<ratio<3/2
i0=[o-bi/(2*pi)*L0 for o,bi in zip(obs,b)]
s21=(b[0]-b[1])/(2*pi); s31=(b[0]-b[2])/(2*pi); T2,T3=i0[1]-i0[0],i0[2]-i0[0]
Llo=(T2-T3)/(s31-s21); Lhi=(1.5*T2-T3)/(s31-1.5*s21)
print("ratio=1 at L",Llo,"sigma",exp(-2*Llo)/6,"; ratio=1.5 at L",Lhi,"log10 sigma",(-2*Lhi-log(6))/log(10))
print("1/alpha1=0 at L",i0[0]/(b[0]/2/pi),"log10 sigma",(-2*i0[0]/(b[0]/2/pi)-log(6))/log(10), "delta0=0 at L",(i0[0]-ia0)/(b[0]/2/pi),"sigma",exp(-2*(i0[0]-ia0)/(b[0]/2/pi))/6)
mn=min((1/(i0[1]-b[1]/2/pi*L)-1/(i0[2]-b[2]/2/pi*L),L) for L in [ -0.8959+0.01*k for k in range(5200)])
mx=max((1/(i0[1]-b[1]/2/pi*L)-1/(i0[2]-b[2]/2/pi*L),L) for L in [ -0.8959+0.01*k for k in range(5200)])
print("a2-a3 for sigma<=1 up to L=51: min",mn,"max",mx)
print("\nbias: entropy sigma, law with one state of prob 1-d; q=2 d; general bound p_max>=e^-sigma")
def h(d): return -d*log(d)-(1-d)*log(1-d)
def solve(s,q):
    lo,hi=1e-300,(q-1)/q
    for _ in range(3000):
        m=sqrt(lo*hi)
        if h(m)+m*log(q-1)<s: lo=m
        else: hi=m
    return lo
for s in [1.4e-6,7.5e-3,1e-12,0.3466]:
    print(s,"1-pmax<=",1-exp(-s),"q=2:",solve(s,2),"q=3:",solve(s,3),"q=200:",solve(s,200),"cells per free q=2 cell",log(2)/s, "records R/S for q=2",log(2)/s-1)
print("\nupper bounds on sigma: average | axis")
for n,c in [("proton |c6|<1e-3",1e-3),("proton |c6|<1e-6",1e-6)]: print(n,c*15/2,c*3)
K=(4e22)**-2; g=15*Mpl**2*K; ga=6*Mpl**2*K; print("gauge partons, A=1",g,ga)
for nm,A in [("He",4),("N",14),("Si",28),("Fe",56)]:
    print(nm,"GM x A^2, x A^4:",g*A**2,g*A**4,"| 46 events X=2,8,kin:",1.5e-5*A**4/4,1.5e-5*A**4/64,1.5e-5*A**2)
print("threshold factor sigma^-1/4:",{round(s,4):round(s**-0.25,3) for s in [1.4e-6,0.3466,log(2),log(3),log(20),log(200)]})
print("coef 2s/15:",{round(s,3):round(2*s/15,4) for s in [log(2),1,log(3)]})
print("\nGR:366 ratio/S = 1/(216 pi^2 s^2):",{s:1/(216*pi**2*s*s) for s in [1.4e-6,log(2),1,log(3)]}," =1 at s",1/sqrt(216*pi**2))
print("r_s/eps_lat = 1/(3s):",{s:1/(3*s) for s in [1.4e-6,log(2),1]}, "eps_lat/l_P",{s:sqrt(6*s) for s in [1.4e-6,log(2),1,log(3)]})
