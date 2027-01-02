"""World P ('poles'). Body: a unit vector, kept as big part b and infinitesimal rest d (unit, perpendicular to b).
Contact with axis n: the easy axis pulls the body to the pole on its own side (side read from b, or from d if b is level); then the
product reading H = g P z1 z2 turns body 1 by t*sign(z2) and body 2 by h*t*sign(z1) about the axis, t unknown.
h=+1: ordinary reciprocity (like bodies). h=-1: control, mirror-handed partner. A single reading turns the body by t."""
import numpy as np, itertools, sys
rng=np.random.default_rng(7); AX=np.eye(3); E=1e-9
unit=lambda v:v/np.linalg.norm(v,axis=-1,keepdims=True)
def fresh(M,dirs):
    b=np.tile(np.array(dirs,float),(M,1,1)); r=rng.normal(size=b.shape); return [b,unit(r-(r*b).sum(-1,keepdims=True)*b)]
def side(S,i,n):
    c=S[0][:,i] @ n; return np.sign(np.where(abs(c)>E,c,S[1][:,i] @ n))
def pull(S,i,n):
    s=side(S,i,n); p=S[0][:,i]-np.outer(S[0][:,i] @ n,n); q=S[1][:,i]-np.outer(S[1][:,i] @ n,n)
    d=np.where((np.linalg.norm(p,axis=1)>1e-6)[:,None],p,q); S[0][:,i]=s[:,None]*n; S[1][:,i]=unit(d); return s
def turn(S,i,n,t):
    t=np.broadcast_to(t,(len(S[0]),))[:,None]
    for A in S:
        v=A[:,i]; A[:,i]=v*np.cos(t)+np.cross(n,v)*np.sin(t)+np.outer(v @ n,n)*(1-np.cos(t))
def contact(S,q,h=1,kick=None):
    """q=((body,axis),) or ((body,axis),(body,axis)); returns the record"""
    M=len(S[0]); t=rng.uniform(0,2*np.pi,M) if kick is None else kick(M)
    s=[pull(S,i,n) for i,n in q]
    if len(q)==1: turn(S,q[0][0],q[0][1],t); return s[0]
    turn(S,q[0][0],q[0][1],t*s[1]); turn(S,q[1][0],q[1][1],h*t*s[0]); return s[0]*s[1]
P=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1.,-1]).astype(complex)]
def op(q,N,h):      # quantum question; for h=+1 every second body is its mirror image (Y -> -Y)
    O=np.eye(1)
    for i in range(N):
        m=np.eye(2)
        for j,n in q:
            if j==i: m=sum((n[k]*(-1 if k==1 and h==1 and i==1 else 1))*P[k] for k in range(3))
        O=np.kron(O,m)
    return O
if __name__=='__main__':
    h=int(sys.argv[1]); R=int(sys.argv[2]); M=3000; worst=0; bad=0; L=4; big=[]
    Q=[((i,AX[k]),) for i in(0,1) for k in range(3)]+[((0,AX[a]),(1,AX[b])) for a in range(3) for b in range(3)]
    dirs=[s*AX[k] for k in range(3) for s in(1,-1)]
    for r in range(R):
        a,b=dirs[rng.integers(6)],dirs[rng.integers(6)]; plan=[Q[j] for j in rng.choice(15,L,p=[1/30]*6+[.8/9]*9)]
        S=fresh(M,[a,b]); code=np.zeros(M,int)
        for q in plan: code=2*code+(contact(S,q,h)>0)
        f=np.bincount(code,minlength=2**L)/M
        I=np.eye(4); rho=(I+op(((0,a),),2,h)) @ (I+op(((1,b),),2,h))/4; p=[]
        for w in itertools.product((-1,1),repeat=L):
            K=rho
            for s,q in zip(w,plan): pr=(I+s*op(q,2,h))/2; K=pr @ K @ pr
            p.append(K.trace().real)
        p=np.array(p); bad+=int(M*f[p<1e-9].sum()); ok=p>1e-9; z=(M*(f[ok]-p[ok])**2/p[ok]).sum(); big.append((z-(ok.sum()-1))/max(1,np.sqrt(2*(ok.sum()-1))))
    print('h=%+d: %d random plans of %d contacts, two bodies, %d runs each: runs with a record the table forbids: %d; chi-square excess mean %.2f, max %.1f'%(h,R,L,M,bad,np.mean(big),max(big)))
