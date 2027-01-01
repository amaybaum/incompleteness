from extended import *
reads=[(-4,430),(-4,626),(26,716),(-4,848)]
def values(R,T):
    return [read(R,T,u,k) for u,k in reads]
def side(r,lo=-12,hi=40): return {w:z for w,z in r.items() if lo<=w<=hi}
def first(it): return next(it,None)
A={s:run(*s,4,2,end=3000) for s in L}
for (T,m),R in A.items():
    Y=run(T,m,4,2,load=False,end=2002)
    Z=run(T,m,4,2,source=False,end=2002)
    E=run(T,m,4,2,load=False,source=False,end=2002)
    print('Tm',T,m,'end',max(R),'reads',values(R,T),'no load',values(Y,T),'no sender',max(Z),values(Z,T),'neither',values(E,T))
    for omit in range(3):
        N=run(T,m,4,2,omit=omit,end=1850)
        print(' omit',omit,'end',max(N),'reads',values(N,T),'first diff',first(t-T-900 for t in R if t in N and near(R[t],0)!=near(N[t],0)))
    print('first nonlinear change',first((t-T-900,add(R[t],{i:-z for i,z in add(Y[t],mirror(t,4,2)).items()})) for t in R if t in Y and R[t]!=add(Y[t],mirror(t,4,2))))
    print('first diff u>=0',first(t-T-900 for t in R if near(R[t],0)!=near(A[T,1-m][t],0)))
    print('last active in load',max(t-T-900 for t in R if t<=2001 and near(R[t])!=near(mirror(t,4,2))),'idle?',idle(R,2000,4,2))
    print('first echo',first(t-T for t in R if t>=741 and side(R[t])!=dev(t)))
    print('t2k',R[2000],R[2001])
    assert all(R[t]==add(Y[t],mirror(t,4,2)) for t in range(-41,742))
    assert all(R[t]==add(out(t,T,m),dev(t),mirror(t,4,2)) for t in (740,741))
    assert values(R,T)==[3,3+m,3+m,3+m]
