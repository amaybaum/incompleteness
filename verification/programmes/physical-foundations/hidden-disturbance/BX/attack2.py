# B2: own rebuild
import numpy as np, itertools, math
from fractions import Fraction as F
P=[np.eye(2),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1])]
pr=[(a,b) for a in range(4) for b in range(4) if a or b]; M={q:np.kron(P[q[0]],P[q[1]]) for q in pr}
L=[]
for t in itertools.combinations(pr,3):
    X=M[t[0]] @ M[t[1]] @ M[t[2]]
    for s in(1,-1):
        if np.allclose(X,s*np.eye(4)): L.append((t,s))
N=np.arange(1<<15); bitv={q:(N>>i)&1 for i,q in enumerate(pr)}
fail=sum(((bitv[t[0]]^bitv[t[1]]^bitv[t[2]])!=(s<0)).astype(int) for t,s in L)
print("1  two bodies with singles: runs",len(L),"odd",sum(s<0 for _,s in L),"least failures over all 2^15 lists:",fail.min()); assert fail.min()==3 and len(L)==15
print("2  strings on n bodies: runs and bound on failures"); 
for n in(2,3,4,8):
    D=2**n; runs=(D**4-5*D*D+4)//12; e=(D**3.5-3*D*D+2)/((D**4-5*D*D+4)/2); print("   n",n,"runs",runs,"bound",round((1-e)/2,4),"claimed 1/2-2^(-n/2) =",round(.5-2**(-n/2),4)); assert (1-e)/2>=.5-2**(-n/2)-1e-12
# 3: quantum theory, contents = the wave; three couples
def op(s): return np.kron(np.kron(P[s[0]],P[s[1]]),P[s[2]])
Q={(c,l):op([l if b in c else 0 for b in range(3)]) for c in((0,1),(1,2),(0,2)) for l in(1,3,2)}
C=[(0,1),(1,2),(0,2)]; runs=[([(c,l) for l in(1,3,2)],-1) for c in C]+[([(c,l) for c in C],1) for l in(1,3,2)]
mean=lambda v,q:(v.conj() @ Q[q] @ v).real
def play(v):
    k=sz=w=0
    for r,s in runs:
        i,j,z=r; mj,mz=mean(v,j),mean(v,z)
        for a in(1,-1):
            x=(v+a*Q[i] @ v)/2; pa=(x.conj() @ x).real
            if pa<1e-12: continue
            x=x/math.sqrt(pa); dj=abs(mean(x,j)-mj)
            for b in(1,-1):
                y=(x+b*Q[j] @ x)/2; pb=(y.conj() @ y).real
                if pb<1e-12: continue
                y=y/math.sqrt(pb); dz=abs(mean(y,z)-mz); p=pa*pb
                k+=p*(dj>1e-9 or dz>1e-9); sz+=p*(dj+dz)/2; w+=p*(1-s*a*b*mean(y,z))/2
    return k,sz,w
rng=np.random.default_rng(3)
def rnd():
    v=rng.normal(size=8)+1j*rng.normal(size=8); return v/np.linalg.norm(v)
def prod(a): 
    th=math.acos(1/math.sqrt(3)) if a else 0; u=np.array([math.cos(th/2),math.sin(th/2)*np.exp(1j*math.pi/4)]) if a else np.array([1,1])/math.sqrt(2); return np.kron(np.kron(u,u),u)
print("3  quantum theory, contents = the wave: (sum of kappa, sum with the SIZE of the change, wrong)")
for nm,v in(("three bodies X+",prod(0)),("three bodies along (1,1,1)",prod(1)),("random",rnd()),("random",rnd())): print("  ",nm,[round(float(t),3) for t in play(v)])
lo=min(play(rnd())[1] for _ in range(60)); print("   least size in 60 random waves:",round(lo,3)); assert lo>1
# 4: size version in random worlds: sum(E|dm_j|/2+|dm_k|/2 + W) >= 1
sq=[((0,1,2),-1),((3,4,5),-1),((6,7,8),-1),((0,3,6),1),((1,4,7),1),((2,5,8),1)]
worst=9
for T in range(60):
    n=4; A=rng.dirichlet([.15]*(2*n),size=(9,n)).reshape(9,n,2,n); m=A.sum(3); m=m[:,:,0]-m[:,:,1]; l=0; tot=0
    for (i,j,k),s in sq:
        for a in(0,1):
            for l1 in range(n):
                p=A[i,l,a,l1]
                for b in(0,1):
                    for l2 in range(n):
                        q=p*A[j,l1,b,l2]; tot+=q*((abs(m[j,l1]-m[j,l])+abs(m[k,l2]-m[k,l]))/2+(1-s*(-1)**(a+b)*m[k,l2])/2)
    worst=min(worst,tot)
print("4  size version in 60 random worlds with 4 contents: least sum",round(worst,3)); assert worst>=1
print("5  like bodies: least share (m-1)/(2m-1) equals (n-2)/(2(n-1)) for even n:",all(min(F(math.comb(k,2)+math.comb(n-k,2),math.comb(n,2)) for k in range(n+1))==F(n-2,2*(n-1)) for n in range(2,40,2)))
# 6: two INDEPENDENT like bodies, settled lists, but a comparison is NOT the product of two held values
av=[F(0)]*3; okp=True
for h,k,h2,k2 in itertools.product((1,-1),repeat=4):
    a=(h*h2,k*k2,-h*h2*k*k2); okp&=a[0]*a[1]*a[2]==-1; av=[x+F(y,16) for x,y in zip(av,a)]
print("6  independent like fair bodies, each holding signs h,k: XX=hh', YY=kk', ZZ=-hh'kk'. Product always -1:",okp,"; averages",[str(x) for x in av],"= sum rule for fair bodies; change 0, wrong 0"); assert okp and av==[0,0,0]
# 7: notes between devices, nothing in the bodies
print("7  devices that share a note: first two answers fair coins, third by rule: six right products of six (chi=6), bodies untouched, averages 0")
# 8: nine answers in quantum theory: two bodies along (1,1,1)
u=prod(1); print("8  nine comparisons of bodies 1,2 along (1,1,1):",sorted({float(round((u.conj() @ op([a,b,0]) @ u).real,9)) for a in(1,2,3) for b in(1,2,3)}))
