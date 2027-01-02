"""IC, part 2: world J written anew from A1's words; conditional contact; the advice 'different spreads act alike'."""
import numpy as np
rng=np.random.default_rng(5); E=np.eye(3)
class J:                                     # one run. body: [axis k, sign s, leaning l]; twists counted about the body's own pole s*e_k
    def __init__(w,st): w.b=[[k,s,w.perp(k)] for k,s in st]; w.g=[{i} for i in range(len(st))]
    @staticmethod
    def rot(v,n,t): return v*np.cos(t)+np.cross(n,v)*np.sin(t)+n*(n @ v)*(1-np.cos(t))
    def perp(w,k): v=rng.normal(size=3); v[k]=0; return v/np.linalg.norm(v)
    def tw(w,i,t): k,s,l=w.b[i]; w.b[i][2]=w.rot(l,s*E[k],t)
    def move(w,i,k):
        a,s,l=w.b[i]
        if a==k: return s
        c=l[k]; z=int(np.sign(c)) if abs(c)>1e-9 else int(rng.choice((-1,1))); e=z*E[k]; n=s*E[a]
        d=np.arctan2(np.cross(e,l) @ n,e @ l); rest=w.g[i]-{i}
        if rest: w.tw(min(rest),d)                       # the partner gets what this body loses: the total stays
        for j in rest: w.g[j]=rest
        w.b[i]=[k,z,n.copy()]; w.g[i]={i}; return z
    def one(w,i,k):
        z=w.move(i,k); T=rng.uniform(0,2*np.pi)
        if len(w.g[i])>1:
            for j in w.g[i]: w.tw(j,rng.uniform(0,2*np.pi)); w.g[j]={j}
        w.tw(i,T); return z
    def two(w,i,j,k):
        a=w.move(i,k); b=w.move(j,k); T=rng.uniform(0,2*np.pi); w.tw(i,T); w.tw(j,-T); u=w.g[i]|w.g[j]
        for m in u: w.g[m]=u
        return a*b
    def turn(w,i):                                       # new X = old Y, new Y = - old X, Z stays
        f=lambda v:np.array([v[1],-v[0],v[2]]); k,s,l=w.b[i]; v=f(s*E[k]); m=int(np.argmax(abs(v))); w.b[i]=[m,int(np.sign(v[m])),f(l)]
M=2500; X,Y,Z=0,1,2
def av(f): return np.mean([f() for _ in range(M)])
def sr(mode):
    w=J([(X,1)]*3); n=w.two(1,2,Z); w.turn(0)
    if mode=='singles': return n*w.one(0,Y)*w.one(1,Y)*w.one(2,Y)
    if mode=='after XX': w.two(0,1,X)
    return n*w.two(0,1,Y)*w.one(2,Y)
print('E. world J, X+ on all, ZZ of 2,3 read, body 1 turned; note*YY(1,2)*Y(3):',{m:round(av(lambda:sr(m)),2) for m in ('singles','alone','after XX')})
def three(L,sg):
    w=J([(X,1)]*3); n=w.two(0,1,Z); m=w.two(1,2,Z); v=w.one(0,L[0])*w.one(1,L[1])*w.one(2,L[2]); return v*sg(n,m)
print('   XXX, XYY, YXY, YYX:',[round(av(lambda:three(L,g)),2) for L,g in (((X,X,X),lambda n,m:1),((X,Y,Y),lambda n,m:m),((Y,X,Y),lambda n,m:n*m),((Y,Y,X),lambda n,m:n))])
def partner(order,k):
    w=J([(X,1)]*4); a=[w.two(0,1,q) for q in range(3)]; b=[w.two(2,3,q) for q in range(3)]; c={q:w.two(0,2,q) for q in order}
    return (1-c[k]*a[k]*b[k]*w.one(1,k)*w.one(3,k))/2
for o in ((0,1,2),(2,0,1)): print('   partner tests, order','XYZ'[o[0]]+'XYZ'[o[1]]+'XYZ'[o[2]],'failures X,Y,Z:',[round(av(lambda:partner(o,k)),2) for k in range(3)])
# conditional contact f=(1+z1)z2/2, body 1 starts X+ ; what does the record fix?
def cond(kind,turns):
    w=J([(X,1),(X,1)]); z1=w.move(0,Z); z2=w.move(1,Z); P=rng.uniform(0,2*np.pi*turns); f=(1+z1)*z2//2
    if kind=='recoil': w.tw(0,z1*P*z2/2); w.tw(1,z2*P*(1+z1)/2)           # slope of f, about the fixed axis; sign turns it into the own-pole count
    elif z1>0: w.tw(0,P); w.tw(1,-P)
    k,s,l=w.b[0]; return f,z1,l
for kind,t in (('exchange',1),('recoil',1),('recoil',2)):
    R=[cond(kind,t) for _ in range(M)]; out={}
    for f in (-1,0,1): r=[q for q in R if q[0]==f]; out[f]=[abs(round(np.mean([q[1] for q in r]),2))]+[abs(round(np.mean([np.sign(q[2][k]) if abs(q[2][k])>1e-9 else 0 for q in r]),2)) for k in (X,Y)]
    print('F. conditional contact,',kind,', device unknown over',t,'turn(s): record -> size of <Z1>,<X1>,<Y1>:',out)
# advice: fair mixtures X+/X- and Z+/Z-, device with arrow m, answer sign((s+m).n)
n=np.array([.9,0,(1-.81)**.5]); dev=rng.normal(size=(200000,3)); dev/=np.linalg.norm(dev,axis=1)[:,None]
ans=lambda s,m:np.sign((m+s) @ n)
print('G. one body read by a threshold device; answers agree with n? mean for X+ with an even device %.3f (n_x = %.3f)'%(ans(E[0],dev).mean(),n[0]))
t=.6; v=np.array([-n[2],0,n[0]]); m=t*n+(1-t*t)**.5*v
print('   mixture X+/X- and mixture Z+/Z-: even device %.3f %.3f; device with one prepared arrow %.0f %.0f'%(*[(ans(E[k],dev).mean()+ans(-E[k],dev).mean())/2 for k in (0,2)],*[(ans(E[k],m)+ans(-E[k],m))/2 for k in (0,2)]))
