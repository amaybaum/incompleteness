"""IC: own checks, written without JT's battery.py.  Letters 0,1,2 = X,Y,Z."""
import sys; sys.dont_write_bytecode=True
import numpy as np, itertools as I
from fractions import Fraction as F
PM=(1,-1); rng=np.random.default_rng(11)
# ---------- quantum theory, own matrices
S=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1,-1]).astype(complex)]
def op(n,d):
    O=np.eye(1)
    for i in range(n): O=np.kron(O,S[d[i]] if i in d else np.eye(2))
    return O
pr=lambda O,s:(np.eye(len(O))+s*O)/2
ev=lambda r,O:(r @ O).trace().real
pair=[(0,1),(1,2),(0,2)]; nine=[[op(3,{i:k,j:k}) for k in range(3)] for i,j in pair]
runs=[[nine[i][k] for k in range(3)] for i in range(3)]+[[nine[i][k] for i in range(3)] for k in range(3)]; want=[-1]*3+[1]*3
def prod_state(*v):
    r=np.eye(1)
    for a in v: r=np.kron(r,(np.eye(2)+sum(a[k]*S[k] for k in range(3)))/2)
    return r
print('A. quantum theory with the wave as contents: which of the corrected conditions hold together?')
u=np.array([1,1,1])/3**.5
for nm,r0 in (('X+X+X+',prod_state(*[np.eye(3)[0]]*3)),('along (1,1,1)',prod_state(u,u,u)),('random arrows',prod_state(*[v/np.linalg.norm(v) for v in rng.normal(size=(3,3))]))):
    K=Ksize=W=0
    for run,w in zip(runs,want):
        m0=[ev(r0,q) for q in run]
        for s in PM:
            a=pr(run[0],s) @ r0 @ pr(run[0],s); pa=a.trace().real
            if pa<1e-12: continue
            d=abs(ev(a,run[1])/pa-m0[1]); q1=d>1e-9; Ksize+=pa*d/2
            for t in PM:
                b=pr(run[1],t) @ a @ pr(run[1],t); pb=b.trace().real
                if pb<1e-12: continue
                e=abs(ev(b,run[2])/pb-m0[2]); K+=pb*(q1 or e>1e-9); Ksize+=pb*e/2
                W+=sum((pr(run[2],x) @ b).trace().real for x in PM if s*t*x!=w)
    print('   start %-14s sum of changes %.2f (by size %.2f), wrong products %.2f'%(nm,K,Ksize,W))
fair=np.eye(8)/8; print('   fair start as a table: largest change by any of the nine unused readings: %.1e'%max(abs(sum(pr(q,s) @ fair @ pr(q,s) for s in PM)-fair).max() for l in nine for q in l))
print('B. a dial in quantum theory: weak reading of XX, answer not used. strength: change of <YY>, <ZZ>, <XX>; factor left of <Y1>')
r=prod_state([0,.6,.8],[.48,.8,.36]); xx=op(2,{0:0,1:0})
for g in (0,.1,.3,.6,1):
    a,b=((1+g)/2)**.5,((1-g)/2)**.5; M=[a*pr(xx,1)+b*pr(xx,-1),b*pr(xx,1)+a*pr(xx,-1)]; q=sum(m @ r @ m for m in M)
    print('   %.1f: %.1e %.1e %.1e; %.3f'%(g,*[abs(ev(q,op(2,{0:k,1:k}))-ev(r,op(2,{0:k,1:k}))) for k in (1,2,0)],ev(q,op(2,{0:1}))/ev(r,op(2,{0:1}))))
# ---------- shared coin: arrows by signs; a reading of letter k shows the product, one coin turns all touched bodies by half a turn about k
print('C. shared coin (2 % of the starts, 10 % of the coins; proof: a half turn of both bodies keeps all three products)')
def read(x,bodies,k,coin): 
    v=1; x=[list(b) for b in x]
    for i in bodies:
        v*=x[i][k]
        if coin: x[i]=[x[i][j]*(1 if j==k else -1) for j in range(3)]
    return v,x
turn=lambda b:[b[1],-b[0],b[2]]
bad=[0]*6; n=0; signs=set()
for st in I.product(I.product(PM,repeat=3),repeat=4):
    if rng.random()>.02: continue
    for co in I.product((0,1),repeat=9):
        if rng.random()>.1: continue
        for tu in (0,1):
            x=[list(b) for b in st]; rec=[]
            for i,(p,k) in enumerate([((0,1),0),((0,1),1),((0,1),2),((2,3),0),((2,3),1),((2,3),2)]): v,x=read(x,p,k,co[i]); rec.append(v)
            if tu: x[0]=turn(x[0])
            c=[]
            for k in range(3): v,x=read(x,(0,2),k,co[6+k]); c.append(v)
            signs.add(c[0]*c[1]*c[2]); n+=1
            for k in range(3):
                o,g=((k,1),({0:1,1:0,2:2}[k],-1 if k==1 else 1))[tu]
                bad[3*tu+k]+= c[k]!=rec[o]*x[1][o]*g*rec[3+k]*x[3][k]     # partners read by carried value: partner k-answer now
print('   partner tests failed:',bad,'of',n//2,'each; product signs seen',sorted(signs))
print('   even spread kept by single X and by XX:',all(sorted(tuple(map(tuple,read(x,b,0,c)[1])) for x in I.product(I.product(PM,repeat=3),repeat=2) for c in (0,1))==sorted(2*[tuple(x) for x in I.product(I.product(PM,repeat=3),repeat=2)]) for b in ((0,),(0,1))))
# ---------- fresh links: link M (average of a.b = a.Mb), draws D=diag, xyz=+1, chance (1+tr(D^T M))/4 or 1/4 if unlinked
print('D. fresh links, six partner tests, exact')
Ds=[np.diag(d) for d in I.product(PM,repeat=3) if d[0]*d[1]*d[2]==1]; T=np.array([[0,1,0],[-1,0,0],[0,0,1]])
f=np.zeros(6)
for A in Ds:                                   # link 1-2
    for B in Ds:                               # link 3-4
        for tu in (0,1):
            M12=(T @ A) if tu else A
            for D in Ds:                       # reading 1-3: bodies linked elsewhere, each draw 1/4; leaves link 2-4 = M12^T D B
                L=M12.T @ D @ B
                for k in range(3):
                    o,g=((k,1),({0:1,1:0,2:2}[k],-1 if k==1 else 1))[tu]
                    f[3*tu+k]+=(1-D[k,k]*A[o,o]*g*B[k,k]*L[o,k])/2/64
print('   chance of failure:',f,' (even sign, so influence is needed by these rules for the even sign too)')
