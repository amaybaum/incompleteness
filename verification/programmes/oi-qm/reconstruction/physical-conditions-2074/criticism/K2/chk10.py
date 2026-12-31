import numpy as np, itertools
I=np.eye(2)+0j;X=np.array([[0,1],[1,0j]]);Z=np.diag([1+0j,-1]);Y=np.array([[0,-1j],[1j,0]]);s={'1':I,'x':X,'z':Z,'y':Y}
K=lambda a,b,c:np.kron(np.kron(s[a],s[b]),s[c])       # order 1,3,2
yy13=K('y','y','1');yy32=K('1','y','y');E=np.eye(8)
def rnd(z1,z3,z2):  # prepare z+ on all, contacts exp(-i pi/4 YY) with Y=sigma_y z
    f=np.cos(np.pi/4)*E-1j*np.sin(np.pi/4)*z1*z3*yy13; g=np.cos(np.pi/4)*E-1j*np.sin(np.pi/4)*z3*z2*yy32
    p=np.zeros(8,complex);p[0]=1;return g@f@p
def P(psi,ops): # joint prob of plane readings ops=[(M1,r1),(M3,r3),(M2,r2)]
    A=[(I+r*M)/2 if M is not None else I for M,r in ops];v=np.kron(np.kron(A[0],A[1]),A[2])@psi;return np.vdot(v,v).real
zs=list(itertools.product((1,-1),repeat=4)) # z1,z2,z3,z4
def block(w,r,spare):
    M=np.zeros((2,2));n=0
    for z,q in zip(zs,w):
        psi=rnd(z[0],z[spare],z[1])
        n+=q*P(psi,[(None,1),(Z,r),(None,1)])
        for i,a in enumerate((X,Z)):
            for j,b in enumerate((X,Z)):
                M[i,j]+=q*sum(u*v*P(psi,[(a,u),(Z,r),(b,v)]) for u in(1,-1) for v in(1,-1))
    return M/n
ch=lambda M:2*np.hypot(*np.linalg.svd(M)[1])
un=[1/16]*16
print("round 1, given r3=+: block",block(un,1,2).round(4).tolist(),"CHSH",ch(block(un,1,2)))
for r3,r1,r2 in itertools.product((1,-1),repeat=3):
    w=np.array([P(rnd(z[0],z[2],z[1]),[(X,r1),(Z,r3),(X,r2)])/16 for z in zs]);p=w.sum()
    if p<1e-12: print((r3,r1,r2),"never");continue
    w/=p;b=block(w,1,3)
    print("record",(r3,r1,r2),"prob",round(p,4),"E[z1 z2|rec]",round(sum(q*z[0]*z[1] for q,z in zip(w,zs)),4),"round 2 (new spare cell 4, given r4=+): CHSH",round(ch(b),5))
