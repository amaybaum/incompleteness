"""Exact checks. Run with python3 -I -B axial.py."""
from itertools import product
if not __debug__: raise RuntimeError("Assertions required")

def field(x,y,z):
    C = (1,0,-1,0)
    return ((-1)**(y%2)*((x+y)%2)*C[z%4]
            +(-1)**(z%2)*((y+z)%4==1)*C[x%4]
            +(-1)**(x%2)*((z+x)%4==3)*C[y%4])

def pulse(m,K):
    # Signed convolution with indicator boxes of lengths 1, |m| and K.
    h = [sum(0<=j-k<K for k in range(abs(m))) for j in range(abs(m)+K-1)]
    if m<0: h = [-v for v in h]
    def f(n):
        return (-1)**((n//2)%2)*h[n//2] if n%2==0 and 0<=n<2*len(h) else 0
    for n in range(-4,2*len(h)+4):
        assert (f(n-3)+f(n+3)+1)//3 == -f(n-1)-f(n+1)
    return f

def test(mx,my,K,N,T,b,s):
    assert N%4==0 and 3*N>2*(max(abs(mx),abs(my))+K)+8
    px, py = pulse(mx,K),pulse(my,K)
    S,C = (0,1,0,-1),(1,0,-1,0)
    sites = list(product(range(4),range(4),range(N)))
    def base(t,x,y,z):
        return b+(1,1,-1,-1)[t%4]*field(s*x,y,z)
    def slice_at(t):
        return {(x,y,z):base(t,x,y,z)+(-1)**(t%2)*(
            S[x]*C[y]*px((3*z-t)%(3*N))+C[x]*S[y]*py((3*z-t)%(3*N)))
            for x,y,z in sites}
    a,d = slice_at(0),slice_at(1)
    initial=a
    for t in range(1,T+1):
        e = {}
        for x,y,z in sites:
            total = (d[(x+1)%4,y,z]+d[(x-1)%4,y,z]+d[x,(y+1)%4,z]
                    +d[x,(y-1)%4,z]+d[x,y,(z+1)%N]+d[x,y,(z-1)%N])
            e[x,y,z] = ((total+1)//3-a[x,y,z])%(4*b)
        assert e == slice_at(t+1)
        if (t+1)%3==0:
            r=(t+1)//3
            for x,y,m in [(1,0,mx),(0,1,my)]:
                for z in range(N):
                    assert e[x,y,(z+r)%N]-base(t+1,x,y,(z+r)%N)==(-1)**r*(initial[x,y,z]-base(0,x,y,z))
        a,d = d,e

for m in range(2,101): pulse(m,m+2)
for s in (-1,1):
    for mx,my,k in ((2,0,3),(2,2,3),(0,-2,3),(3,-8,11),(6,4,11)):
        test(mx,my,k,32,110,max(abs(mx),abs(my))+2,s)
x,y=(0,-1,-1,-1,-1),(0,-1,0,0,-1)
d=[x,y]
for t in range(1,160):
    x,y=y,tuple((y[i-1]+4*y[i]+y[(i+1)%5]+1)//3-x[i] for i in range(5))
    d.append(y)
    if t>=10: assert y==tuple(w+13+t-10 for w in d[t-10])
print("All exact pulse, mirrored-background, and accelerating-orbit checks passed.")
