import math as m
L0=39.4
b=[4.1,-19/6,-7]; a0=[59-4.1/2/m.pi*39.4, 29.57+19/12/m.pi*39.4, 8.48+3.5/m.pi*39.4]
print("1/alpha at MPl",a0)
def inv(L): return [a0[i]-b[i]/2/m.pi*L for i in range(3)]
g2=4*m.pi/23.36
def fitB(r):
    f=lambda B: m.log1p(3*B*g2)/m.log1p(2*B*g2)-r
    lo,hi=1e-12,1e60
    if f(lo)*f(hi)>0: return None
    for _ in range(300):
        c=m.sqrt(lo*hi)
        if f(c)>0: lo=c
        else: hi=c
    return lo
for s in [1,m.log(2),m.log(3),1.4e-6,m.log(20),m.log(200),37]:
    L=-.5*m.log(6*s); v=inv(L); T2=v[1]-v[0];T3=v[2]-v[0]
    print("s=%.4g eps=%.4g f/MPl=%.4g d0=%.2f B=%s kda=%.3e a3rel=%.3f thr=%.3f v/f=%.4f vac=%.3g"%(s,m.sqrt(6*s),1/m.sqrt(6*s),v[0]-23.36,fitB(T3/T2),.8*(1/v[1]-1/v[2]),inv(-.5*m.log(6))[2]/v[2],s**-.25,s**.5,s**-2))
# window of fit 1<T3/T2<1.5
d=[a0[i]-a0[0] for i in range(3)]; k=[-(b[i]-b[0])/2/m.pi for i in range(3)]
Llow=-(d[2]-d[1])/(k[2]-k[1]); Lhi=(1.5*d[1]-d[2])/(k[2]-1.5*k[1])
print("L window",Llow,Lhi,"sigma<",m.exp(-2*Llow)/6,"log10 sigma>",(-2*Lhi-m.log(6))/m.log(10),"U1 pole log10 sigma",(-2*(a0[0]/(b[0]/2/m.pi))-m.log(6))/m.log(10))
# binary entropy
h=lambda p:-p*m.log(p)-(1-p)*m.log1p(-p)
lo,hi=1e-12,.4
for _ in range(200):
    c=m.sqrt(lo*hi); lo,hi=(c,hi) if h(c)<1.4e-6 else (lo,c)
print("p",lo,"R/S",m.log(2)/1.4e-6-1)
for A in(14,28,56): print(A,[1.4e-6*A**2,1.4e-6*A**4],[1.5e-5*A**4/4,1.5e-5*A**4/64,1.5e-5*A**2])
# dispersion: real-time d=3 rule vs equal-step Euclidean (H-weight type, free nn scalar)
def rt(k,n):
    cw=sum(m.cos(k*x) for x in n)/3; return (3*m.acos(cw)**2-k*k)/k**4   # c=1, in a^2
def eu(k,n):
    y=sum(1-m.cos(k*x) for x in n); return (m.acosh(1+y)**2-k*k)/k**4
for nm,n in(("100",(1,0,0)),("110",(1/2**.5,1/2**.5,0)),("111",(3**-.5,)*3)):
    print(nm,"coefficient/sigma: real-time %.4f Euclid %.4f  exact -(1/2)(S4-1/3)=%.4f -(1/2)(S4+1)=%.4f"%(6*rt(.03,n),6*eu(.03,n),-.5*(sum(x**4 for x in n)-1/3),-.5*(sum(x**4 for x in n)+1)))
# limits if coefficient is (sigma/2)(1+S4): 244 EeV event, table P4 average thresholds at c=2/15
for nm,E in(("p",9.6),("N x<=2",95),("Si x<=2",191),("Fe x<=2",382),("Fe x<=8",191),("N kin",36),("Fe kin",72)):
    C=(2/15)*(E/244)**4; print(nm,"sigma< best dir %.3g, worst %.3g"%(C/(2/3),C/1.0))
