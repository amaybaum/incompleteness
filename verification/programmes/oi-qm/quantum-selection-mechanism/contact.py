"""Deterministic algebra controls. Run python3 contact.py. Standard library only."""
from math import cos, sin, pi, sqrt, exp
from itertools import product
from cmath import exp as cexp

def close(x, y=0, tol=2e-12):
    if abs(x-y)>tol:
        raise AssertionError((x,y,tol))

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def length(x):
    return sqrt(dot(x,x))

def unit(x):
    return [t/length(x) for t in x]

def outer(a,b):
    return [x*y for x in a for y in b]

def minus(a,b):
    return [x-y for x,y in zip(a,b)]

def alternating_form(d):
    # Octonionic orientation. The overall minus sign matches the swap convention.
    triples = ['123'] if d==3 else '123 145 176 246 257 347 365'.split()
    F = [[0]*(d*d) for _ in range(d)]
    for s in triples:
        i,j,k=[int(t)-1 for t in s]
        for a,b,c in [(i,j,k),(j,k,i),(k,i,j)]:
            F[a][b*d+c]=-1
            F[a][c*d+b]=1
    return F

def control(d):
    D=range(d)
    basis=[[int(i==j) for j in D] for i in D]
    F=alternating_form(d)
    def C(T):
        return [dot(row,T) for row in F]
    def adj(v):
        return [dot(row,v) for row in zip(*F)]
    def G(s):
        a,b,T=s[:d],s[d:2*d],s[2*d:]
        c=C(T)
        return c+[-x for x in c]+adj(minus(b,a))
    def evolve(s,t):
        y=s[:]
        step=s
        for k in range(1,26):
            step=[q*t/k for q in G(step)]
            y=[u+v for u,v in zip(y,step)]
        return y
    for i,j in product(D,repeat=2):
        close(dot(F[i],F[j]),(d-1)*(i==j))
    # Checking a basis and all pairwise sums also checks the mixed coefficients
    # in the quadratic identity by polarization.
    tests=basis+[[x+y for x,y in zip(a,b)] for a in basis for b in basis]
    for a in tests:
        for v in basis:
            twice=C(outer(C(outer(v,a)),a))
            for k in D:
                close(twice[k],dot(a,v)*a[k]-dot(a,a)*v[k])
    a,b=basis[:2]
    s=a+b+outer(a,b)
    dd=G(G(s))
    alpha=-dot(a,dd[:d])
    beta=[dd[d+j]-sum(a[i]*dd[2*d+i*d+j] for i in D) for j in D]
    u=[-q/length(beta) for q in beta]
    def prob(z):
        return (1-dot(a,z[:d])+dot(u,z[d:2*d])-dot(outer(a,u),z[2*d:]))/4
    ddmin=(alpha-length(beta))/4
    close(prob(s),0)
    close(ddmin,0 if d==3 else (6-sqrt(52))/4)
    p=prob(evolve(s,0.02))
    if d==3:
        if p< -1e-14:
            raise AssertionError(p)
    elif p>=-0.00005:
        raise AssertionError(p)
    print(f'd={d}  gram={d-1}I  tangent_square=pass  min_p_second={ddmin:.9f}  p(.02)={abs(p) if abs(p)<1e-13 else p:.9f}')
    return evolve

def compare_swap(evolve):
    I=[[1,0],[0,1]]
    xyz=[[[0,1],[1,0]],[[0,-1j],[1j,0]],[[1,0],[0,-1]]]
    def moments(psi):
        def avg(A,B):
            z=sum(psi[2*i+j].conjugate()*A[i][k]*B[j][l]*psi[2*k+l]
                  for i,j,k,l in product(range(2),repeat=4))
            close(z.imag)
            return z.real
        return [avg(A,I) for A in xyz]+[avg(I,A) for A in xyz]+[avg(A,B) for A in xyz for B in xyz]
    def ket(t,u):
        return [cos(t),cexp(1j*u)*sin(t)]
    for t in (0.011,0.2,0.55):
        psi=outer(ket(0.3,-0.4),ket(0.8,0.7))
        sw=[psi[i] for i in (0,2,1,3)]
        after=[cos(t)*z-1j*sin(t)*w for z,w in zip(psi,sw)]
        for x,y in zip(moments(after),evolve(moments(psi),t)):
            close(x,y)
    print('real generator vs swap  15 moments x 3 times  pass')

def pulse(v,i,j,t):
    # One excitation. S_ij acts as a transposition, including identity elsewhere.
    i,j=i-1,j-1
    w=v[:]
    w[i],w[j]=v[j],v[i]
    return [cos(t)*x-1j*sin(t)*y for x,y in zip(v,w)]

def density(v):
    return outer(v,[x.conjugate() for x in v])

def alternatives():
    # Exact Poisson swap mixture at t=pi/2, contrast magnitude.
    mu=.1*pi/2
    prob=exp(-mu)
    contrast=0
    for k in range(30):
        contrast+=(-1)**(k+1)*prob
        prob*=mu/(k+1)
    close(contrast,-exp(-.1*pi))
    points=[(1,(-1)**a,(-1)**b) for a,b in product([0,1],repeat=2)]
    for col in zip(*points):
        close(dot(col,[1,-1,-1,1]))
    sq=sum((1+(-1)**bit*p[i+1])/2 for p,bits in zip(points,product([0,1],repeat=2)) for i,bit in enumerate(bits))/8
    close(sq,1)
    # All deterministic maps of four words to up to four classical labels.
    best=0
    for record in product(range(4),repeat=4):
        if sorted([record[0],record[3]])!=sorted([record[1],record[2]]):
            continue
        score=0
        for label in set(record):
            idx=[i for i,r in enumerate(record) if r==label]
            for j in (0,1):
                n=sum((i>>j)&1 for i in idx)
                score+=max(n,len(idx)-n)
        best=max(best,score/8)
    close(best,.75)
    print(f'noisy_contrast={contrast:.9f}  square={sq:.6f}  classical_deterministic={best:.6f}')


def two_slots():
    delta=[0j]*4
    scores=[]
    for (a,b),k in zip(product([0,1],repeat=2),[1,7,3,5]):
        v=pulse([1,0],1,2,k*pi/8)
        delta=[z+(-1)**(a+b)*q/2 for z,q in zip(delta,density(v))]
        scores.extend([abs(v[a])**2,abs(pulse(v,1,2,3*pi/4)[b])**2])
    for x in delta:
        close(x)
    for x in scores:
        close(x,(1+1/sqrt(2))/2)
    print(f'two slots  parity=pass  scores={len(scores)}  min={min(scores):.9f}  max={max(scores):.9f}')


if __name__=='__main__':
    compare_swap(control(3))
    control(7)
    alternatives()
    two_slots()
