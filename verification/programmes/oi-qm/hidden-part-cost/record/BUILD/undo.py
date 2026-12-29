import itertools, numpy as np
from fractions import Fraction as Fr
from collections import Counter,defaultdict
# U1: event version of the law of w.py; cells 0 (A), 1 (B, role 1)
def F(c,k):
    if not(c['e'] or (c['m'] and c['role'])): return c['u']
    return (c['u']+(c['s']-1)*(c['m']-1)+(c['n']<k))%2
def ask(C,i,a,k,d=1):
    c,o=C[i],C[1-i]
    if d==1:
        c['e']=(c['e']+(c['m']!=0))%2;c['s']=(c['s']+1+a)%3;o['m']=(o['m']+c['s'])%3;c['y']=(c['y']+1+F(c,k))%3
    else:
        c['y']=(c['y']-1-F(c,k))%3;o['m']=(o['m']-c['s'])%3;c['s']=(c['s']-1-a)%3;c['e']=(c['e']-(c['m']!=0))%2
def u1(N,k,note):
    T={}
    for b in(0,1):
        c=Counter()
        for u in(0,1):
            for n in range(N):
                C=[dict(u=u,n=n,role=r,s=0,m=0,e=0,y=0) for r in(0,1)];s0=[dict(x) for x in C]
                ask(C,0,0,k);nt=C[0]['y']-1 if note else None;ask(C,0,0,k,-1);assert C==s0
                ask(C,1,b,k);yb=C[1]['y']-1;ask(C,0,1,k);c[nt,C[0]['y']-1,yb]+=1
        T[b]={x:Fr(v,2*N) for x,v in c.items()}
    A=lambda b:Counter_(T[b],lambda x:x[:2])
    ks=set(A(0))|set(A(1));sig=sum(abs(A(0).get(x,0)-A(1).get(x,0)) for x in ks)/2
    E0=[sum(v*(-1)**((x[0] or 0)+x[2]) for x,v in T[b].items()) for b in(0,1)] if note else None
    E1=[sum(v*(-1)**(x[1]+x[2]) for x,v in T[b].items()) for b in(0,1)]
    return 'signal B->A',str(sig),'E(note,B)',E0 and list(map(str,E0)),'E(second,B)',list(map(str,E1)),'S from both',E0 and str(E0[0]+E0[1]+E1[0]-E1[1])
def Counter_(d,f):
    c=defaultdict(Fr)
    for x,v in d.items():c[f(x)]+=v
    return c
for N,k in((198,29),(3,0)):
    for nt in(1,0):print('U1',(N,k),'note kept' if nt else 'control: no note',*u1(N,k,nt))
# U2
def con(x,p,i,j,n,s=1,kick=True): # x_j += s x_i ; p_i -= s p_j
    x[j]=(x[j]+s*x[i])%n
    if kick:p[i]=(p[i]-s*p[j])%n
def u2(n,copy,uncopy,kick=True):
    r=t=0;kn=0
    for xs,pr,pn in itertools.product(range(n),repeat=3):
        x=[xs,0,0];p=[0,pr,pn];con(x,p,0,1,n)
        if copy:con(x,p,1,2,n,1,kick)
        if uncopy:con(x,p,1,2,n,-1,kick)
        con(x,p,0,1,n,-1);t+=1;r+=p[0]==0;kn+=(x[2]==xs);assert x[1]==0
    return str(Fr(r,t)),'note right:',str(Fr(kn,t))
for n in(2,3,5):print('U2 values',n,'copy kept',*u2(n,1,0),'| no copy',u2(n,0,0)[0],'| copy undone too',u2(n,1,1)[0],'| control copy without kick',*u2(n,1,0,False))
# U3 sign tables: Pauli (x,z,k) = i^k X^x Z^z on 4 cells, bit tuples as ints
def mul(a,b):return (a[0]^b[0],a[1]^b[1],(a[2]+b[2]+2*bin(a[1]&b[0]).count('1'))%4)
def com(a,b):return (bin(a[0]&b[1]).count('1')+bin(a[1]&b[0]).count('1'))%2==0
def neg(a):return (a[0],a[1],(a[2]+2)%4)
def U(g,P,X):  # ask P into the cell with X: conjugation; own inverse
    a,b=not com(g,P),not com(g,X)
    if a and b:return neg(mul(g,mul(P,X)))
    return mul(g,X) if a else mul(g,P) if b else g
