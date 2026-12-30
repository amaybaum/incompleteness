"""Run python3 -IB cost.py. Finite checks only, using the standard library."""
from math import pi, cos, sin, sqrt, exp
from random import Random

rng = Random(213104)
x, y, z = (1.,0.,0.), (0.,1.,0.), (0.,0.,1.)
basis, signs = (x,y,z), (-1,1)
def dot(a,b): return sum(i*j for i,j in zip(a,b))
def lin(c,a,d,b): return tuple(c*i+d*j for i,j in zip(a,b))
def norm(a): return sqrt(dot(a,a))
def unit(a): return tuple(i/norm(a) for i in a)
def draw(): return unit(tuple(rng.gauss(0,1) for _ in x))
def close(a,b): assert abs(a-b) < 3e-12, (a,b)
def perturb(a): return unit(lin(1,a,.0098,draw()))

# Direct finite TV for conditionally independent circular meters.
for n in (4,16,64,256):
    t = [2*pi*i/n for i in range(n)]
    R = sum(abs(cos(a-pi/n)) for a in t)/n
    D = sum(abs(cos(a+b-pi/n)) for a in t for b in t)/(2*n*n)
    close(R, 2/(n*sin(pi/n)))
    close(D, R/2)
    print(f'circle {n:3}: R={R:.7f}  D={D:.7f}  D/R^2={D/R**2:.7f}')

def check_band(a,b,cap):
    A,B=norm(a),norm(b)
    d=A*B
    lo,hi=(dot(a,b)-d)/2,(dot(a,b)+d)/2
    L,U=norm(lin(1,a,1,b))-1,1-norm(lin(1,a,-1,b))
    assert L-U <= 2*cap+1e-12
    e=max(0,(d-2*cap)/4,(L-lo-2*cap)/2,(hi-U-2*cap)/2)
    m=max(L-cap,min(U+cap,dot(a,b)/2))
    # Include extremizers of the product and of both positivity bounds.
    H=list(basis)+[draw() for _ in range(5)]
    for s in signs:
        for u in (lin(B,a,s*A,b),lin(1,a,s,b)):
            if norm(u)>1e-12: H.append(unit(u))
    if norm(lin(a[1],x,-a[0],y))>1e-12:
        H.append(unit(lin(a[1],x,-a[0],y)))
    vals=[]
    for h in H:
        X,Y=dot(a,h),dot(b,h)
        q=X*Y
        w=max(m-cap,min(m+cap,q))
        l,r=abs(X+Y)-1,1-abs(X-Y)
        assert l-1e-12 <= w <= r+1e-12
        vals.append((q,w,l,r))
    close(max(abs(w-q)/2 for q,w,_,_ in vals),e)
    assert max(v[1] for v in vals)-min(v[1] for v in vals)<=2*cap+1e-12
    # Independent feasibility check from the individual finite intervals.
    def feasible(t):
        return (max(max(l,q-2*t) for q,_,l,_ in vals) <=
                min(min(r,q+2*t) for q,_,_,r in vals)+2*cap+1e-12)
    assert feasible(e) and (e<1e-8 or not feasible(e-1e-8))
    return e

quarter=(.5,0.,0.)
close(check_band(quarter,quarter,0),1/16)
close(check_band(x,x,0),.5)
close(check_band(x,lin(-1,x,0,y),0),.5)
close(check_band(x,y,sqrt(2)-1),(.5-(sqrt(2)-1))/2)
close(check_band(x,(0,0,0),0),0)
for _ in range(256):
    a,b=lin(rng.random(),draw(),0,x),lin(rng.random(),draw(),0,x)
    lower=max(0,(norm(lin(1,a,1,b))+norm(lin(1,a,-1,b))-2)/2)
    for cap in (lower,lower+rng.random()/2):
        check_band(a,b,cap)
print('band feasibility and attainment: 5 boundary and 512 seeded cases passed')

pairs=[]
for s in signs:
    for t in (x,y,(-1,0,0),(0,-1,0)):
        X,Y=lin(.5+s/sqrt(8),z,.5,t),lin(.5-s/sqrt(8),z,.5,t)
        assert max(norm(X),norm(Y)) < 1
        pairs.append((X,Y))
for i in range(3):
    for j in range(3):
        close(sum(X[i]*Y[j] for X,Y in pairs)/8,(i==j)/8)
        close(sum(X[i]*X[j] for X,Y in pairs)/8,(i==j)/8+z[i]*z[j]/4)
print(f'8 hidden pairs: max norm={max(norm(X) for X,Y in pairs):.7f}, XY and XX moments passed')

# A delayed third sign changes parity while keeping all proper projections.
lam=1-sqrt(3)/2
def triple(h):
    return {(i,j,l):(1+(i*h[0]+j*h[1]+i*j*h[2])/2+i*j*l*lam*(2*h[2]**2-1))/8
            for i in signs for j in signs for l in signs}
def segment(n): return {k:(v+triple(lin(-1,n,0,n))[k])/2 for k,v in triple(n).items()}
for h in [unit((i,j,k)) for i in signs for j in signs for k in signs]+[draw() for _ in range(128)]:
    p=triple(h)
    assert min(p.values()) > -1e-12
    close(sum(p.values()),1)
    for idx in range(3):
        for key in p:
            other=list(key)
            other[idx]*=-1
            target=sum((1+(i*h[0]+j*h[1]+i*j*h[2])/2)/8 for i,j,l in (key,other))
            close(p[key]+p[tuple(other)],target)
