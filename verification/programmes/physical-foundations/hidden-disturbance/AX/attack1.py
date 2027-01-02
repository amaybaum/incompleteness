# AX: independent checks of A1 (world P). Own code except part F2, which uses A1's class W.
import sys,os,itertools; import numpy as np
from math import pi,factorial
rng=np.random.default_rng(11); sg=np.sign; ax=np.eye(3)
def unit(v): return v/np.linalg.norm(v,axis=-1,keepdims=True)
# ---- ideal map: body = (axis a, pole sign p, leaning d (unit vector at right angles)); questions along the axes only
def fresh(M,axes): 
    B=[]
    for a in axes:
        f=rng.random(M)*2*pi; d=np.zeros((M,3)); d[:,(a+1)%3]=np.cos(f); d[:,(a+2)%3]=np.sin(f); B.append([a,np.ones(M),d])
    return B
def rot(d,a,t): 
    o=d.copy(); b,c=(a+1)%3,(a+2)%3; o[:,b]=np.cos(t)*d[:,b]-np.sin(t)*d[:,c]; o[:,c]=np.sin(t)*d[:,b]+np.cos(t)*d[:,c]; return o
def pull(b,a):
    if b[0]!=a: p=sg(b[2][:,a]); d=np.zeros_like(b[2]); d[:,b[0]]=b[1]; b[:]=[a,p,d]
    return b[1]
def ask(B,q,h=1):
    M=len(B[0][1]); t=rng.random(M)*2*pi; s=[pull(B[i],a) for i,a in q]
    if len(q)==1: (i,a),=q; B[i][2]=rot(B[i][2],a,t); return s[0]
    (i,a),(j,b)=q; B[i][2]=rot(B[i][2],a,t*s[1]); B[j][2]=rot(B[j][2],b,h*t*s[0]); return s[0]*s[1]
S=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1,-1]).astype(complex)]
def O(q):
    m=[np.eye(2)]*2
    for i,a in q: m[i]=S[a]*(-1 if i==1 and a==1 else 1)      # mirror image of body 2
    return np.kron(*m)
Q=[((i,a),) for i in (0,1) for a in range(3)]+[((0,a),(1,b)) for a in range(3) for b in range(3)]
Pj={(k,s):(np.eye(4)+s*O(q))/2 for k,q in enumerate(Q) for s in (-1,1)}; nm=[('XYZ'[q[0][1]]+str(q[0][0]+1)) if len(q)==1 else 'XYZ'[q[0][1]]+'XYZ'[q[1][1]] for q in Q]
def compare(prep,plan,M):
    B=fresh(M,prep); c=np.zeros(M,int)
    for k in plan: c=2*c+(ask(B,Q[k])>0)
    f=np.bincount(c,minlength=2**len(plan)); r=Pj[prep[0],1] @ Pj[3+prep[1],1]; K=[r]
    for k in plan: K=[Pj[k,s] @ x @ Pj[k,s] for x in K for s in (-1,1)]
    p=np.array([x.trace().real for x in K]); ok=p>1e-9
    return f[~ok].sum(),((f[ok]-M*p[ok])**2/(M*p[ok])).sum(),ok.sum()-1
print('== A. order of failure, two bodies, every first contact (X, Y, Z frames; preparations XX, XZ)')
for L,M in ((1,300),(2,300),(3,24)):
    r=[(pr,pl)+compare(pr,pl,M) for pr in ((0,0),(0,2)) for pl in itertools.product(range(15),repeat=L)]
    bad=[x for x in r if x[2]>0]; c=sum(x[3] for x in r if not x[2]); n=sum(x[4] for x in r if not x[2])
    print(L,'contacts:',len(r),'plans, with forbidden records',len(bad),'| rest: chi-square %.0f for %d (spread %.0f)'%(c,n,(2*n)**.5),[ 'XYZ'[x[0][0]]+'XYZ'[x[0][1]]+':'+' '.join(nm[k] for k in x[1]) for x in bad[:4]])
print('== B. chain of n: A1 series against zigzag numbers E(n-1)/(n-1)!')
E=[1,1,1,2,5,16,61]
for n in range(2,7): print(n,round(2*sum(((2/pi)*(1 if k%4==1 else -1)/k)**n for k in range(1,20001,2)),6),round(E[n-1]/factorial(n-1),6),end=' | ')
print('\n   signed sum for all quadrants: theta_i=(n_i+u_i) quarter turns, sum of u is 1 or 2:',{round((2**1.5*np.exp(1j*(3*pi/4-k*pi/2))).real,9) for k in (1,2)})
print('== C. one contact on bodies out of line by g degrees: XX left =',{g:round(1-2*g/180,3) for g in (1,5,10)},' quantum size cos g =',{g:round(np.cos(g*pi/180),4) for g in (1,5,10)})
print('== D. same contact repeated, A1 equation dz/dt=z(1-z^2), no noise: u=z/sqrt(1-z^2) grows by e^T; leaning .01, T=11')
M=20000
for n in (1,2,3):
    u=.01*abs(rng.normal(size=M))*np.exp(11*n); r=1/u; th=rng.random(M)*2*pi; ux=r*np.cos(th)*np.exp(11); x=abs(ux)/np.sqrt(1+ux**2)
    print(n,'times ZZ, then X for the same time: median |x| %.5f; share with |x|>0.9: %.3f'%(np.median(x),(x>.9).mean()))
