import numpy as np, itertools
rng=np.random.default_rng(4)
S=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1.+0j,-1])];I=np.eye(2)
def op(n,d):
    m=np.eye(1)
    for c in range(n):m=np.kron(m,d.get(c,I))
    return m
def q(a):return sum(x*s for x,s in zip(a,S))
def ru():
    v=rng.normal(size=4);v/=np.linalg.norm(v);return v[0]*I+1j*q(v[1:])
def ax():v=rng.normal(size=3);return v/np.linalg.norm(v)
def proj(n,c,a,v):return op(n,{c:(I+(1-2*v)*q(a))/2})
class W:   # many starting numbers w at once; records in the order dict: name->(cell,axis)
    def __init__(s,n,M):s.n=n;s.psi=np.zeros(2**n,complex);s.psi[0]=1;s.w=(np.arange(M)+.5)/M;s.R={};s.v={}
    def p0(s,name):        # chance of 0 for each run, given the other present records
        ks=[k for k in s.R if k!=name];code=np.zeros(len(s.w),int)
        for k in ks:code=2*code+s.v[k]
        out=np.zeros(len(s.w))
        for z in np.unique(code):
            f=s.psi
            for i,k in enumerate(ks):f=proj(s.n,*s.R[k],z>>(len(ks)-1-i)&1)@f
            out[code==z]=np.linalg.norm(proj(s.n,*s.R[name],0)@f)**2/np.linalg.norm(f)**2
        return out
    def make(s,name,c,a):
        s.R[name]=(c,a);p=s.p0(name);v=(s.w>=p).astype(int);s.w=np.where(v==0,s.w/np.maximum(p,1e-300),(s.w-p)/np.maximum(1-p,1e-300));s.v[name]=v
    def drop(s,name):
        p=s.p0(name);s.w=np.where(s.v[name]==0,s.w*p,p+(1-p)*s.w);del s.R[name];del s.v[name]
    def check(s):          # largest deviation of shares from |P_r psi|^2, and of w from evenness (quarters)
        ks=list(s.R);d=0
        for z in itertools.product((0,1),repeat=len(ks)):
            f=s.psi;m=np.ones(len(s.w),bool)
            for k,x in zip(ks,z):f=proj(s.n,*s.R[k],x)@f;m&=s.v[k]==x
            P=np.linalg.norm(f)**2;d=max(d,abs(m.mean()-P))
            for j in range(4):d=max(d,abs((m&(s.w>=j/4)&(s.w<(j+1)/4)).mean()-P/4))
        return d
def contact(n,c,a,t,b):return proj(n,c,a,0)+proj(n,c,a,1)@op(n,{t:q(b)})
def perp(a):v=np.cross(a,ax());return v/np.linalg.norm(v)
M=4000;worst=0;chg=0;und=0;dist=0;rt=0;mk=0
for tr in range(250):
    s=W(4,M)
    for c in range(4):s.psi=op(4,{c:ru()})@s.psi
    log=[];w0=s.w.copy();live={}
    for st in range(10):
        before={k:v.copy() for k,v in s.v.items()};z=rng.random()
        if live and z<.4:                                  # undo the contact of any present record, in any order
            k=list(live)[rng.integers(len(live))];U,cells=live[k]
            hit=[k]+[x for x in s.R if x!=k and s.R[x][0] in cells];und+=1;made=None
        else:
            c,t=rng.choice(4,2,replace=False);a=ax();b=ax();U=contact(4,c,a,t,b)@op(4,{c:ru()});cells=(c,t)
            hit=[x for x in s.R if s.R[x][0] in cells];made=('r%d'%st,t,perp(b));dist+=len(hit)
        hit=sorted(hit);rec=[(x,)+s.R[x] for x in hit]
        for x in hit:s.drop(x);live.pop(x,None)
        s.psi=U @ s.psi
        if made:s.make(*made);live[made[0]]=(U.conj().T,cells);mk+=1
        log.append((U,rec,made))
        chg+=sum((before[x]!=s.v[x]).sum() for x in s.v if x in before);worst=max(worst,s.check())
    for U,rec,made in reversed(log):                        # the inverse law, step by step
        if made:s.drop(made[0])
        s.psi=U.conj().T @ s.psi
        for r in reversed(rec):s.make(*r)
    rt=max(rt,abs(s.w-w0).max())
