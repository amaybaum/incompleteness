import numpy as np
from itertools import product
q=3
# ---- P1 all cases, lattice, cube cone and round cone
def cone(kind):
    bad=n=0
    for e in product((-1,0,1),repeat=2):
        if e==(0,0): continue
        for y in product(range(-6,7),repeat=2):
            if y==(0,0): continue
            if kind=="cube":
                hit=any(max(abs(t*e[0]-y[0]),abs(t*e[1]-y[1]))<=t for t in range(0,80))
                pred=all(e[i]==0 or e[i]*y[i]>=0 for i in (0,1))
            else:
                l=(e[0]**2+e[1]**2)**.5; hit=any(((t*e[0]-y[0])**2+(t*e[1]-y[1])**2)<=t*t*(e[0]**2+e[1]**2) for t in range(0,80))
                pred=e[0]*y[0]+e[1]*y[1]>0
            bad+=hit!=pred;n+=1
    return n,bad
print("P1 cube cone (cases, disagreements)",cone("cube")," round cone",cone("round"))
# ---- KICK contacts on a line, linear forms
class W:
    def __init__(s,n): s.n=n;s.u=0;s.F=[]
    def new(s): s.u+=1;v=np.zeros(s.n,int);v[s.u-1]=1;return v
    def known(s,v):
        M=np.array(s.F+[v]) if s.F else np.array([v])
        return rank(np.array(s.F)) == rank(M) if s.F else not v.any()
def rank(M):
    M=M.copy()%q;r=0
    for c in range(M.shape[1]):
        p=[i for i in range(r,len(M)) if M[i,c]]
        if not p: continue
        M[[r,p[0]]]=M[[p[0],r]];M[r]=M[r]*M[r,c]%q
        for i in range(len(M)):
            if i!=r and M[i,c]: M[i]=(M[i]-M[i,c]*M[r])%q
        r+=1
        if r==len(M): break
    return r
def world(case,D=0,L=None,T=60,r=2,launch=None,mark=False):
    """line; record asked at tick 0 at site 0; its token (now holding p) flies right at speed 1. Insiders catch whatever pair or token stands in B at site r and ask it with fresh tokens.
    case: free | sharedstream | sidestream | outpost at D | pursuer launched `launch` ticks after (speed 1, stops at will) | ring of L sites"""
    w=W(400);z=np.zeros(400,int);x,p=w.new(),w.new();fx=x;w.F.append(x)              # reading shows x
    waste=[1 if case!="sharedstream" else 1,p];caught=None                             # position after moving
    stream=[]                                                                          # pairs [pos,x,p], speed -1, x known, p unknown
    if case in("sharedstream","sidestream"): stream=[[k,z,w.new()] for k in range(3,2*T,2)]
    for t in range(1,T+1):
        if case=="sharedstream" and not mark:
            for s in stream:
                if s[0]==waste[0]: w.F.append(s[1]);s[2],waste[1]=waste[1],s[2]       # contact: shows x, exchanges
        for s in stream:
            if s[0]==r-2:                                                               # inside B: turn it, ask it
                w.F.append(s[2])
        if case=="outpost" and waste[0]==D: h=[z,w.new()];h[1],waste[1]=waste[1],h[1];w.F.append(h[1])   # outpost pair takes it, turned and asked
        if case=="pursuer" and t>=launch+1:
            if t-launch-1>=waste[0]: w.F.append(waste[1])
        if case=="ahead" and waste[0]==D: w.F.append(waste[1])
        if case=="ring" and waste[0]%L==0: w.F.append(waste[1])
        if w.known(x) and w.known(p): return t
        waste[0]+=1
        for s in stream: s[0]-=1
    return None
print("free exit",world("free",T=60),"| stream in its own lane",world("sidestream"),"| stream shares the lane: opened at tick",world("sharedstream"),"| same, used cells marked closed",world("sharedstream",mark=True))
print("outpost at D: opened at tick",{D:world("outpost",D) for D in(5,10,20,40)},"| pursuer at top speed, sent 1 / 5 ticks later",world("pursuer",launch=1),world("pursuer",launch=5))
print("ring of L sites: opened at tick",{L:world("ring",L=L) for L in(5,10,20,40)})
# ---- P4
w=0;n=0
for L in range(3,13):
    for v in product(range(-3,4),repeat=3):
        if v==(0,0,0): continue
        t=next(t for t in range(1,10**6) if all(t*a%L==0 for a in v));w+=t>L;n+=1
print("P4 torus: speeds and sizes",n,"returns later than L ticks:",w)
# ---- P5 scattering, mean free path 5, region radius 3, start at its edge flying outward
g=np.random.default_rng(1)
for d in (1,2,3):
    M=8000;pos=np.zeros((M,d));pos[:,0]=3.01;vel=np.zeros((M,d));vel[:,0]=1;back=np.zeros(M,bool);out=[]
    for t in range(1,20001):
        pos+=vel;hit=g.random(M)<.2
        k=hit.sum();u=g.normal(size=(k,d));vel[hit]=u/np.linalg.norm(u,axis=1)[:,None]
        back|=(pos**2).sum(1)<=9
        if t in(20,200,2000,20000): out.append(round(float(back.mean()),3))
    print("P5 dimension",d,"share back in B after 20,200,2000,20000 ticks",out,"| control no scattering: 0 by construction")
# ---- P6 HPP gas, one-to-one, collisions; reversal inside radius rho
def C(s):
    a=(s[0]&s[2]&~s[1]&~s[3]);b=(s[1]&s[3]&~s[0]&~s[2]);f=a|b;return s^f
def Mv(s): return np.stack([np.roll(s[0],1,0),np.roll(s[1],1,1),np.roll(s[2],-1,0),np.roll(s[3],-1,1)])
def Phi(s): return Mv(C(s))
S=61;X,Y=np.indices((S,S))-30;dist=abs(X)+abs(Y);r=3
for tau in (5,10):
    res={}
    for rho in (0,r,r+tau-3,r+tau-2,r+tau-1,r+tau,r+tau+1,29):
        ok=0
        for k in range(100):
            s0=g.random((4,S,S))<.35;s=s0.copy()
            for _ in range(tau): s=Phi(s)
            m=dist<=rho;R=C(s[[2,3,0,1]]);s=np.where(m,R,s)
            for _ in range(tau): s=Phi(s)
            b=C(s)[[2,3,0,1]]
            ok+=(b[:,dist<=r]==s0[:,dist<=r]).all()
        res[rho]=ok
    print("P6 HPP gas, r=3, tau",tau,"B exactly restored in % of 100 runs, by radius of reversal",res,"| r+tau =",r+tau)