def meas(G,Q):  # list of (chance,result,G')
    for i,g in enumerate(G):
        if not com(g,Q):
            H=[mul(h,g) if (j!=i and not com(h,Q)) else h for j,h in enumerate(G)]
            return [(Fr(1,2),r,H[:i]+[Q if r==0 else neg(Q)]+H[i+1:]) for r in(0,1)]
    for c in itertools.product((0,1),repeat=len(G)):
        t=(0,0,0)
        for u,g in zip(c,G):
            if u:t=mul(t,g)
        if t[:2]==Q[:2]:return [(Fr(1),0 if t==Q else 1,G)]
    assert 0
S1,S2,R,N=1,2,4,8
OB=[(1,0,0),(2,0,0),(3,0,0),(0,2,0),(0,1,0),(0,3,0),(1,2,0),(2,1,0),(3,3,2)]
assert mul((1,1,1),(2,2,1))==(3,3,2) # YY
Li=[(0,1,2),(3,4,5),(6,7,8),(0,3,6),(1,4,7),(2,5,8)];Pr=[0,0,0,0,0,1]
for l,pr in zip(Li,Pr):assert mul(mul(OB[l[0]],OB[l[1]]),OB[l[2]])==(0,0,2*pr)
ZR,ZN,XR,XN=(0,R,0),(0,N,0),(R,0,0),(N,0,0)
M1=[np.array([[1,0],[0,1]]),np.array([[0,1],[1,0]]),np.diag([1,-1])]
def mat(p):
    m=np.eye(1)
    for b in(1,2,4,8):
        a=np.eye(2)
        if p[0]&b:a=a @ M1[1]
        if p[1]&b:a=a @ M1[2]
        m=np.kron(m,a)
    return m*(1j**p[2])
MO=[mat(o) for o in OB];I=np.eye(16);UU=lambda P,X:(I+P+X-P @ X)/2
mZN,mXR,mXN,mZR=map(mat,(ZN,XR,XN,ZR));UC=UU(mZR,mXN)
bad=bad24=badno=n=0
for l,(a,b) in itertools.product(range(6),itertools.product((0,1),repeat=2)):
    g=[OB[Li[l][0]],OB[Li[l][1]]];g=[neg(x) if s else x for x,s in zip(g,(a,b))]
    G0=g+[ZR,ZN];rho=np.eye(16)/16
    for x in G0:rho=rho @ (I+mat(x))
    for q1,q2 in itertools.product(range(9),repeat=2):
        n+=1;Q=OB[q1];u=UU(MO[q1],mXR)
        for copy in(1,0):
            G=[U(x,Q,XR) for x in G0]
            if copy:G=[U(x,ZR,XN) for x in G]
            G=[U(x,Q,XR) for x in G]
            T=Counter()
            for c1,r1,H in meas(G,ZN):
                for c2,r2,_ in meas(H,OB[q2]):T[r1,r2]+=c1*c2
            V=u @ UC @ u if copy else u @ u;rr=V @ rho @ V.conj().T
            qu={(r1,r2):np.trace((I+(-1)**r1*mZN)/2 @ (I+(-1)**r2*MO[q2])/2 @ rr).real for r1 in(0,1) for r2 in(0,1)}
            w=any(abs(qu[x]-float(T[x]))>1e-9 for x in qu)
            if copy:
                bad+=w
                T24=Counter()
                for c1,r1,_ in meas(G0,Q):
                    for c2,r2,_ in meas(G0,OB[q2]):T24[r1,r2]+=c1*c2
                bad24+=any(abs(qu[x]-float(T24[x]))>1e-9 for x in qu)
            else:badno+=w
print('U3 cases',n,'wrong with joint table',bad,'without copy',badno,'control copy unnoticed wrong',bad24)
# U4
c=[1]
for i in range(1,9):c.append(c[-1]*2*(2**i+1))
print('U4 states of m cells',c[1:],'log2',[round(np.log2(x),1) for x in c[1:]])
row,col=[1,0,0],[0,0,0];o=[]
for t in range(5):row,col=[row[i]+sum(col)-min(col) for i in range(3)],[col[j]+sum(row)-min(row) for j in range(3)];o.append(sum(row)+sum(col))
print('U4 blank room per 2^K',o)
