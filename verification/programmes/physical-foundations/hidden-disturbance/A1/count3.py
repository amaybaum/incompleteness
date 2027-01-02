"""Numbers of the report: three bodies, tilted and cosine preparations, one-body chances, cosine walls, full equations of motion."""
from poles import *
from math import pi
M=40000
def three(h,kick=None,tie=False):
    S=fresh(M,[AX[0]]*3); a=contact(S,((0,AX[2]),(1,AX[2])),h,kick); pre=(side(S,0,AX[0])*side(S,1,AX[0])*side(S,2,AX[0])).mean()
    b=contact(S,((1,AX[2]),(2,AX[2])),h,kick)
    def sd(i,k):
        x=S[1][:,i] @ AX[k]; return np.where(abs(x)>1e-6,np.sign(x),rng.choice((-1,1),M))
    X=[sd(i,0) for i in range(3)]; Y=[sd(i,1) for i in range(3)]
    T=[X[0]*X[1]*X[2],X[0]*Y[1]*Y[2],Y[0]*X[1]*Y[2],Y[0]*Y[1]*X[2]]
    return a,b,pre,T
for h in(1,-1):
    a,b,pre,T=three(h); sg=[1,h*b,(-1 if h==1 else -1)*a*b*1,h*a]
    print('h=%+d: <XXX> after one contact %.3f, after two %.3f; b*<XYY> %.3f, a*b*<YXY> %.3f, a*<YYX> %.3f'%(h,pre,T[0].mean(),(b*T[1]).mean(),(a*b*T[2]).mean(),(a*T[3]).mean()))
    c=T[0]+sum(s*t for s,t in zip(sg[1:],T[1:])); print('   sum XXX%+db.XYY-ab.YXY%+da.YYX takes the values'%(h,h),sorted(set(c)))
k=lambda M:rng.choice((0.,pi),M); a,b,pre,T=three(1,k); print('two-valued device (kick 0 or pi): XXX %.2f, others %.2f %.2f %.2f'%(T[0].mean(),(b*T[1]).mean(),(a*b*T[2]).mean(),(a*T[3]).mean()))
c=[(2/pi)*(1 if j%4==1 else -1)/j for j in range(1,4001,2)]
print('n bodies in a chain, exact series 2*sum c_n^N, N=2..5:',[round(2*sum(x**N for x in c),4) for N in(2,3,4,5)])
# tilted preparations in the plane
for g in(0,30,60,90):
    n=np.array([np.cos(g*pi/180),np.sin(g*pi/180),0]); S=fresh(M,[n,AX[0]]); x0=(side(S,0,AX[0])*side(S,1,AX[0])).mean(); contact(S,((0,AX[2]),(1,AX[2])),1)
    print('tilt %2d: <XX> before ZZ %.2f, after %.3f (1-2|g|/180=%.3f, cos=%.3f)'%(g,x0,(side(S,0,AX[0])*side(S,1,AX[0])).mean(),1-2*g/180,np.cos(g*pi/180)))
# cosine preparations
def cosv(n,M):
    n=np.array(n,float); r=np.sqrt(rng.random(M)); f=rng.random(M)*2*pi; u=unit(np.cross(n,[.3,.5,.8])); w=np.cross(n,u)
    return np.sqrt(1-r*r)[:,None]*n+(r*np.cos(f))[:,None]*u+(r*np.sin(f))[:,None]*w
n=unit(np.array([1.,2,2])); m=unit(np.array([2.,-1,2])); v=cosv(n,M*4); print('cosine wall, one body: mean answer %.3f, n.m=%.3f'%(np.sign(v @ m).mean(),n @ m))
for A,B in((AX[0],AX[0]),(unit(np.array([2.,1,0])),unit(np.array([3.,-1,0])))):
    S=fresh(M*4,[AX[0]]*2); S[0][:,0]=cosv(A,4*M); S[0][:,1]=cosv(B,4*M); xx=(side(S,0,AX[0])*side(S,1,AX[0])).mean(); t=contact(S,((0,AX[2]),(1,AX[2])),1); z=side(S,0,AX[0])*side(S,1,AX[0])
    print('cosine, two bodies: <XX> before %.3f; after, with ZZ=+ and -: %.3f %.3f; rule (xx+t yy)/2: %.3f %.3f; half of it: %.3f %.3f'%(xx,(z*(t>0)).mean(),(z*(t<0)).mean(),*[q*(A[0]*B[0]+s*A[1]*B[1])/2 for q in(1,.5) for s in(1,-1)]))
