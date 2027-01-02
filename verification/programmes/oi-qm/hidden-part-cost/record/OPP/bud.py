import math
H0=2.2e-18;c=2.998e8;lp=1.616e-35;eps=2*lp;R=c/H0;L=math.log2
A=4*math.pi*R**2;m=A/eps**2;V=4/3*math.pi*R**3;rate=c/eps
print('modes %.2e 2^%.1f bits %.2e'%(m,L(m),m/math.log(2)),'bulk %.2e'%(V/eps**3),'rate %.2e'%rate)
print('cell-steps/s: horizon 2^%.1f, light-second ball 2^%.1f, bulk 2^%.1f; x age of world +%.1f; per ms -%.1f'%(L(m*rate),L(4/3*math.pi*c**3/eps**3*rate),L(V/eps**3*rate),L(4.35e17),L(1000)))
print('4^n = bits at n=%.1f; 2^n at n=%.1f'%(L(m/math.log(2))/2,L(m/math.log(2))))
p=math.sin(math.pi/8)**2;h=-p*L(p)-(1-p)*L(1-p);print('supply',1+h,'S',2*math.sqrt(2))
# Knuth-Yao expected fair digits for Bernoulli(p): sum over binary expansion
b=[];x=p
for i in range(60): x*=2;b.append(int(x));x-=int(x)
ey=sum((i+1)*b[i]*2**-(i+1) for i in range(60))*2  # both outcomes: E = sum_i i*(bits of p + bits of 1-p)/2^i
print('Knuth-Yao expected fair digits for the biased digit %.3f vs h %.3f'%(ey,h))