print('sequences 250, made',mk,'undone',und,'disturbed without undoing',dist,'| kept values changed',chg,'| worst deviation of shares/evenness',round(worst,4),'(grid 1/4000 per cut)| way back, worst error of w',rt)
# D's trace and the signal: fully linked pair, own numbers
def pair():
    s=W(2,20000);s.psi=np.array([1,0,0,1],complex)/2**.5;return s
z=np.array([0,0,1.]);x=np.array([1.,0,0]);far=[np.array([.8,0,.6]),np.array([-.8,0,.6])]
for b in far:
    s=pair();s.make('c',0,z);c=s.v['c'].copy();s.make('b',1,b);bb=s.v['b'].copy();s.drop('c');s.make('a',0,x)
    u=pair();u.make('b',1,b);print('a=0 given undone c=0:',(s.v['a'][c==0]==0).mean().round(3),'without c',(s.v['a']==0).mean().round(3),'| far answer changed by the undone record:',(u.v['b']!=bb).mean().round(3))
# a record lost and regained with another record made in between: is the value the same?
for between in(0,1):
    s=pair();s.make('c',0,z);c=s.v['c'].copy();s.drop('c')
    if between:s.make('b',1,far[0])
    s.make('c',0,z);print('regained, other record between',between,': value differs in share',(s.v['c']!=c).mean().round(3))
# rule T: largest eigen-correlations; triples along a gradual contact, and for random states
def corr(psi,i,j,n):return np.array([[np.vdot(psi,op(n,{i:S[a],j:S[b]})@psi).real for b in range(3)] for a in range(3)])
def triples(psi,n,tol=1e-9):
    out=[]
    for t in itertools.combinations(range(n),3):
        if all(np.linalg.svd(corr(psi,i,j,n))[1][0]>1-tol for i,j in itertools.combinations(t,2)):
            r=np.linalg.svd(corr(psi,t[0],t[1],n))[0][:,0];out.append((t,np.round(abs(r),3).tolist()))
    return out
g=np.zeros(8,complex);g[0]=.6;g[6]=.8                      # cells 0,1 agree, cell 2 ready
def grad(t):  # controlled turn 1->2 by angle pi t
    U=proj(3,1,z,0)+proj(3,1,z,1)@op(3,{2:np.cos(np.pi*t/2)*I-1j*np.sin(np.pi*t/2)*S[0]});return U @ g
print('gradual contact: fact present at t=',[t for t in np.round(np.linspace(0,2,201),2) if triples(grad(t),3)])
gh=np.zeros(8,complex);gh[0]=gh[7]=2**-.5
Xs={0:np.array([1,1])/2**.5,1:np.array([1,-1])/2**.5}
V=np.zeros((4,4),complex);e=np.eye(4)
a0,a1=e[0],e[3]                                             # on cells 1,2: Z-values 00,11 -> states that make cell 0 agree in X
n0=(np.kron(Xs[0],Xs[0])+np.kron(Xs[1],Xs[1]))/2**.5;n1=(np.kron(Xs[0],Xs[0])-np.kron(Xs[1],Xs[1]))/2**.5
B=np.linalg.svd(np.array([n0,n1]).conj())[2][2:].conj()
V=np.outer(n0,a0)+np.outer(n1,a1)+np.outer(B[0],e[1])+np.outer(B[1],e[2])
print('unitary',np.allclose(V @ V.conj().T,np.eye(4)),'triple before',triples(gh,3),'after a contact on cells 1,2 only',triples(np.kron(I,V)@gh,3))
cnt=0
for _ in range(300):
    p=rng.normal(size=16)+1j*rng.normal(size=16);cnt+=bool(triples(p/np.linalg.norm(p),4))
print('random states of 4 cells with a fact:',cnt,'of 300')
# tolerance rule: is 'correlation at least 1-e' transitive?
def st(th):  # cell 1 imperfectly agrees with 0 and 2 in different questions
    v=np.zeros(8,complex);return v
