#!/usr/bin/env python3
"""Small exact controls using the standard library, with explicitly labelled float diagnostics."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, cos, sin, sqrt, exp, log, log2, fsum, prod
from cmath import exp as cexp
from time import process_time
start = process_time()

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def phase(a):
    return 1 - 2*(a.bit_count() % 2)

def cone_control():
    for d in (2,3,4,8,16,32):
        # The axial direction is proportional to all ones.
        y = [[int(i==j) for i in range(d)] for j in range(d)]
        x = [[1-c for c in row] for row in y]
        assert all(dot(x[i],y[i])==0 for i in range(d))
        assert all(dot(a,b)==int(i==j) for i,a in enumerate(y) for j,b in enumerate(y))
        r = F(sum(x[0])**2, d*dot(x[0],x[0]))
        assert r==F(d-1,d)
        for j in range(d):
            x[j][j]=F(1,10)
            s = F(sum(x[j])**2, d*dot(x[j],x[j]))
            assert s>r
            b = ((1-s)/s + F(1,d-1))/2
            assert 1 - (d-1)*b>0
            # For W=vv* - b(I-vv*), largest Rayleigh value on x[j]^perp.
            assert (1+b)*(1-s) - b<0
        assert all(F(sum(a)**2, d*dot(a,a))==s for a in x)
        print("cone, exact",d,"boundary",r,"inside",s,"witness b",b)

def sampler_control():
    d=4
    psi=[F(3,5),F(4,5),F(0),F(0)]
    rows = [([F(i==j) for i in range(d)], F(3,5)) for j in range(d)]
    rows += [([F(phase(i&j),2) for i in range(d)],F(4,5)) for j in range(d)]
    for i in range(d):
        for j in range(d):
            assert sum(w*w*a[i]*a[j] for a,w in rows)==int(i==j)
    p=[(w*dot(a,psi))**2 for a,w in rows]
    assert sum(p)==1 and 0 in p
    L=[F(0)]*len(p)
    C=L[:]
    print("sampler, exact target",*[str(u) for u in p])
    for j in range(1,13):
        eps=F(1,2**(j+2))
        delta=F(1,2**j)
        approx = psi[:]
        approx[3]=eps*(-1)**j
        L = [max(u,(w*max(F(0),abs(dot(a,approx))-eps))**2)
             for (a,w),u in zip(rows,L)]
        assert sum(L)>=1-delta
        assert all(c<=u<=v for c,u,v in zip(C,L,p))
        remaining=delta
        for i in range(len(p)):
            eaten=min(remaining,L[i]-C[i])
            C[i]+=eaten
            remaining-=eaten
        assert remaining==0
        assert all(c<=u<=v for c,u,v in zip(C,L,p))
        assert sum(p)-sum(C)==delta
    print("sampler, exact depth", j, "remaining",delta)

def orthogonality_control():
    for d in (4,8,16,32,64,128):
        q=d//4
        for r in range(1,2*q+1):
            assert comb(r-1,q-1)%2==int(r in (q,2*q))
        print("binary exact",d,"slice",comb(d-1,2*q-1),"certificate",sum(comb(d-1,j) for j in range(q)))
    d=8
    z=[1+sum(1<<j for j in s) for s in combinations(range(1,d),d//2-1)]
    assert len(z)==35
    # Rank over F2 of the full indicator matrix.
    rows = [sum((comb((a&b).bit_count()-1,1)%2)<<j for j,b in enumerate(z)) for a in z]
    assert all((row>>j)&1 for j,row in enumerate(rows))
    assert all((i==j or (a^b).bit_count()==d//2)==bool((rows[i]>>j)&1)
               for i,a in enumerate(z) for j,b in enumerate(z))
    piv={}
    for r in rows:
        while r:
            k=r.bit_length()-1
            if k not in piv:
                piv[k]=r
                break
            r^=piv[k]
    assert len(piv)<=8
    def extend(choices):
        best=0
        while choices:
            k=choices.bit_length()-1
            choices^=1<<k
            best=max(best,1+extend(choices & ~rows[k]))
        return best
    alpha=extend((1<<len(rows))-1)
    assert alpha<=len(piv)
    print("d=8 exact rank",len(piv),"independence number",alpha)

def walsh_masks(d):
    return [sum((phase(i&j)<0)<<i for i in range(d)) for j in range(d)]

def walsh_control():
    for d in (4,8,16):
        # x xor y is uniform, for every x. Group by this xor.
        masks=walsh_masks(d)
        wt=[d-2*y.bit_count() for y in range(1<<d)]
        assert all(sum(wt[a^z]**2 for z in masks)==d*d for a in range(1<<d))
        print("Walsh exact d", d, "row sums",1<<d)
        u=2/sqrt(d)
        exactmass=[comb(d,j)*(d-2*j)**2 for j in range(d+1)]
        assert sum(exactmass)==(1<<d)*d
        moment=fsum(m*cos(u*(d-2*j)) for j,m in enumerate(exactmass))/((1<<d)*d)
        formula=cos(u)**d-(d-1)*sin(u)**2*cos(u)**(d-2)
        assert abs(formula-moment)<1e-12
        value=fsum(wt[a^z]**2*cos(u*wt[a^z]) for a in range(1<<d) for z in masks)/(d*d*(1<<d))
        assert abs(value-formula)<1e-12
        print("Walsh float d",d,"moment",formula,"gap",-formula-exp(-2))

def concentration_control():
    d=8
    ylist=range(1<<d)
    V = [[1-2*((a>>i)&1) for i in range(d)] for a in ylist]
    masks=walsh_masks(d)
    for label,p in (("two fixed",[a for a in ylist if not a&3]),
                    ("even",[a for a in ylist if phase(a)==1]),
                    ("four tied",[a for a in ylist if (a&15) in (0,15)])):
        mu = [F(sum(V[x][i] for x in p),len(p)) for i in range(d)]
        Z=[[int(a-m) for a,m in zip(V[x],mu)] for x in p]
        assert all(int(a-m)==a-m for x in p for a,m in zip(V[x],mu))
        lam = max(sum(abs(F(sum(v[i]*v[j] for v in Z),len(p))) for j in range(d)) for i in range(d))
        for t in (0.1,0.6,2.0):
            phi=[sum(cexp(1j*t*dot(x,y)/sqrt(d)) for x in Z)/len(p) for y in V]
            c=sum(phi)/len(phi)
            assert abs(c.imag)<1e-12
            b=exp(-t*t/2)
            assert -1e-12<=c.real<=b+(1-b)*(float(dot(mu,mu))/d+2*sqrt(float(lam)/d))+1e-12
            B=2*t*sqrt(float(lam)/d)+2*t*t/sqrt(d)
            rmax=0
            for f in ([a.real for a in phi],[a.imag for a in phi]):
                m=fsum(f)/len(f)
                gmax=max(sum((f[y]-f[y^(1<<i)])**2 for i in range(d)) for y in ylist)
                assert gmax<=B*B+1e-10
                rmax=max(rmax,gmax/(B*B))
                sel=fsum(max(abs(f[y^a]-m) for a in masks) for y in ylist)/len(f)
                assert sel<=B*sqrt(log(2*d))+1e-12
                for u in (0.1,1,5,10):
                    lhs=log(fsum(exp(u*(a-m)) for a in f)/len(f))
                    assert lhs<=(u*B/2)**2+1e-10
            print("posterior float",label,"t",t,"lambda bound",lam,"grad^2/B^2 max",rmax)

def coefficients():
    t=2
    b=exp(-2)
    for n in (3,8,16,32,48,64,80,100):
        d=1<<n
        k=1<<(n//2)
        h=sqrt(1/k+1/(4*d))
        u=t/sqrt(d)
        # E[-cos] computed stably via log(cos u) = log1p(-2 sin^2(u/2)).
        from math import log1p
        q=(d*sin(u)**2-1)*exp((d-2)*log1p(-2*sin(u/2)**2))
        loss=2*(1-b)*h+4*(t*h+t*t/sqrt(d))*sqrt(log(2*d))
        bound=(q-b-0.2-loss)/(2*log(2)*(1-b))-k*log2(2*sqrt(d)+2)/d
        print("single float",n,"q",q,"loss",loss,"bits/d raw",bound)
        if n==64:
            assert bound>0.04
    print("limiting bits/d, delta=.1",(2*b-.2)/(2*log(2)*(1-b)))

if __name__=="__main__":
    cone_control()
    sampler_control()
    orthogonality_control()
    walsh_control()
    concentration_control()
    coefficients()
    print("CPU check.py process seconds after imports",process_time()-start)
