import itertools, random, numpy as np
from fractions import Fraction as F
X=np.array([[0,1],[1,0]]);Zm=np.array([[1,0],[0,-1]]);I=np.eye(2,dtype=int);Y2=np.array([[0,1],[-1,0]]) # Y2*Y2=-YY.. real part
k=lambda *a: a[0] if len(a)==1 else np.kron(a[0],k(*a[1:]))
def rho(c,s,t): # 4*operator with questions x=Z, p=X ; yy entry t ; Y x Y = -(Y2 x Y2)
    return F(1)*k(I,I)+c*k(Zm,Zm)+s*k(Zm,X)+s*k(X,Zm)-c*k(X,X)-t*k(Y2,Y2)
def turn(R,c,n):
    H=np.array([[1,1],[1,-1]]); U=k(*[H if i==c else I for i in range(n)]); return U.dot(R).dot(U)*F(1,2)
def pair(R,S,T,n):
    Q=np.array([int(''.join(str(b^(z[S]&(i==T))) for i,b in enumerate(z)),2) for z in itertools.product((0,1),repeat=n)])
    return R[np.ix_(Q,Q)]
# two pairs, order A1 B1 A2 B2; each side: pairing half1->half2, turn half1 : reads both joint digits
def two(c,s,t):
    R=np.kron(rho(c,s,t),rho(c,s,t))
    for a,b in ((0,2),(1,3)): R=pair(R,a,b,4); R=turn(R,a,4)
    d=[R[i,i]/16 for i in range(16)]; assert sum(d)==1; return min(d)
for nm,c,s,t in [('S=82/29',F(21,29),F(20,29),1),('S=478/169',F(120,169),F(119,169),1),('S=2.832',F(708,1000),F(708,1000),1),('S=3',F(3,4),F(3,4),1),('S=4',F(1),F(1),1),('S=4,yy=0',F(1),F(1),0),('S=2 mix yy=0',F(1,2),F(1,2),0),('S=82/29 yy=0',F(21,29),F(20,29),0)]:
    m=two(c,s,t); print(nm,'two pairs, 2 contacts per side: smallest chance',m, 'formula',(1-2*(c*c+s*s)+t*t)/16)
# world of lots with ONE pair of S=4, cells HA RA HB RB; full table as operator
def lots(c,s,t,M,seed):
    rnd=random.Random(seed); n=4
    P0=np.array([[1,0],[0,0]])
    R=np.kron(rho(c,s,t),np.kron(P0,P0))*F(1,4)  # order HA HB RA RB
    zs=list(itertools.product((0,1),repeat=n)); ix={z:i for i,z in enumerate(zs)}
    w=lambda R:[R[i,i]*M for i in range(16)]
    st=[(i,v) for i,x in enumerate(w(R)) for v in range(int(x))]; assert len(st)==M
    A=[(0,),(2,),(0,2),(2,0)];B=[(1,),(3,),(1,3),(3,1)]
    def do(R,st,g):
        if len(g)==2:
            R2=pair(R,g[0],g[1],n); f=lambda i:ix[tuple(b^(zs[i][g[0]]&(q==g[1])) for q,b in enumerate(zs[i]))]
            return R2,[(f(i),v) for i,v in st]
        R2=turn(R,g[0],n); a,b=w(R),w(R2); assert min(b)>=0 and all(x.denominator==1 for x in b)
        m=1<<(n-1-g[0]); out=[]
        for i,v in st:
            lo=i&~m; hi=i|m; assert a[lo]+a[hi]==b[lo]+b[hi]; T=v+(a[lo] if i&m else 0); out.append((lo,T) if T<b[lo] else (hi,T-b[lo]))
        return R2,out
    S=0
    for x,y in itertools.product((0,1),repeat=2):
        r,q=R,st
        for g in ([(0,)] if x else [])+[(0,2)]+([(1,)] if y else [])+[(1,3)]: r,q=do(r,q,g)
        S+=F(sum((-1)**(zs[i][2]^zs[i][3]) for i,_ in q),M)*(-1 if x&y else 1)
    bad=0
    for _ in range(30):
        pl=[rnd.choice(A+B) for _ in range(15)]; r,q=R,st
        for g in pl: r,q=do(r,q,g)
        bad+=len(set(q))!=M
        for g in pl[::-1]: r,q=do(r,q,g)
        bad+= q!=st or (r!=R).any()
    return S,bad
print('one pair, S=4 table, lots world: S, failures in 30 plans of 15 contacts:',lots(F(1),F(1),1,64,3))
print('same with 82/29:',lots(F(21,29),F(20,29),1,29*64,3))
# nine-question game, pairs MADE by contacts. cells A1 A2 B1 B2 RA0 RA1 RB0 RB1 ; signed table
n=8
def T(f,c):
    a,b=np.take(f,0,c),np.take(f,1,c); return np.stack([a+b,a-b],c)
def C(f,S,Rr):
    f=f.copy(); i=[slice(None)]*n; i[S]=1; g=f[tuple(i)]; f[tuple(i)]=np.flip(g,Rr-(Rr>S)); return f
def ask(f,q,h,r): # q: string of X,Z,1,Y on two halves; record as steering source after its turn
    f=T(f,r)
    for i,p in enumerate(q):
        if p in 'ZY': f=T(f,h[i]); f=C(f,r,h[i]); f=T(f,h[i])
        if p in 'XY': f=C(f,r,h[i])
    return T(f,r)
SQ=[['X1','1X','XX'],['1Z','Z1','ZZ'],['XZ','ZX','YY']] # rows +, columns +,+,- ; asked YY here is -YY (real product)
sg=lambda q:1 if q=='YY' else 0
def game(link=True):
    res=[]
    for r in range(3):
        for c in range(3):
            f=np.zeros((2,)*n,dtype=object); f[...]=0; f[(0,)*n]=1
            for a,b in ((0,2),(1,3)):
                f=T(f,a); 
                if link: f=C(f,a,b)
            row=SQ[r]; col=[SQ[i][c] for i in range(3)]
            for j in (0,1): f=ask(f,row[j],(0,1),4+j); f=ask(f,col[j],(2,3),6+j)
            win=tot=0
            for z in itertools.product((0,1),repeat=n):
                w=int(f[z])**2; tot+=w
                a=[z[4]^sg(row[0]),z[5]^sg(row[1])]; a.append(a[0]^a[1]); b=[z[6]^sg(col[0]),z[7]^sg(col[1])]; b.append(b[0]^b[1]^(c==2))
                win+=w*(a[c]==b[r])
            res.append(F(win,tot))
    return res
print('nine-question game, pairs made by contacts:',*game()); print('control, contact between halves left out:',*game(False))
best=0
R=[(a,b,a^b) for a in (0,1) for b in (0,1)]
for A in itertools.product(R,repeat=3):
    for_c=0
    for c in range(3): for_c+=max(sum(A[r][c]==(a,b,a^b^(c==2))[r] for r in range(3)) for a in (0,1) for b in (0,1))
    best=max(best,for_c)
print('best without link',best,'/ 9')
print('old world undo signal',abs(1-2*F(29,198)))
