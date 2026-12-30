# A definite world WITHOUT links between B's halves, checked against quantum mechanics for all plans of up to four acts on three halves.
# Each half: two digits, a copy of the digits its first partner had, and the notes it has heard of (its own and those its partners had heard of).
# note of act 1..4 on T, using only what the halves in T hold:
#  R1 comparison of a half known only to have been in one comparison (act 1) with an untouched half: table lp4 given the first partner's digits
#  R2 act 4 and T has heard of all three earlier notes: quantum chance given these notes
#  R3 otherwise: the sum of the digits asked for.   Afterwards the digits of T are renewed; untouched halves stay as they are.
import sys,pickle; ARG=list(sys.argv); sol=pickle.load(open('NEED/lp4.pkl','rb')); exec(open('NEED/plan5.py').read().split("if __name__")[0]); import time
names=list(acts); aidx=np.array(list(I.product((1,-1),repeat=6))); site=lambda k:[(int(c)-1) for c in k if c.isdigit()]; kind=lambda k:[0 if c=='X' else 1 for c in k if c in 'XP']
def nn(A,b):
    n=A.shape[1]; w_=np.zeros(n); Pn=np.zeros(n,bool); w=A.T @ b
    for it in range(500):
        if Pn.all() or w[~Pn].max()<1e-10: break
        Pn[np.argmax(np.where(Pn,-9,w))]=True
        while True:
            s=np.zeros(n); s[Pn]=np.linalg.lstsq(A[:,Pn],b,rcond=None)[0]
            if s[Pn].min()>1e-13: break
            k=Pn&(s<=1e-13); w_=w_+(w_[k]/(w_[k]-s[k]+1e-300)).min()*(s-w_); Pn&=w_>1e-13
        w_=s; w=A.T @ (b-A @ w_)
    return w_,np.linalg.norm(A @ w_-b)
a4=np.array(list(I.product((1,-1),repeat=4))); c4=list(I.product((None,0,1),repeat=2))
M4=np.array([[np.prod([a[2*i+k] for i,k in enumerate(c) if k is not None]) for a in a4] for c in c4],float); cache={}; worst=0
def fit(x,T):   # digits of the two halves in T with all products of x
    global worst
    q=x @ x; b=np.array([x @ op({T[i]:(X,P)[k] for i,k in enumerate(c) if k is not None}) @ x/q for c in c4]); key=tuple(np.round(b,7)+0.)
    if key not in cache:
        s,d=nn(M4,b); worst=max(worst,d); cache[key]=(s/s.sum()).reshape((2,)*4)
    return cache[key]
def qstate(H):  # H: sorted tuple (time, act, note)
    x=psi
    for _,k,z in H: x=(x+z*(acts[k][1] @ x))/2
    return x
# weights W[d1x,d1p,d2x,d2p,d3x,d3p, c: 4 root digits of the first pair]; index 0 = +1
one=np.zeros((2,2)); r=2**-.5
one=np.array([[ (1+a*r)*(1+b*r)/4 for b in(1,-1)] for a in(1,-1)])
W0=np.einsum('ab,cd,ef->abcdef',one,one,one)[...,None,None,None,None]*np.array([1.]+[0]*15).reshape((2,)*4)
def move(W,T,new):  # forget the digits of T, put new (product shape over digits of T)
    ax=[a for i in T for a in(2*i,2*i+1)]; S=W.sum(axis=tuple(ax),keepdims=True)
    sh=[1]*10
    for a in ax: sh[a]=2
    return S*new.reshape(sh)
def par(k):
    v=np.ones((1,)*10)
    for i,q in zip(site(k),kind(k)):
        sh=[1]*10; sh[2*i+q]=2; v=v*np.array([1,-1]).reshape(sh)
    return v
