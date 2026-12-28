"""Finite Jordan-generation, parity and one-bit history controls. SymPy 1.14.0."""
import json
from sympy import Matrix, I, eye, zeros, trace, Rational, kronecker_product


def rank(d,phase):
    v=[eye(d)[:,j] for j in range(d)]
    rays=[v[0],v[0]+v[1],v[0]+phase*v[1]+(v[2] if d>2 else zeros(d,1))]
    rays.extend(v[0]+x for x in v[3:])
    # Omitting nonzero real scalings of projectors and products is harmless.
    basis=[]
    pivots={}
    def add(m):
        a=[m[i,i] for i in range(d)]
        for i in range(d):
            for j in range(i):
                a+=list(m[i,j].expand().as_real_imag())
        for k in range(len(a)):
            if a[k]==0:
                continue
            if k not in pivots:
                pivots[k]=[x/a[k] for x in a]
                basis.append(m)
                return
            a=[x-a[k]*y for x,y in zip(a,pivots[k])]
    for x in [eye(d)]+[r*r.H for r in rays]:
        add(x)
    i=0
    while i<len(basis) and len(basis)<d*d:
        a=basis[i]
        for b in basis[:i+1]:
            add(a*b+b*a)
        i+=1
    return len(basis)


def check():
    ranks=[(rank(d,I),rank(d,1)) for d in range(2,6)]
    assert ranks==[(d*d,d*(d+1)//2) for d in range(2,6)]
    z=Matrix.diag(1,-1)
    x=Matrix([[0,1],[1,0]])
    xx=kronecker_product(x,x)
    zz=kronecker_product(z,z)
    accept=(eye(4)+xx)/2
    rho=Matrix.ones(4)/4
    for sign in [1,-1]:
        p=(eye(4)+sign*zz)/2
        out=p*rho*p
        dephased=Matrix.diag(*out.diagonal())
        phase=kronecker_product(z,eye(2))
        assert trace(out)==trace(dephased)==Rational(1,2)
        assert [2*trace(accept*s) for s in (out,dephased,phase*out*phase)]==[1,Rational(1,2),0]
    plus=Matrix.ones(2)/2
    def score(a,b):
        return trace(plus*z**a*z**b*plus*z**b*z**a)
    assert sum(score(a,a) for a in range(2))/2==1
    assert sum(score(a,b) for a in range(2) for b in range(2))/4==Rational(1,2)
    return dict(ranks=ranks,parity=['1','1/2','0'],memory=['1','1/2'])


if __name__=='__main__':
    print(json.dumps(check(),sort_keys=True))
