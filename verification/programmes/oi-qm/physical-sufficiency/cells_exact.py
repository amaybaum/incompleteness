"""Exact 64 cells per design. Run with --csv to write all probabilities to stdout."""
from itertools import product
import csv
import sys
from sympy import Matrix, sqrt, eye, trace, expand, diag, S, simplify

unit = eye(2)
a,b = unit[:,0],unit[:,1]
paulis = [diag(1,-1),Matrix([[0,1],[1,0]])]


def observable(v):
    return v[0]*paulis[0]+v[1]*paulis[1]


def run(example):
    if example==1:
        eta=sqrt(3)/2
        axes=[(sqrt(5)*u+v)/sqrt(6) for u,v in [(a,b),(b,a)]]
        finals=[(9*u+sqrt(5)*v)/sqrt(86) for u,v in [(a,b),(b,a)]]
        states=[a+b,a-b,-a+b,-a-b]
        states=[v/sqrt(2) for v in states]
        expected=S.Half+sqrt(5)/8,S.Half+sqrt(43)/24
    else:
        eta=2*sqrt(2)/3
        axes=[(3*a+s*b)/sqrt(10) for s in [1,-1]]
        finals=[(7*a+s*3*b)/sqrt(58) for s in [1,-1]]
        states=[a,b,-b,-a]
        expected=S.Half+2/(3*sqrt(5)),S.Half+sqrt(58)/30
    assert all(expand(v.dot(v))==1 for v in states+axes+finals)
    ks={}
    q=sqrt(1-eta**2)
    for y,n in enumerate(axes):
        for i in [1,-1]:
            e=(unit+i*eta*observable(n))/2
            d=sqrt(e.det())
            # Cayley-Hamilton positive root of a 2 by 2 matrix
            k=(e+d*unit)/sqrt(trace(e)+2*d)
            assert (k*k-e).applyfunc(simplify)==unit*0
            ks[y,i]=k
    first=matched=crossed=0
    rows=[]
    for x,y,z in product(range(4),range(2),range(2)):
        r,n,f=states[x],axes[y],finals[z]
        rho=(unit+observable(r))/2
        d=q*r+(1-q)*n*n.dot(r)
        total=0
        for i,j in product([1,-1],repeat=2):
            final=(unit+j*observable(f))/2
            k=ks[y,i]
            p=expand(trace(final*k*rho*k.T))
            other=expand((1+i*eta*n.dot(r)+j*f.dot(d+i*eta*n))/4)
            assert simplify(p-other)==0
            p=other
            assert p.is_positive or p==0
            rows.append([example,format(x,'02b'),y,z,i,j,p])
            total+=p
            if i==(-1)**int(format(x,'02b')[y]):
                first+=p/16
            if j==(-1)**int(format(x,'02b')[z]):
                if y==z:
                    matched+=p/8
                else:
                    crossed+=p/8
        assert expand(total)==1
    first,matched,crossed=map(simplify,[first,matched,crossed])
    second=simplify((matched+crossed)/2)
    old=S.Half+(1+q)/(4*sqrt(2))
    upper=sqrt(1-(sqrt(2)*(4*second-2)-1)**2)
    assert (first,second)==expected
    assert (first-3*S.One/4).is_positive and (second-3*S.One/4).is_positive
    assert (second-old).is_positive and (eta-upper).is_positive
    assert len(rows)==64 and simplify((4*first-2)**2-2*eta**2)<=0
    return rows,[first,matched,crossed,second,old,eta,upper]


if __name__=='__main__':
    tables='--csv' in sys.argv
    if tables:
        writer=csv.writer(sys.stdout,lineterminator='\n')
        writer.writerow(['case','bits','y','z','first_sign','final_sign','probability'])
    for i in [1,2]:
        rows,scores=run(i)
        if tables:
            writer.writerows(rows)
        else:
            print('case',i,'cells',len(rows),'W_B, matched, crossed, W_C, B4, eta, B5')
            print(*scores,sep=' | ')
            print(*(str(v.evalf(12)) for v in scores))
