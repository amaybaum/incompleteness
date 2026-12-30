"""WORLD (frozen rule). Every half starts with digits x, p and t (= A's question); flag d = x+p+t. Fair coins only.
Memory of a group: known notes K; frame = which product of start digits each present product stands for; the ordered list S of products of start digits already shown.
Act a:  a in K -> note repeats.  a clashes with something in K -> note is a fair coin, frame is updated.  Else a stands for start product e -> note by SHOW(e).
SHOW(e): among all products e*s (s already shown) call one CLEAN if its X/P halves all have flag 0 and it has no Y or exactly two Y.
 1. a clean one without Y is true (product of its start digits).  2. a clean one with two Y has the value the rule gives for flags all 0, reversed iff both Y halves have flag 1.
 3. none clean: the plainest e*s (no Y first, then fewest halves, then list order) is true.   All else follows by multiplication."""
import numpy as np, itertools as I, sys
class World:
    def __init__(o,n,variant=''):
        o.n=n; o.var=variant
        X=np.array([[1,0],[0,-1]]);P=np.array([[0,1],[1,0]]);S={'I':np.eye(2,dtype=int),'X':X,'P':P,'Y':X @ P}
        o.names=[''.join(w) for w in I.product('IXPY',repeat=n) if w.count('Y')%2==0]; o.ix={w:i for i,w in enumerate(o.names)}
        T1={}   # one-half products: u*v = sign * (i-power) w ; with real Y=XP: Y*Y=-1
        for u in 'IXPY':
            for v in 'IXPY':
                m=S[u] @ S[v]
                for w in 'IXPY':
                    for z in(1,-1):
                        if (m==z*S[w]).all(): T1[u,v]=(w,z)
        yy=lambda w:-1 if w.count('Y')%4==2 else 1
        L=len(o.names); o.mul=np.full((L,L),-1); o.sg=np.zeros((L,L),int)
        for i,a in enumerate(o.names):
            for j,b in enumerate(o.names):
                r=[T1[u,v] for u,v in zip(a,b)]; r2=[T1[v,u] for u,v in zip(a,b)]; z=int(np.prod([q[1] for q in r]))
                if z==int(np.prod([q[1] for q in r2])): w=''.join(q[0] for q in r); o.mul[i,j]=o.ix[w]; o.sg[i,j]=z*yy(a)*yy(b)*yy(w)
        o.com=o.mul>=0; o.L=L
        lam=np.array(list(I.product((0,1),repeat=3*n))); o.lam=lam; x,p,t=lam[:,0::3],lam[:,1::3],lam[:,2::3]
        o.d=x^p^(t if variant!='flag not linked to A' else 0)
        o.nv=np.ones((L,len(lam)),int); o.cl=np.zeros((L,len(lam)),bool); o.yr=np.ones((L,len(lam)),int)
        for a,w in enumerate(o.names):
            c=np.ones(len(lam),bool); yy_=np.ones(len(lam),int)
            for i,q in enumerate(w):
                if q in'XY': o.nv[a]*=1-2*x[:,i]
                if q in'PY': o.nv[a]*=1-2*p[:,i]
                if q in'XP': c&=o.d[:,i]==0
                if q=='Y': yy_=yy_*o.d[:,i]
            o.cl[a]=c&(w.count('Y') in(0,2)); o.yr[a]=1-2*yy_
        o.key=[('Y' in w,sum(q!='I' for q in w),i) for i,w in enumerate(o.names)]
    def show(o,S,e):     # S: {start product: (kept/reversed per run, same for flags all 0)}
        co=sorted(((o.mul[s,e],s) for s in S),key=lambda q:o.key[q[0]]); N=o.nv.shape[1]
        z0=0
        for g,s in co:
            if z0==0: z0=S[s][1]*o.sg[s,e]     # plainest first; at flags all 0 every Y-free one is clean
        z=np.zeros(N,int)
        if o.var!='no reversal':
            for g,s in co:
                h=(z==0)&o.cl[g]; val=1 if 'Y' not in o.names[g] else S[s][1]*o.sg[s,e]*z0*o.yr[g]
                z=np.where(h,val*S[s][0]*o.sg[s,e],z)
        g,s=co[0]; z=np.where(z==0,S[s][0]*o.sg[s,e],z)
        new=dict(S)
        for g,s in co: new[g]=(S[s][0]*o.sg[s,e]*z,S[s][1]*o.sg[s,e]*z0)
        return new
    def start(o):  return ({0:np.ones(1,int)},{g:(g,np.ones(1,int)) for g in range(o.L)},{0:(np.ones(o.nv.shape[1],int),1)})
    def act(o,st,a):
        """returns (new state after both notes, note chance k[history,run,note]); histories double: (h,note 0/1)"""
        K,ph,S=st; H=len(K[0]); N=o.nv.shape[1]; tw=lambda u:np.repeat(u,2); note=np.tile([1,-1],H)
        if a in K:
            ch=np.stack([(K[a]==1)*1.,(K[a]==-1)*1.],1)[:,None,:]*np.ones((1,N,1))
            return ({g:tw(u) for g,u in K.items()},{g:(e,tw(u)) for g,(e,u) in ph.items()},S),ch
        k=next((k for k in K if not o.com[k,a]),None)
        if k is None:
            e,u=ph[a]; S2=S if e in S else o.show(S,e); v=u[:,None]*(o.nv[e]*S2[e][0])[None]
            ch=np.stack([(v==1)*1.,(v==-1)*1.],2); K0=K
        else: S2=S; ch=np.full((H,N,2),.5); K0={g:u for g,u in K.items() if o.com[g,a]}
        K2={g:tw(u) for g,u in K0.items()}
        for g,u in K0.items(): K2[o.mul[a,g]]=note*tw(u)*o.sg[a,g]
        ph2={}
        for g in range(o.L):
            if not all(o.com[g,z] for z in K2): continue
            if g in ph: ph2[g]=(ph[g][0],tw(ph[g][1]))
            else: e,u=ph[o.mul[g,a]]; ph2[g]=(e,tw(u)*note*o.sg[g,a])
        return (K2,ph2,S2),ch
