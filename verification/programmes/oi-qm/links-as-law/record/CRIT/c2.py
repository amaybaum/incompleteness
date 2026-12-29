from math import log2, lgamma, log
def need(n): return n+sum(log2(2**j+1) for j in range(1,n+1))-log2(5)-(n-2)*log2(3)
for k in (1,2,3,6,12,26):
    for own in (2,8):   # own hidden bits per cell
        n=2
        while need(n)<= n*(own+k*log2(n)): n+=1   # k link ends with address
        print('links per cell',k,'own bits',own,'-> too small from n =',n,' need %.0f bits, %.1f per cell'%(need(n),need(n)/n))
for n in (2,4,6,10,100,1000): print(n,'cells need %.1f bits; %.2f per cell; n(n-1)/2=%d'%(need(n),need(n)/n,n*(n-1)//2))
for cap in (1e3,1e6,3e122):
    lo,hi=2,1e70
    for _ in range(400):
        m=(lo+hi)/2
        if m*(m-1)/2-m*0.6<cap: lo=m
        else: hi=m
    print('memory %.0e bits -> at most about %.2g cells linked at will'%(cap,lo))
for m,k in((16,1),(256,2),(10**6,6)): print('game groups',m,'influence on at most',k,'partners: addresses need %.0f bits, %.1f per group'%((lgamma(m+1)/log(2)-m*log2(k)),(lgamma(m+1)/log(2)/m-log2(k))))
