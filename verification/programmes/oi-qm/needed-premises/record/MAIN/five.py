# own check of the five-act means with density matrices and projectors (complex numbers), A's answers included; and brute check of the bound for +-1 worlds
import numpy as np, itertools as I
X=np.diag([1.,-1]);P=np.array([[0,1.],[1,0]]);E=np.eye(2)
def op(w):
    m=np.ones((1,1))
    for c in w: m=np.kron(m,{'X':X,'P':P,'.':E}[c])
    return m
def run(last):
    r={}
    for a in I.product((1,-1),repeat=3):
        rho=np.ones((1,1))
        for s in a: rho=np.kron(rho,(E+s*(X+P)/2**.5)/2)
        for z in I.product((1,-1),repeat=5):
            v=rho/8
            for w,s in zip(['.XX','X.P','..X','PP.',last],z): Q=(np.eye(8)+s*op(w))/2; v=Q @ v@Q
            r[a+z]=np.trace(v)
    return r
A,B=run('.P.'),run('XX.')
m=lambda r,ix:sum(p*np.prod([k[i] for i in ix]) for k,p in r.items())
q=[m(A,(0,2,5,6,7)),m(A,(0,1,2,4,7)),m(B,(0,2,3,7)),m(B,(0,1,2,3,4,5,6,7))]
print('means',np.round(q,6),'sum with signs',q[0]+q[1]+q[2]-q[3],'needs start mean',(q[0]+q[1]+q[2]-q[3])/2)
best=max(n3*n4*u*M+n2*u*N+n1*v*M-n1*n2*n3*n4*v*N for n1,n2,n3,n4,u,v,M,N in I.product((1,-1),repeat=8)); print('best with everything known',best)
print('B best single question about a:',2**-.5,' alike halves need',((2+2**.5)/4)**.5)