PAR={k:par(k) for k in names}
def step(W,Hs,t,k):   # yields note, new weights, new Hs
    T=site(k); H=tuple(sorted(set().union(*[Hs[i] for i in T])))
    out=[]
    r1=False and len(T)==2 and len(H)==1 and H[0][0]==1 and len(H[0][1])==4 and len(set(site(H[0][1]))&set(T))==1
    for z in(1,-1):
        if r1:
            nodes,w=sol[H[0][1],H[0][2]] if site(H[0][1])==[0,1] else (None,None)
            u=[i for i in site(H[0][1]) if i not in T][0]      # first partner, not in T
            j=[(g,n) for g,n in nodes].index((k,z)) if (k,z) in nodes else None
            D=w[16+64*j:80+64*j].reshape((2,)*6); root=w[:16].reshape((2,)*4)
            ra=(2,3) if u==0 else (0,1); den=root.sum(axis=ra)           # over x,p of u
            cond=D/np.where(den>1e-14,den,1).reshape([2 if a in(2*u,2*u+1) else 1 for a in range(6)])   # chance of note & digits of T given root digits of u
            S=W.sum(axis=tuple(a for i in T for a in(2*i,2*i+1)),keepdims=True)     # keeps copies on axes 6..9
            # cond on the copy (axes 6+2u,7+2u), new digits on axes of T
            axT=[a for i in T for a in(2*i,2*i+1)]; perm=[2*u,2*u+1]+axT; cc=np.transpose(cond,perm)
            full=np.zeros([2 if (a in axT or a in(6+2*u,7+2*u)) else 1 for a in range(10)])
            src=axT+[6+2*u,7+2*u]; tt=np.transpose(cc,[2,3,4,5,0,1]); sh=[1]*10
            for a in src: sh[a]=2
            V=S*tt.reshape(sh)
        elif t==4 and len(H)==3:
            a=qstate(H); b=(a+z*(acts[k][1] @ a))/2; V=W*((b @ b)/(a @ a))
        else: V=W*(1+z*PAR[k])/2
        if V.sum()<1e-12: out.append((z,None,None)); continue
        H2=H+((t,k,z),)
        if t<4:
            if not r1:
                if len(T)==1:
                    q=kind(k)[0]; new=np.zeros((2,2)); 
                    if q==0: new[(1-z)//2,:]=.5
                    else: new[:,(1-z)//2]=.5
                else: new=fit(qstate(H2),T)
                V=move(V,T,new)
            if len(T)==2 and t==1:   # both keep a copy of the digits of the first pair
                S=V.sum(axis=(6,7,8,9)); V=np.zeros((2,)*10)
                for a in I.product((0,1),repeat=4): V[a+(slice(None),slice(None))+a]=S[a]
        out.append((z,V,[H2 if i in T else Hs[i] for i in range(3)]))
    return out
cnt=[0]*5; big=[0.]*5; where=[None]*5
PM=np.array([np.broadcast_to(PAR[k],(2,)*10).ravel() for k in names]); AM=np.array([acts[k][1] for k in names]); parity_used=0
def last(W,Hs,x,plan):   # act 4: only the chance of the note is needed; R1 isn't used here
    global parity_used
    s=W.sum(); p=PM @ W.ravel(); q=np.einsum('i,kij,j->k',x,AM,x); n=x @ x
    for a,k in enumerate(names):
        cnt[4]+=1
        H=tuple(sorted(set().union(*[Hs[i] for i in site(k)])))
        if len(H)==3: h=qstate(H); m=s*(h @ acts[k][1] @ h)/(h @ h)
        else: m=p[a]; parity_used+=1
        e=max(abs(s-n),abs(m-q[a]))
        if e>big[4]: big[4]=e; where[4]=(plan+(k,),H)
def rec(W,Hs,x,t,plan,depth):
    if t==4: return last(W,Hs,x,plan)
    for k in (first if t==1 else names):
        if t==1: print('first act',k,flush=True) if False else None
        cnt[t]+=1
        for z,V,G in step(W,Hs,t,k):
            y=(x+z*(acts[k][1] @ x))/2; e=abs((0 if V is None else V.sum())-y @ y)
            if e>big[t]: big[t]=e; where[t]=(plan+(k,),z)
            if t<depth and V is not None and y @ y>1e-9: rec(V,G,y,t+1,plan+(k,),depth)
if __name__=='__main__':
    first=ARG[2].split(','); # root digits come from lp4 for the first comparison
    f0=fit
    def fit(x,T,f0=f0):
        if x @ x<1e-12: return np.ones((2,)*4)/16
        for (k,z),(nodes,w) in sol.items():
            if T==[0,1]:
                y=qstate(((1,k,z),)); 
                if np.allclose(x,y): return w[:16].reshape((2,)*4)/w[:16].sum()
        return f0(x,T)
    rec(W0,[(),(),()],psi,1,(),int(ARG[1]))
    print('first acts',first,'plans with notes, by length',cnt[1:],'largest difference from quantum mechanics',['%.1e'%b for b in big[1:]],'at',where[1:],'sums of digits used in act 4:',parity_used,'digit fits',len(cache),'%.0e'%worst)
