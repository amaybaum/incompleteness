# Own check: one link with S = 4 given at the start, plus k blank note cells, under all simple contacts (turns, additions).
# State = expected values of all combined questions (x|p), 2n bits, products with the usual sign rule. Are all chances >= 0? Is the set of pictures finite and small?
import numpy as np, itertools, sys
k=int(sys.argv[1]); n=2+k; N=4**n; lim=int(sys.argv[2])
I=np.eye(2);Xm=np.array([[0,1],[1,0.]]);Zm=np.diag([1.,-1]);Y=1j*Xm @ Zm
P={(0,0):I,(0,1):Xm,(1,0):Zm,(1,1):Y}   # first: x read as Z, second: p read as X
qs=list(itertools.product([(0,0),(0,1),(1,0),(1,1)],repeat=n)); idx={q:i for i,q in enumerate(qs)}
def op(q):
    M=np.eye(1)
    for a in q: M=np.kron(M,P[a])
    return M
O=[op(q) for q in qs]
def signedperm(U):
    p=np.zeros(N,int); s=np.zeros(N,int)
    for i,M in enumerate(O):
        W=U @ M @ U.conj().T
        for j in cand(i,U): 
            c=np.trace(W @ O[j]).real/2**n
            if abs(c)>.5: p[i]=j; s[i]=int(round(c)); break
    return p,s
def cand(i,U): return range(N)
h=np.array([[1,1],[1,-1]])/2**.5
def one(U,c):
    M=np.eye(1)
    for j in range(n): M=np.kron(M,U if j==c else I)
    return M
def add(a,b):
    M=np.zeros((2**n,2**n))
    for i in range(2**n):
        bit=(i>>(n-1-a))&1; M[i^(bit<<(n-1-b)),i]=1
    return M
G=[one(h,c) for c in range(n)]+[add(a,b) for a in range(n) for b in range(n) if a!=b]
A=[signedperm(U) for U in G]
v=np.zeros(N,int)
for q,i in idx.items():
    if any(a[1] for a in q[2:]): continue
    c={((0,0),(0,0)):1,((1,0),(1,0)):1,((1,0),(0,1)):1,((0,1),(1,0)):1,((0,1),(0,1)):-1,((1,1),(1,1)):int(sys.argv[3])}.get(q[:2],0)
    v[i]=c
# shown digits: chances from the x-questions only
xs=[(i,[a[0] for a in q]) for q,i in idx.items() if all(a[1]==0 for a in q)]
H=np.array([[(-1)**sum(u*w for u,w in zip(b,z)) for _,b in xs] for z in itertools.product((0,1),repeat=n)]); ix=[i for i,_ in xs]
seen={v.tobytes()}; todo=[v]; low=9; hi=0
while todo and len(seen)<lim:
    new=[]
    for w in todo:
        c=H @ w[ix]; low=min(low,c.min()); hi=max(hi,c.max())
        for p,s in A:
            u=np.zeros(N,int); u[p]=s*w; b=u.tobytes()
            if b not in seen: seen.add(b); new.append(u)
    todo=new
print('cells',n,'pictures',len(seen),'complete' if not todo else 'NOT complete','smallest chance',low,'/',2**n,'largest',hi,'/',2**n)
e=lambda a,b: v[idx[(a,b)+((0,0),)*k]]
print('S =',e((1,0),(1,0))+e((1,0),(0,1))+e((0,1),(1,0))-e((0,1),(0,1)))