P,Q=segment(x),segment(z)
close(sum(abs(P[k]-Q[k]) for k in P)/2,lam)
print(f'delayed sign: all proper projections passed, D={lam:.7f}')

# Two-qubit conditional comparison. Use 4x4 matrices, no rotation rule.
def rho(h):
    a,b,c=h
    return (((1+c)/2,(a-1j*b)/2),((a+1j*b)/2,(1-c)/2))
J=range(4)
def matrix(f): return [[f(i,j) for j in J] for i in J]
def kron(A,B): return matrix(lambda i,j:A[i//2][j//2]*B[i%2][j%2])
def phase(P): return matrix(lambda i,j:P[i][j] if (i-j)%2==0 else 0)
def contact(P,a):
    c,s,p=cos(a),sin(a),(0,2,1,3)
    return matrix(lambda i,j:c*c*P[i][j]+s*s*P[p[i]][p[j]]
                  +1j*c*s*(P[i][p[j]]-P[p[i]][j]))
def reset(P):
    T=range(2)
    A=[[sum(P[2*i+k][2*j+k] for k in T) for j in T] for i in T]
    B=[[sum(P[2*k+i][2*k+j] for k in T) for j in T] for i in T]
    return kron(A,B)
def read(P,b):
    B=rho(b)
    return 2*sum(P[i][j]*B[j%2][i%2] for i in J for j in J if i//2==j//2).real-1
def trial(n,k,b,a,g):
    out=[0.,0.,0.]
    for sign in signs:
        initial=kron(rho(lin(sign,n,0,x)),rho(k))
        first=contact(initial,a)
        alt=contact(phase(initial),a)
        if k==z: assert first==alt
        for j,P in enumerate((first,phase(alt),reset(first))):
            out[j]+=read(contact(P,g),b)/2
    t=(1+cos(2*a)*cos(2*g))/2
    pred=[cos(a+g)**2*dot(b,k), t*k[2]*b[2],
          t*dot(b,k)-sin(2*a)*sin(2*g)*(dot(b,k)-dot(b,n)*dot(n,k))/4]
    for u,v in zip(out,pred): close(u,v)
    return out
for axis,ideal in [(x,(0,.5,.25)),(z,(0,.5,.5))]:
    result=trial(axis,z,z,pi/4,pi/4)
    for u,v in zip(result,ideal): close(u,v)
    worst=0.
    for _ in range(256):
        n,b=perturb(axis),perturb(z)
        k=lin(.995,perturb(z),.005,z) if rng.randrange(2) else lin(.99,z,0,z)
        assert norm(lin(1,k,-1,z))<=.0100001 and norm(k)<=1+1e-12
        a,g=[pi/4+rng.uniform(-.02,.02) for _ in range(2)]
        out=trial(n,k,b,a,g)
        worst=max(worst,max(abs(u-v) for u,v in zip(out,ideal)))
    assert worst < .015
    print(f'segment {"x" if axis==x else "z"}: means={[round(abs(t),6) for t in result]}, sampled max drift={worst:.7f}')
tail=4*exp(-16384*.03**2/2)
assert tail < .0026 and .025+.03 < 1/16
print(f'two scores: failure bound {tail:.8f}')

# Additional endpoint and projected-channel checks from the PRE.md addendum.
zero=(0,0,0)
def cross(a,b): return tuple(a[i-2]*b[i-1]-a[i-1]*b[i-2] for i in range(3))
def moment(P,a,b):
    A,B=rho(a),rho(b)
    H=kron([[2*A[i][j]-(i==j) for j in range(2)] for i in range(2)],
           [[2*B[i][j]-(i==j) for j in range(2)] for i in range(2)])
    return sum(P[i][j]*H[j][i] for i in J for j in J).real
for iteration in range(128):
    h,n,a,b=(draw() for _ in range(4))
    r=(0,1,rng.random())[iteration%3]
    k=lin(r,n,0,n)
    angle=rng.uniform(-pi/2,pi/2)
    p,q,d=cos(angle)**2,sin(angle)**2,sin(2*angle)
    P=kron(rho(h),rho(zero))
    G=contact(kron(rho(h),rho(n)),angle)
    for sign in signs:
        F=contact(P,sign*angle)
        E=matrix(lambda i,j:r*G[i][j]+(1-r)*F[i][j])
        w=lin(p-q,cross(h,k),d,lin(1,h,-1,k))
        w=lin(1,w,(sign-1)*d*(1-r),h)
        close(moment(E,a,b),(dot(a,h)*dot(b,k)+dot(a,k)*dot(b,h)+dot(w,cross(a,b)))/2)
    t=-1+1e-5
    outside=abs(d)*(1-r)+.03
    assert 1+(p+q*r)*t < sqrt((q+p*r+r*t)**2+outside**2*(1-t*t)/4)
    perm=(0,2,1,3)
    def mixture(i,j):
        s,t=perm[i],perm[j]
        R=(P[i][j]+P[s][t])/2
        C=(P[i][j]+P[s][j]+P[i][t]+P[s][t])/3
        B=((i==j)+(i==t))/6
        return (20*R+9*C+3*B)/32
    M=matrix(mixture)
    close(read(M,b),dot(h,b)/2)
    close(moment(M,a,b),dot(a,b)/8)
print('128 seeded comparisons: both skew endpoints, grazing exclusion and projected mixture passed')
