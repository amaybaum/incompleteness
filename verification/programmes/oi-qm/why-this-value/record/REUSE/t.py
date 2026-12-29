import itertools as I, numpy as np, sympy as sp
# 1. one pair, single-half averages 0 (may be assumed: flipping x and p on both sides kills them, keeps the rest); grid step 1/4
g=np.arange(-4,5)/4
aa,bb,cc,dd,yy=np.meshgrid(g,g,g,g,g,indexing='ij')
def ok(p,q,r): return (1+p+q+r>=0)&(1+p-q-r>=0)&(1-p+q-r>=0)&(1-p-q+r>=0)
S=aa+bb+cc-dd; c1=ok(aa,dd,yy)
for n,m in(('plain sign',c1&ok(bb,cc,yy)),('quantum sign',c1&ok(-bb,cc,yy))):
    print('one pair',n,'max S',S[m].max(),'by y:',{float(t):float(S[m&(yy==t)].max()) for t in(-1,-.5,0,.5,1)})
m=c1.any(axis=4)&ok(bb,cc,yy).any(axis=4);print('one pair, no relation: max S',S[...,0][m].max())
# 2. symbolic: chances of the four plans, every monomial its own symbol
E1=dict(zip(['xx','xp','px','pp'],sp.symbols('a b c d'))); E2=dict(zip(['xx','xp','px','pp'],sp.symbols('A B C D')))
sy={}
def sym(n): return sy.setdefault(n,sp.Symbol(n))
T={1:('xx','pp'),2:('xp','px')}
def chance(tA,tB,u,v,up,vp):
    s=1+u*sym(f'sA{tA}u')+v*sym(f'sA{tA}v')+up*sym(f'sB{tB}u')+vp*sym(f'sB{tB}v')
    s+=u*v*sym(f'gA{tA}')+up*vp*sym(f'gB{tB}')
    for i,su in((0,u),(1,v)):
        for j,sw in((0,up),(1,vp)):
            qa=T[tA][i]; qb=T[tB][j]
            s+=su*sw*E1[qa[0]+qb[0]]*E2[qa[1]+qb[1]]
    s+=u*v*up*sym(f'tA{tA}B{tB}u')+u*v*vp*sym(f'tA{tA}B{tB}v')+up*vp*u*sym(f'rA{tA}B{tB}u')+up*vp*v*sym(f'rA{tA}B{tB}v')
    return s+u*v*up*vp*sym(f'e{tA}{tB}')
O={(1,1):(-1,-1,1,1),(2,1):(1,1,-1,1),(1,2):(1,-1,-1,-1),(2,2):(1,-1,1,-1)}
tot=0
for k,o in O.items():
    for z in(1,-1): tot+=chance(*k,*[z*q for q in o])
a,b,c,d=E1.values();A_,B_,C_,D_=E2.values()
print('half of sum of 16*chance =',sp.expand(tot/2+(a+b+c-d)*(A_+B_+C_-D_)),' - S1*S2')
# 3. matrices: order A1 B1 A2 B2
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);W=np.array([[0,1],[-1,0]]);One=np.eye(2)
P={'x':Z,'p':X}
def kr(*m):
    r=np.eye(1)
    for q in m:r=np.kron(r,q)
    return r
def pair(E,y): # table as operator; yy question = -(xx)(pp) = -ZZ XX
    M=kr(One,One)
    for q,v in E.items(): M=M+v*kr(P[q[0]],P[q[1]])
    return (M+y*(-(kr(Z,Z) @ kr(X,X))))/4
def plans(M1,M2):
    R=np.kron(M1,M2);out={}
    for (tA,tB) in I.product((1,2),(1,2)):
        qA=[kr(P[q[0]],One,P[q[1]],One) for q in T[tA]]; qB=[kr(One,P[q[0]],One,P[q[1]]) for q in T[tB]]
        for o in I.product((1,-1),repeat=4):
            Pi=np.eye(16)
            for s,q in zip(o,qA+qB): Pi=Pi @ (np.eye(16)+s*q)/2
            out[(tA,tB)+o]=np.trace(R @ Pi)
    return out
def rep(n,M1,M2):
    pl=plans(M1,M2); sel=sum(pl[k+tuple(z*q for q in o)] for k,o in O.items() for z in(1,-1))
    print(n,'min chance %.6f'%min(pl.values()),'sum of all plans %.3f'%sum(pl.values()),'the 8 chances %.6f'%sel)
def eq(r,y): return pair({'xx':r,'xp':r,'px':r,'pp':-r},y)
h=2**-.5
print('quantum pair eigenvalues',np.linalg.eigvalsh(eq(h,1)).round(6))
rep('quantum+quantum',eq(h,1),eq(h,1)); rep('4+4 (quantum sign)',eq(1,1),eq(1,1))
rep('S=2.9 twice',eq(.725,1),eq(.725,1)); rep('4 and 2',eq(1,1),eq(.5,0)); rep('4 and quantum',eq(1,1),eq(h,1))
rep('unlinked',eq(0,0),eq(0,0)); rep('S=2 perfect xx,pp',pair({'xx':1,'pp':-1},1),pair({'xx':1,'pp':-1},1))
# 4. made pair: every real-Clifford contact circuit on two cells, cells (x,p) biases
H=(X+Z)/2**.5; C=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]]);C2=np.array([[1,0,0,0],[0,0,0,1],[0,0,1,0],[0,1,0,0]])
gens=[C,C2,kr(H,One),kr(One,H),kr(X,One),kr(One,X),kr(Z,One),kr(One,Z)]
def key(U): 
    f=U.flatten(); i=np.argmax(abs(f)>1e-6); return tuple((np.round(U*np.sign(f[i]),3)+0.).flatten())
G={key(np.eye(4)):np.eye(4)};fr=list(G.values())
while fr:
    nf=[]
    for U in fr:
        for g in gens:
            V=g @ U;k=key(V)
            if k not in G:G[k]=V;nf.append(V)
    fr=nf
print('contact circuits on two cells:',len(G))
Sop=kr(Z,Z)+kr(Z,X)+kr(X,Z)-kr(X,X)
def cell(s,t):return (One+s*Z+t*X)/2
for n,m1,m2 in(('sharp x, sharp x',cell(1,0),cell(1,0)),('sharp x, both sharp',cell(1,0),cell(1,1)),('both,both',cell(1,1),cell(1,1)),('sharp x, tilted .707',cell(1,0),cell(h,h))):
    M=kr(m1,m2);print('made from',n,'max S %.4f'%max(np.trace(U @ M@U.T @ Sop) for U in G.values()))
def twin(m):
    R=kr(m,m);return min(np.trace(R @ U.T @ kr(np.diag([i==0,i==1]).astype(float),np.diag([j==0,j==1]).astype(float)) @ U) for U in G.values() for i in(0,1) for j in(0,1))
print('two equal cells, smallest chance: both sharp %.4f, tilted .707 %.4f, tilted .72 %.4f, sharp x %.4f'%(twin(cell(1,1)),twin(cell(h,h)),twin(cell(.72,.72)),twin(cell(1,0))))