print('== E. pull and reading at the same time (constant coupling) instead of pull first, reading afterwards')
for T in (11,20):
    u1,u2=[.01*abs(rng.normal(size=M)) for _ in 'ab']; L1,L2=[np.arcsinh(u*np.exp(T))-np.arcsinh(u) for u in (u1,u2)]; gP=rng.normal(size=M)*4/np.median(L1)
    print('T=%d: XX after one ZZ on X+X+: %.3f (pull first: 1)'%(T,(sg(np.cos(gP*L1))*sg(np.cos(gP*L2))).mean()))
print('== F1. helper body instead of a device: H = g x1 z2, fixed known strength, helper at +Y')
def R(v,n,t): t=np.broadcast_to(t,(len(v),))[:,None]; return v*np.cos(t)+np.cross(n,v)*np.sin(t)+np.outer(v @ n,n)*(1-np.cos(t))
def pullreal(v,n,T):
    z=v @ n; p=v-np.outer(z,n); return unit(np.outer(np.exp(T)*z,n)+p)        # exact solution of the strong-friction equation
eps=.001; b1=unit(ax[2]+eps*rng.normal(size=(M,3))); h=unit(ax[1]+eps*rng.normal(size=(M,3)))
b1=pullreal(b1,ax[0],11.); x1=b1 @ ax[0]; z2=h @ ax[2]; b1=R(b1,ax[0],pi/2*z2); h=R(h,ax[2],pi/2*x1)   # x1 and z2 are constant during the contact
xh=-sg(h @ ax[0]); xb=sg(b1 @ ax[0]); b1=pullreal(b1,ax[2],15.)
print('helper tells X1 correctly: %.4f; Z1 afterwards still +: %.4f (exclusion demands 0.5)'%((xh==sg(x1)).mean(),(b1 @ ax[2]>.9).mean()))
print('== G. handing over')
def near(a,M):                                             # pair with angles f,-f; near question at angle a, remainder to the far body
    f=rng.random(M)*2*pi; s=np.where(np.cos(f-a)>0,1,-1); return s,-(a+pi*(s<0))
c={}
for a in (0,pi/2):
    for b in (-pi/4,pi/4): s,g=near(a,4000); r=sg(np.cos(g-b)); c[a,b]=(s*r).mean(); assert abs(r.mean())<.06
print('pair, handed over whole: correlations',[float(v) for v in c.values()],'S =',float(c[0,-pi/4]+c[0,pi/4]+c[pi/2,-pi/4]-c[pi/2,pi/4]))
x=np.linspace(0,pi/2,7)[1:-1]; d=(np.arange(200000)+.5)/200000*pi-pi/2; w=np.cos(d)/2*pi/200000
print('cosine scatter gives exactly cos x: largest error %.1e'%max(abs((w*sg(np.cos(y+d))).sum()-np.cos(y)) for y in x))
bad=0
for ks in itertools.product((0,1),repeat=3):
    if sum(ks)%2: continue
    for order in itertools.permutations(range(3)):
        t=rng.random((3,3000))*2*pi; t[2]=-t[0]-t[1]; r=np.ones(3000); rest=np.zeros(3000)
        for i in order:
            th=t[i]+rest-ks[i]*pi/2; s=sg(np.cos(th)); rest=th-pi*(s<0); r*=s      # rounded; remainder passed on
        bad+=(r!=(1 if sum(ks)==0 else -1)).sum()
print('three bodies, XXX XYY YXY YYX, all 6 orders, 3000 runs each: wrong products',bad)
for a in (0,pi/3):
    s,g=near(a,M); lean=.001*np.cos(g); turnangle=2/.001*lean; print('message: near question at %d degrees -> helper answer + in %.3f of runs'%(round(a*180/pi),(np.cos(turnangle)>0).mean()))
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','A1')); import remainder as Rm
worst=[];M=1500
qs=[((i,Rm.AX[k]),) for i in (1,2) for k in range(3)]+[((1,Rm.AX[a]),(2,Rm.AX[b])) for a in range(3) for b in range(3)]
for n in range(40):
    plan=[qs[j] for j in rng.integers(0,15,4)]; F=[]
    for nearq in (0,1):
        w=Rm.W(M,[Rm.AX[0]]*3,1); w.ask(((0,Rm.AX[2]),(1,Rm.AX[2]))); w.ask(((0,Rm.AX[nearq]),)); c=np.zeros(M,int)
        for q in plan: c=2*c+(w.ask(q)>0)
        F.append(np.bincount(c,minlength=16))
    a,b=F; k=(a+b)>0; x2=((a-b)[k]**2/(a+b)[k]).sum(); worst.append((x2-(k.sum()-1))/max(1,(2*(k.sum()-1))**.5))
print('silence with listed contacts only, 40 far plans with a helper (4 contacts), near X1 against Y1: chi-square excess mean %.2f, largest %.1f'%(np.mean(worst),max(worst)))