S=fresh(M,[AX[0]]*2); zz=((0,AX[2]),(1,AX[2])); contact(S,zz,1); contact(S,((0,AX[0]),),1); q=(side(S,0,AX[0])*side(S,1,AX[0])).mean(); contact(S,zz,1)
print('two bodies, ZZ then X1: <XX> %.3f; after one more ZZ: %.3f'%(q,(side(S,0,AX[0])*side(S,1,AX[0])).mean()))
# linked pair, turned questions: S
S=fresh(M,[AX[0]]*2); contact(S,((0,AX[2]),(1,AX[2])),-1); ok=S[0][:,0,2]*S[0][:,1,2]>0
def C(a,b): f=lambda i,g:np.sign(S[1][:,i] @ np.array([np.cos(g),np.sin(g),0])); return (f(0,a)*f(1,b))[ok].mean()
print('linked pair: S = %.3f; agreement at 45 degrees %.3f (cos 0.707)'%(C(0,-pi/4)+C(0,pi/4)+C(pi/2,-pi/4)-C(pi/2,pi/4),C(0,-pi/4)))
for name,hand,jit in(('lost',0,0),('handed over',1,0),('handed over, then cosine scatter',1,1)):
    def C(a,b):
        f=rng.random(M)*2*pi; g=-f; s=np.sign(np.cos(f-a))
        if hand: g=-(a+pi*(s<0))+(jit*np.arcsin(2*rng.random(M)-1))
        r=np.sign(np.cos(g-b)); return (s*r).mean(),r.mean()
    c=[C(0,-pi/4),C(0,pi/4),C(pi/2,-pi/4),C(pi/2,pi/4)]; print('pair, remainder %s: S = %.3f; largest far average %.3f'%(name,c[0][0]+c[1][0]+c[2][0]-c[3][0],max(abs(x[1]) for x in c)))
# noise against pull: du = r tanh(u) dt + dW, start z=0.5
for r in(.5,1,3):
    u=np.full(4000,np.arctanh(.5)); dt=.02
    for _ in range(1000): u+=r*np.tanh(u)*dt+rng.normal(size=4000)*dt**.5
    g=(np.arange(20000)+.5)/20000; w=(1-g*g)**(r-1); print('noise, r=%.1f: chance of + from z=1/2: sample %.3f, formula %.3f (linear rule 0.75)'%(r,(u>0).mean(),.5+.5*w[g<.5].sum()/w.sum()))
# full equations: ds/dt = -s x B - lam s x (s x B), B_i = K s_z z (pull), then product reading g P z1 z2
def rot(s,n,t): o=np.zeros_like(s)+n; return s*np.cos(t)[:,None]+np.cross(o,s)*np.sin(t)[:,None]+(s @ n)[:,None]*o*(1-np.cos(t))[:,None]
def real(lam,eps,G,N=2000):
    s=[unit(AX[0]+eps*rng.normal(size=(N,3))) for _ in range(3)]; dt=.02
    for i,j in((0,1),(1,2)):
        for b in(i,j):
            f=lambda v:(lambda B:-np.cross(v,B)/lam-np.cross(v,np.cross(v,B)))(v[:,2:3]*AX[2])
            for _ in range(int(G/dt)): k1=f(s[b]); k2=f(s[b]+dt/2*k1); s[b]=unit(s[b]+dt*k2)
        t=rng.normal(size=N)*4; z1,z2=s[i][:,2].copy(),s[j][:,2].copy(); s[i]=rot(s[i],AX[2],t*z2); s[j]=rot(s[j],AX[2],t*z1)
        if j==1: pre=np.sign(s[0][:,0]*s[1][:,0]*s[2][:,0]).mean()
    return pre,np.sign(s[0][:,0]*s[1][:,0]*s[2][:,0]).mean(),abs(s[1][:,2]).mean()
for lam in(1,10,100): print('equations of motion, damping/precession %d: <XXX> after one contact %.3f, after two %.3f; mean |z| %.4f'%(lam,*real(lam,.01,11)))
