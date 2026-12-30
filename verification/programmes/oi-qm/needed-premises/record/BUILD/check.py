import sys; sys.path.insert(0,'BUILD'); from world import *; import time
def setup(n,var=''):
    W=World(n,var); r=1-2**-.5; X=np.diag([1.,-1]);P=np.array([[0,1.],[1,0]]); cols=list(I.product(I.product((0,1),repeat=n),repeat=2))
    if n>3: cols=[c for c in cols if c[1]==(0,)*n or sum(c[1])==1]     # fewer answers of A
    x,p,t=W.lam[:,0::3],W.lam[:,1::3],W.lam[:,2::3]; pr=np.ones((len(W.lam),len(cols))); psi=np.zeros((2**n,len(cols)))
    for c,(s,a) in enumerate(cols):
        v=np.ones(1)
        for i in range(n):
            e=(x[:,i]^a[i])+(p[:,i]^a[i]^s[i]); pr[:,c]*=(t[:,i]==s[i])*np.choose(e,[1-r,r/2,0]); w,u=np.linalg.eigh((X+(-1)**s[i]*P)*(-1)**a[i]); v=np.kron(v,u[:,1])
        psi[:,c]=v
    acts={}
    for i in range(n):
        for q in 'XP': acts[q+str(i+1)]={i:q}
    for i,j in I.combinations(range(n),2):
        for q in 'XP':
            for w in 'XP': acts[q+w+str(i+1)+str(j+1)]={i:q,j:w}
    A={}
    for k,m in acts.items():
        op=np.ones((1,1))
        for i in range(n): op=np.kron(op,{'X':X,'P':P}[m[i]] if i in m else np.eye(2))
        A[k]=(W.ix[''.join(m.get(i,'I') for i in range(n))],[(np.eye(2**n)+z*op)/2 for z in(1,-1)])
    return W,pr,psi,A,cols
def grow(W,A,node,k):
    st,w,ps=node; st2,ch=W.act(st,A[k][0]); w2=(w[:,:,None]*ch).transpose(0,2,1).reshape(-1,w.shape[1])
    return st2,w2,np.stack([A[k][1][0] @ ps,A[k][1][1] @ ps],1).reshape(-1,*ps.shape[1:])
def diff(node,pr): return abs(node[1] @ pr-(node[2]**2).sum(1)).sum(0).max()/2
def root(W,psi): return W.start(),np.ones((1,len(W.lam))),psi[None]
if __name__=='__main__':
    n,dep,var=int(sys.argv[1]),int(sys.argv[2]),sys.argv[3]; firsts=sys.argv[4].split(',') if len(sys.argv)>4 and sys.argv[4]!='-' else None
    W,pr,psi,A,cols=setup(n,var); cnt={};bad=[];worst=0; T=float(sys.argv[5]) if len(sys.argv)>5 else 99
    lvl=[((),root(W,psi))]; done=True
    for L_ in range(1,dep+1):
        nx=[]
        for plan,nd in lvl:
            for k in (firsts if firsts and L_==1 else A):
                if time.process_time()>T: done=False; break
                z=grow(W,A,nd,k); q=diff(z,pr); cnt[L_]=cnt.get(L_,0)+1
                if q>1e-9: bad.append((plan+(k,),round(q,4)))
                else: worst=max(worst,q)
                if L_<dep: nx.append((plan+(k,),z))
        lvl=nx
        if bad: break
    print('halves',n,'variant',var or 'full world','plans',cnt,'finished',done,'| wrong',len(bad),bad[:3],'| largest other difference %.0e'%worst,'cpu %.1f'%time.process_time())
