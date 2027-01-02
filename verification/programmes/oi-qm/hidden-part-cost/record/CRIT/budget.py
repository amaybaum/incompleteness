import math
lp=1.616e-35;c=2.998e8;eps=2*lp;H0=2.2e-18;R=c/H0
A=4*math.pi*R*R;modes=A/eps**2;L=math.log2
print('radius %.2e m, modes %.2e = 2^%.0f; nats->bits %.2e'%(R,modes,L(modes),modes/math.log(2)))
sites=4/3*math.pi*(R/eps)**3;rate=c/eps
print('bulk sites if one per eps^3: %.1e = 2^%.0f; steps per second %.2e = 2^%.0f'%(sites,L(sites),rate,L(rate)))
age=4.35e17
for nm,cells in(('horizon modes',modes),('all bulk sites',sites),('sites within one light second',4/3*math.pi*(c/eps)**3)):
    print('  cell-steps per second, %-32s 2^%.0f; in the age of the world 2^%.0f'%(nm,L(cells*rate),L(cells*rate*age)))
bits=modes/math.log(2)
print('n with 2^(n+1)*50 bits > capacity: %.0f ; OI construction 2*4^n*50 per step: %.0f'%(L(bits/50)-1,(L(bits/50)-1)/2))
def nfs(b):
    ln=b*math.log(2);return (64/9)**(1/3)*ln**(1/3)*math.log(ln)**(2/3)/math.log(2)
for t in(550,610,790):
    b=1000
    while nfs(b)<t:b+=100
    print('number field sieve reaches 2^%d steps at about %d binary digits'%(t,b))
print('2048 digits: 2^%.0f'%nfs(2048))
for n,g in((100,10**4),(1000,10**6),(10**4,10**12)):
    print('n %d g %.0e: history %.1e bits, share of capacity %.0e'%(n,g,g*(3*math.ceil(L(n))+4)+n,(g*(3*math.ceil(L(n))+4)+n)/bits))
print('supply: 1e6 results at 1e6 per second for 10 years %.1e bits; 1e80 particles, 1e15 per second, age of the world %.1e; share %.0e'%(1e12*3.15e8,1e95*age,1e95*age/bits))
