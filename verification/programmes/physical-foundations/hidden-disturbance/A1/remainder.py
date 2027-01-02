"""World P with opposite twists (h=-1), like bodies, any number. Option R=1: when a body leaves its pole for a new axis, its twist is rounded to
the answer, and the remainder is handed to another body of the same linked group (supplied influence). Compared with the quantum table."""
import poles
from poles import *
def side(S,i,n):                       # an exact tie (the body points at right angles to the question) is settled by a fresh digit
    c=S[0][:,i] @ n; d=S[1][:,i] @ n; x=np.where(abs(c)>E,c,d); return np.where(abs(x)>1e-6,np.sign(x),rng.choice((-1.,1.),len(x)))
class W:
    def __init__(s,M,dirs,R):
        s.S=fresh(M,dirs); s.ax=[np.abs(np.array(d,float)) for d in dirs]; s.g=[{i} for i in range(len(dirs))]; s.R=R; s.M=M
    def move(s,i,n):
        S=s.S
        if abs(s.ax[i] @ n)>.5:  return side(S,i,n)          # same axis: nothing to round
        old=s.ax[i]; si=side(S,i,old); sg=side(S,i,n); e=sg[:,None]*n; d=S[1][:,i]
        dl=np.arctan2((np.cross(e,d) @ old),(e*d).sum(1)); rest=s.g[i]-{i}
        if s.R and rest:
            j=min(rest); turn(S,j,s.ax[j],si*side(S,j,s.ax[j])*dl)
        for j in rest: s.g[j]=rest
        p=S[0][:,i]-np.outer(S[0][:,i] @ n,n); S[0][:,i]=sg[:,None]*n; S[1][:,i]=unit(p); s.ax[i]=n; s.g[i]={i}; return sg
    def ask(s,q):
        t=rng.uniform(0,2*np.pi,s.M); r=[s.move(i,n) for i,n in q]
        if len(q)==1: turn(s.S,q[0][0],q[0][1],t) if not(s.R and len(s.g[q[0][0]])>1) else s.leave(q[0][0],t); return r[0]
        (i,n),(j,m)=q; turn(s.S,i,n,t*r[1]); turn(s.S,j,m,-t*r[0]); u=s.g[i]|s.g[j]
        for k in u: s.g[k]=u
        return r[0]*r[1]
    def leave(s,i,t):                                       # single reading on the group's own axis: unknown twist, link ended
        turn(s.S,i,s.ax[i],t); rest=s.g[i]-{i}
        for j in rest: s.g[j]={j}
        for j in rest: turn(s.S,j,s.ax[j],rng.uniform(0,2*np.pi,s.M))
        s.g[i]={i}
def table(dirs,plan,N):
    rho=np.eye(2**N)
    for i,a in enumerate(dirs): rho=rho @ (np.eye(2**N)+op(((i,a),),N,-1))/2
    ops=[op(q,N,-1) for q in plan]; p=[]
    def rec(K,k):
        if k==len(plan): p.append(K.trace().real); return
        for s in(-1,1): P_=(np.eye(2**N)+s*ops[k])/2; rec(P_ @ K @ P_,k+1)
    rec(rho,0); return np.array(p)
def test(R,N,plans,M,frame):
    tot=c=df=0; fail=0
    Q=[((i,AX[k]),) for i in range(N) for k in range(3)]+[((i,AX[a]),(j,AX[b])) for i in range(N) for j in range(i+1,N) for a in range(3) for b in range(3) if a==b or frame]
    for L in plans:
        dirs=[AX[k] for k in rng.integers(0,3,N)]; w=W(M,dirs,R); plan=[Q[j] if rng.random()<.25 else Q[rng.integers(3*N,len(Q))] for j in rng.integers(0,3*N,L)]
        code=np.zeros(M,int)
        for q in plan: code=2*code+(w.ask(q)>0)
        f=np.bincount(code,minlength=2**L); p=table(dirs,plan,N); ok=p>1e-9; x=int(f[~ok].sum()); tot+=x; fail+=x>0
        c+=((f[ok]-M*p[ok])**2/(M*p[ok])).sum(); df+=ok.sum()-1
    print('remainder %s, %d bodies, %d random plans, %s: plans with forbidden records %d, records %d; chi-square %.0f for %d (spread %.0f)'%('handed over' if R else 'lost',N,len(plans),'all turned comparisons' if frame else 'one frame',fail,tot,c,df,(2*df)**.5))
if __name__=='__main__':
    for N in(2,3):
        for R in(0,1): test(R,N,[5]*60,1000,0)
    M=4000; w=W(M,[AX[0]]*3,1); a=w.ask(((0,AX[2]),(1,AX[2]))); b=w.ask(((1,AX[2]),(2,AX[2]))); import copy
    for name,ks,sg in(('XXX',(0,0,0),1),('XYY',(0,1,1),-b),('YXY',(1,0,1),-a*b),('YYX',(1,1,0),-a)):
        v=copy.deepcopy(w); r=1
        for i,k in enumerate(ks): r=r*v.ask(((i,AX[k]),))
        print('remainder handed over, three-body count: signed mean of',name,(sg*r).mean())
