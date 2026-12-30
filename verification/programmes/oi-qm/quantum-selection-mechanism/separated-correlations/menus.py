if not __debug__:
    raise RuntimeError("Checks require assertions")

from math import pi, cos, sin, sqrt, asinh, sinh, exp, log1p
L=pi/2
def u(x):
    return abs((x+L)%pi-L)
def w(x):
    return (u(x)**2+(L-u(x))**2)**.5
def theta(x,i):
    z=x+(i%2)*L
    return (z+L)%pi-L
def vis(x,k):
    return exp(k*log1p(-2*sin(x/(2*k))**2))
def d(s,r=1.):
    return (1.-r*cos(s))/2

# An uneven table, including a completely erased input.
A=[(0,1),(.65,.98),(1.49,.9), (2.0,0.)]
B=[(.25,.97),(.9,.99),(1.7,.95),(2.5,1.)]
v=A+B
p=len(v)
def flip(i):
    return (i+p)%(2*p)
def corr(i,j):
    t,a=v[i%p]
    z,b=v[j%p]
    return a*b*cos(t-z)*(-1)**(i//p+j//p)
edges=[(i,j) for i in range(2*p) for j in range(2*p)
       if (i%p<len(A))!=(j%p<len(A))]
D=[[0. if i==j else 999. for j in range(2*p)] for i in range(2*p)]
for i,j in edges:
    D[i][j]=(1-corr(i,j))/2
for k in range(2*p):
    for row in D:
        for j in range(2*p):
            row[j]=min(row[j],row[k]+D[k][j])
for root in range(p):
    f=[row[flip(root)]-row[root] for row in D]
    assert abs(f[root]-D[root][flip(root)])<1e-12
    assert f[root]+1e-12>=1-v[root][1]
    for i,j in edges:
        assert abs(f[i]+f[flip(i)])<1e-12
        for z in (1,-1):
            assert 1+z*f[i]+z*f[j]+corr(i,j)>=-1e-12
print('Exact single-setting record bounds',*[round(D[i][i+p],7) for i in range(p)])
# Gap certificate tested for uneven A and many B, including coincidences.
for aset in [[0],[0,.0001,.2,2.7],[.41,1.1,1.4,1.45,1.9,2.1,2.6]]:
    m=len(aset)
    points=aset+[aset[0]+pi]
    mass=[2*d((y-x)/2) for x,y in zip(points,points[1:])]
    assert 2*m*d(pi/(2*m))-1e-12<=sum(mass)<=1+1e-12
    for j in range(317):
        b=points[0]+j*pi/317
        cut=max(i for i in range(m) if points[i]<=b)
        left=min(mass[cut],d(b-points[cut]))
        right=mass[cut]-left
        assert right<=d(points[cut+1]-b)+1e-12
        for i,x in enumerate(points):
            part=(sum(mass[i:cut])+left if i<=cut else
                  right+sum(mass[cut+1:i]))
            assert part<=d(b-x)+1e-12
            assert sum(mass)-part<=1-d(b-x)+1e-12
for m in [1,2,3,4,5,10,50]:
    c=2*m*d(pi/(2*m))
    for i in range(1,2*m,2):
        assert c*i/(2*m)<=d(i*pi/(2*m))+1e-12
print('Gap and regular-menu certificates passed')
qstar=2*sqrt(2)*asinh(1)
def mu(q):
    return 0. if q>=qstar else L**2*(1/sinh(q/(2*sqrt(2)))**2-1)/8
def F(q):
    z=mu(q)
    return (L/2*sqrt(L**2+4*z)+(L**2/2+4*z)/sqrt(2)
            *asinh(L/sqrt(L**2+8*z))-q*z)
def mesh(q,n):
    z=mu(q)
    b=sqrt(L*L/4+2*z)
    a=asinh((L/2)/b)
    M=max(1,int(min(q,qstar)*sqrt(n)/2))
    return [k*L+L/2+b*sinh((2*j/M-1)*a)
            for k in range(2) for j in range(M)]+[pi]
def chain(ts,fn):
    pairs=[fn(theta(t,i),t,i) for i,t in enumerate(ts)]
    assert abs(pairs[0][0]+pi-pairs[-1][0])<1e-8
    assert abs(pairs[0][1]-pairs[-1][1])<1e-8
    return sum(d(x-y,a*b) for (x,a),(y,b) in zip(pairs,pairs[1:]))
print('q     theory and sqrt(n) I at n=10^2,10^4,10^6,10^8')
for q in [.6,1.,2.,3.]:
    data=[]
    for n in [10**2,10**4,10**6,10**8]:
        ts=mesh(q,n)
        x=sqrt(n)*chain(ts,lambda a,t,i:(t,vis(a,n)))
        data.append(x)
    print(q,round(F(q),7),*[round(x,7) for x in data])
    assert abs(data[-1]-F(q))<.002
# The density comparison must hold asymptotically after a 1-O(1/sqrt(n)) reduction.
for q in [.6,3.]:
    z=mu(q)
    for n in (100,10000):
        h=1/sqrt(n)
        mx=0.
        for i in range(71):
            x=i*pi/71
            for j in range(201):
                s=14*j*h/200
                y=x+s
                cost=d(s,vis(u(x),n)*vis(L-u(y),n))+z*h*h
                base=h*s/2*sum(sqrt(w(x+(k+.5)*s/12)**2+4*z) for k in range(12))/12
                mx=max(mx,base/cost)
        print('Sampled max untrimmed integral/(d+μ/n)',q,n,round(mx,7))
        assert mx<=1+4*h

def regular(M):
    return [j*pi/(2*M) for j in range(2*M+1)]
grid=[]
for K in [100,1000,10000,100000]:
    h=pi/K
    def snapped(a,t,i):
        steps=round(a/h)
        return t-a+steps*h,cos(h)**abs(steps)
    I=chain(regular(round(1/sqrt(h))),snapped)
    grid.append(round(I/sqrt(h),6))
    assert .1<I/sqrt(h)<5
print('I/sqrt(h) on duration grids',*grid)
pert=[]
for j in [2,3,4,5,6,7,8,9]:
    delta=10.**(-j)
    k=round(delta**(-2/3))
    def shifted(a,t,i):
        # Positive-duration perturbations with either sign chosen by the adversary.
        if abs(a)<1e-10:
            return t,1.
        b=a/k+(-1)**i*delta
        assert a*b>=0
        return t-a+k*b,vis(k*b,k)
    I=chain(regular(round(delta**(-1/3))),shifted)
    pert.append(round(I/delta**(1/3),6))
    assert .1<I/delta**(1/3)<10
print('I/delta^(1/3), one perturbation rule',*pert)
print('All assertions passed')
opt=[]
for K in [100,1000,10000,100000,1000000]:
    h=pi/K
    I=chain(regular(round(pi/(2*sqrt(L*h)))),snapped)
    opt.append(round(I/sqrt(h),7))
assert abs(opt[-1]-pi*sqrt(L)/2)<.0001
print('Grid optimized limit',round(pi*sqrt(L)/2,7),'observed',*opt)
m=3
n=32
ts=regular(m)
r=vis(pi/3,n)
I=3-cos(pi/6)*(2*r+r*r)
assert I<.5
assert abs(I-chain(ts,lambda a,t,i:(t,vis(a,n))))<1e-12
rr=[vis(theta(t,i),n) for i,t in enumerate(ts)]
weights=[d(pi/6,rr[i]*rr[i+1]) for i in range(6)]
for i in range(6):
    for j in (1,3,5):
        sub=sum(weights[(i+k)%6] for k in range(j))
        assert sub<=d(pi*j/6,rr[i]*rr[(i+j)%6])+1e-12
print('m=3 n=32 exact menu, r, I, p, guessing bound',*[round(a,9) for a in (r,I,1-I,(1+I)/2)])
