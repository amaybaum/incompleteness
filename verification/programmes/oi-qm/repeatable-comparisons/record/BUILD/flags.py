# flag world, own program from the coordinator's text. half: digits x,p, hidden t (= A's question s at first); flag d=x+p+t.
# Rules tried: single question of digit q: other digit += k, t += k (k fresh, even).  Comparison of q_i,q_j: other digits += k each, t_i,t_j += k,
# and the other digit of half i += d_i*d_j (KICK). Compared for all plans with (1) silence, (2) quantum mechanics incl. A's answers.
import numpy as np, itertools as I, sys, time
n,depth,mode,fresh=int(sys.argv[1]),int(sys.argv[2]),sys.argv[3],sys.argv[4]=='k'
r=1-2**-.5 if len(sys.argv)<6 else float(sys.argv[5])
PAIRS=list(I.combinations(range(n),2)); MK=False; B=8**n; N=B*(3**len(PAIRS) if MK else 1); idx=np.arange(N); g=lambda s,i,b:((s%B)>>(3*i+b))&1   # b: 0=x 1=p 2=t
cols=[(s,(0,)*n) for s in I.product((0,1),repeat=n)]; W=np.ones((N,len(cols))); W[B:]=0
for c,(s,a) in enumerate(cols):
    for i in range(n):
        x,p,t=g(idx,i,0),g(idx,i,1),g(idx,i,2); e1=x^a[i]; e2=p^a[i]^s[i]
        W[:,c]*=(t==s[i])*np.where(e1|e2==0,1-r,np.where(e1&e2,0,r/2))
def acts():
    A={}
    for i in range(n):
        for q in(0,1): A['xp'[q]+str(i+1)]=((i,q),)
    for i,j in I.combinations(range(n),2):
        for q,w in((0,0),(1,1),(0,1),(1,0)): A['xp'[q]+'xp'[w]+str(i+1)+str(j+1)]=((i,q),(j,w))
    return A
def make(sites,cm=0):
    note=np.zeros(N,int)
    for i,q in sites: note^=g(idx,i,q)
    T=[]
    for k in((0,1) if fresh or len(sites)==1 else (0,)):
        s=idx.copy()
        if len(sites)==2:
            i,j=sites[0][0],sites[1][0]; d=lambda i:g(idx,i,0)^g(idx,i,1)^g(idx,i,2)
            K=d(i)&d(j)
            if MK:
                gr=1 if sites[0][1]==sites[1][1] else 2; e=3**PAIRS.index((i,j)); c=(idx//B//e)%3
                K=np.where(c==0,K,(c!=gr).astype(int))
            if cm: K=K*0+cm-1
            s=(s%B)^(K<<(3*i+1-sites[0][1]))
        else: s=s%B
        for i,q in sites: s^=(k<<(3*i+1-q))|(k<<(3*i+2))
        for i,q in sites: s=(s&~(1<<(3*i+2)))|((g(s,i,0)^g(s,i,1))<<(3*i+2))   # used flag becomes 0: t := x+p
        if MK:
            hit={i for i,_ in sites}; hi=idx//B; new=np.zeros(N,int)
            for z,pq in enumerate(PAIRS):
                c=(hi//3**z)%3
                if set(pq)==hit: c=c*0+gr
                elif set(pq)&hit: c=c*0
                new+=c*3**z
            s=s+B*new
        T.append(s)
    return note,T
Q=acts(); M={(k,cm):make(v,cm) for k,v in Q.items() for cm in((0,1,2) if len(v)==2 else (0,))}
class Op:
    def __init__(o,nt,T,b):
        pre=[[] for _ in range(N)]
        for tt in T:
            for z in np.nonzero(nt==b)[0]: pre[tt[z]].append(z)
        m=max(map(len,pre)); o.c=1/len(T); o.pre=[np.array([p[j] if len(p)>j else N for p in pre]) for j in range(m)]
    def __matmul__(o,w):
        w=np.vstack([w,np.zeros((1,w.shape[1]))]); y=w[o.pre[0]]
        for q in o.pre[1:]: y=y+w[q]
        return y*o.c
ops={k:[Op(nt,T,b) for b in(0,1)] for k,(nt,T) in M.items()}
X=np.array([[1,0],[0,-1]]);P=np.array([[0,1],[1,0]]);psi=np.zeros((2**n,len(cols)))
for c,(s,a) in enumerate(cols):
    v=np.ones(1)
    for i in range(n):
        H=(X+(-1)**s[i]*P)*(-1)**a[i]/2**.5; w,u=np.linalg.eigh(H); v=np.kron(v,u[:,1])
    psi[:,c]=v
def qop(sites):
    m=np.ones((1,1))
    for i in range(n):
        q=dict(sites).get(i); m=np.kron(m,np.eye(2) if q is None else (X,P)[q])
    return [(np.eye(2**n)+z*m)/2 for z in(1,-1)]
qo={k:qop(v) for k,v in Q.items()}
use=list(Q) if mode=='all' else mode.split(','); ns=2**n
bad_s=[];bad_q=[];cnt=0;t0=time.process_time()
def nxt(mk,k):   # public marks: 0 none, 1 square, 2 crossed
    st=Q[k]; hit={i for i,_ in st}; gr=0 if len(st)==1 else 1 if st[0][1]==st[1][1] else 2
    c=mk[PAIRS.index(tuple(sorted(hit)))] if gr else 0
    return tuple(gr if set(pq)==hit else 0 if set(pq)&hit else mk[z] for z,pq in enumerate(PAIRS)),(k,0 if c==0 else 1 if c==gr else 2)
def rec(plan,Ws,Ps,mk=(0,)*9):
    global cnt
    if plan:
        cnt+=1
        pr=np.array([w.sum(0) for w in Ws]); pq=np.array([(v*v).sum(0) for v in Ps])
        sig=0; dq=abs(pr-pq).sum(0).max()/2
        if sig>1e-9: bad_s.append((plan,round(sig,3)))
        if dq>1e-9: bad_q.append((plan,round(dq,3)))
    if len(plan)<depth:
        for k in (use if plan else [u for u in ('x1','xx12','xp12') if u in use]): (lambda m2,key: rec(plan+(k,),[o @ w for w in Ws for o in ops[key]],[o @ v for v in Ps for o in qo[k]],m2))(*nxt(mk,k))
rec((),[W],[psi])
f=lambda B:{L:(sum(len(p)==L for p,_ in B),[b for b in B if len(b[0])==L][:12]) for L in range(1,depth+1) if any(len(p)==L for p,_ in B)}
print('A answers 0 only, first act x1, xx12 or xp12 (others by symmetry)','halves',n,'depth',depth,'acts',len(use),'fresh k',fresh,'r %.4f'%r,'plans',cnt,'| signal plans',f(bad_s),'largest',max(bad_s,key=lambda b:b[1],default=None),'| differ from quantum',f(bad_q),flush=True)
