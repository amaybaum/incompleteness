"""K2 on D21, Theorem 2. Predictions: (a) exact average over ALL states of the light cone (q=2, d=2, 18 cells values): covariance of arbitrary one-cell functions
g(p,y at 0) and g'(p,y at b, tick t): non-zero somewhere at t=1 (p'=y), zero for every b at t=2 and any g,g' . Control d=1: glider keeps it non-zero at t=2.
(b) characters: last tick at which a character of a WxW box is again inside SOME WxW box: < 3W; I expect about W."""
import numpy as np, itertools, time
def cov(d,t):
    R=t;cy=[c for c in itertools.product(range(-R,R+1),repeat=d) if sum(map(abs,c))<=t];cp=[c for c in cy if sum(map(abs,c))<=t-1] if t>1 else [(0,)*d]
    cy=[c for c in cy if sum(map(abs,c))<=t]
    n=len(cy)+len(cp);s=np.arange(2**n,dtype=np.int64);X0={c:((s>>i)&1).astype(np.int8) for i,c in enumerate(cp)};X1={c:((s>>(i+len(cp)))&1).astype(np.int8) for i,c in enumerate(cy)}
    a,b=X0,X1
    nb=[tuple(sg*(i==j) for i in range(d)) for j in range(d) for sg in(1,-1)]
    for _ in range(t):
        c2={}
        for c in b:
            N=[tuple(x+y for x,y in zip(c,e)) for e in nb]
            if c in a and all(m in b for m in N):
                v=a[c].copy()
                for m in N:v^=b[m]
                c2[c]=v
        a,b=b,c2
    o=(0,)*d;B=a[o]+2*b[o];worst=0  # box at origin at tick t; the other box anywhere at tick 0
    for c in cp:
        A=X0[c]+2*X1[c];J=np.bincount(A+4*B,minlength=16).reshape(4,4)*16;worst=max(worst,abs(J-2**n).max()/2**n)
    return n,worst
for d,t in((2,1),(2,2),(1,1),(1,2),(1,3)):print("exact states: d",d,"t",t,"(bits, largest deviation of joint law from independence)",cov(d,t))
def last(q,W,d,T):
    n=W**d;N=q**(2*n);L=W+2*T+2;D=np.arange(1,N)[:,None]//q**np.arange(2*n)%q;u=np.zeros((N-1,)+(L,)*d,np.int8);v=u.copy();s=(slice(None),)+(slice(T+1,T+1+W),)*d
    u[s]=D[:,:n].reshape((-1,)+(W,)*d);v[s]=D[:,n:].reshape((-1,)+(W,)*d);best=0
    for t in range(1,T+1):
        w=sum(np.roll(v,e,a) for a in range(1,d+1) for e in(1,-1));u,v=(-v)%q,(u+w)%q;m=(u!=0)|(v!=0);ok=np.ones(len(m),bool)
        for a in range(1,d+1):
            z=m.any(tuple(b for b in range(1,d+1) if b!=a));ok&=(L-z[:,::-1].argmax(1)-z.argmax(1))<=W
        if ok.any():best=t
        u,v=u[:],v[:]
    return best
for q,W,d,T in((2,2,2,8),(3,2,2,6),(6,1,2,6),(4,1,3,4),(2,1,3,5)):print("characters q",q,"W",W,"d",d,"last return",last(q,W,d,T),"bound",3*W-1)
# W=3, q=2: random sample plus the closing-opening example
