"""Own program: two halves, four rules of section 5, all plans of 1..4 acts of 8 questions, all questions and answers of A, against quantum mechanics."""
import numpy as np, itertools as I
r=1-2**-.5; Q=[((0,0),),((0,1),),((1,0),),((1,1),)]+[((0,i),(1,j)) for i in(0,1) for j in(0,1)]  # (half,digit)
S=list(I.product(*[(0,1)]*6,(0,1,2))); ix={s:i for i,s in enumerate(S)}   # x p t of each half, mark
def step(q,c):
    out=[np.zeros((len(S),len(S))) for _ in(0,1)]
    for s in S:
        h=[list(s[:3]),list(s[3:6])]; m=s[6]; note=0
        for i,d in q: note^=h[i][d]
        kick=0; new=0
        if len(q)==2:
            gr=1 if q[0][1]==q[1][1] else 2; f=[z[0]^z[1]^z[2] for z in h]
            kick=(f[0]&f[1]) if m==0 else int(m!=gr); new=gr
        for k in(0,1):
            g=[z[:] for z in h]
            for i,d in q: g[i][1-d]^=k
            i,d=q[0]; g[i][1-d]^=kick
            for i,d in q: g[i][2]=g[i][0]^g[i][1]
            out[note][ix[tuple(g[0]+g[1]+[new])],ix[s]]+=.5
    return out
T=[step(q,0) for q in Q]
X=np.diag([1.,-1]);P=np.array([[0,1.],[1,0]]);E=np.eye(2)
def op(q):
    m=[E,E]
    for i,d in q: m[i]=(X,P)[d]
    return [(np.eye(4)+z*np.kron(*m))/2 for z in(1,-1)]
O=[op(q) for q in Q]
cols=list(I.product((0,1),repeat=4)); W=np.zeros((len(S),16)); V=np.zeros((4,16))
def pr(s,a,x,p,t):
    if t!=s: return 0
    e,f=x^a,p^a^s; return (1-r) if e+f==0 else 0 if e+f==2 else r/2
def ket(s,a): w,u=np.linalg.eigh((X+(-1)**s*P)*(-1)**a/2**.5); return u[:,1]
for c,(s,t,a,b) in enumerate(cols):
    for z in S:
        if z[6]==0: W[ix[z],c]=pr(s,a,*z[:3])*pr(t,b,*z[3:6])
    V[:,c]=np.kron(ket(s,a),ket(t,b))
worst=0;n=0
def rec(k,Ws,Vs):
    global worst,n
    if k: n+=1; worst=max(worst,np.abs(Ws.sum(1)-(Vs**2).sum(1)).max())
    if k<4:
        for q in range(8): rec(k+1,np.concatenate([T[q][b] @ Ws for b in(0,1)]),np.concatenate([O[q][b] @ Vs for b in(0,1)]))
rec(0,W[None],V[None]); print('plans',n,'largest difference of any chance, all 16 questions/answers of A: %.1e'%worst)
