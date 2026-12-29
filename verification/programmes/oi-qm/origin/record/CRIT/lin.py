# q=3,5: type of <SL2 x SL2, g> from its shears (transvections) v+phi(.)v ; n cells
import numpy as np, sys, collections
rng=np.random.default_rng(1)
def inv(m,q):
    n=len(m);a=np.c_[m%q,np.eye(n,dtype=int)]
    for i in range(n):
        p=[j for j in range(i,n) if a[j,i]]
        if not p: return None
        a[[i,p[0]]]=a[[p[0],i]];a[i]=a[i]*pow(int(a[i,i]),-1,q)%q
        for j in range(n):
            if j!=i:a[j]=(a[j]-a[j,i]*a[i])%q
    return a[:,n:]
def emb(n,i,m):
    r=np.eye(2*n,dtype=int);r[2*i:2*i+2,2*i:2*i+2]=m;return r
def kind(gs,q,n,cap=10**6):
    """closure of the set of shears under the generators; one-way = centre in one cell only, functional in another only"""
    L=[emb(n,i,m) for i in range(n) for m in([[1,1],[0,1]],[[1,0],[1,1]])]
    gens=[(g,inv(g,q)) for g in L+gs]
    seen=set();Q=[]
    def add(v,f):
        # normal form: first nonzero of v = 1
        a=int(v[np.nonzero(v)[0][0]]);v=v*pow(a,-1,q)%q;f=f*a%q;k=(tuple(v),tuple(f))
        if k not in seen: seen.add(k);Q.append(k)
    for i in range(n):
        v=np.zeros(2*n,int);v[2*i]=1;f=np.zeros(2*n,int);f[2*i+1]=1;add(v,f)
    ratio=set();one=False;j=0
    while j<len(Q):
        v,f=map(np.array,Q[j]);j+=1
        for a in range(n):
            for b in range(n):
                if a!=b:
                    va,fa,vb,fb=v[2*a:2*a+2],f[2*a:2*a+2],v[2*b:2*b+2],f[2*b:2*b+2]
                    if va.any() and vb.any():
                        # functional must be lam*w(va,.) , mu*w(vb,.)  w(a,y)=a0 y1-a1 y0
                        wa=np.array([-va[1],va[0]])%q;wb=np.array([-vb[1],vb[0]])%q
                        la=[l for l in range(q) if ((l*wa-fa)%q==0).all()];mu=[l for l in range(q) if ((l*wb-fb)%q==0).all()]
                        if not la or not mu or not la[0] or not mu[0]: return 'one-way'
                        ratio.add((a,b,mu[0]*pow(la[0],-1,q)%q))
                    elif (va.any() and fb.any()) or (vb.any() and fa.any()): return 'one-way'
        if len({(a,b) for a,b,_ in ratio})<len(ratio): return 'one-way'
        for g,h in gens: add(g@v%q,f@h%q)
    if not ratio: return 'no contact'
    return 'pairing '+str(sorted((a,b,c) for a,b,c in ratio if a<b))+f' shears {len(seen)}'
def sp(c,q,b1,b2,n=2,a=0,b=1):
    """gate x_a+=t x_b with kick for form w_a+c w_b: shear with centre v=(b1,b2), functional w_a(b1,.)+c w_b(b2,.)"""
    v=np.zeros(2*n,int);v[2*a:2*a+2]=b1;v[2*b:2*b+2]=b2;f=np.zeros(2*n,int)
    f[2*a:2*a+2]=[-b1[1],b1[0]];f[2*b:2*b+2]=[-c*b2[1],c*b2[0]];return (np.eye(2*n,dtype=int)+np.outer(v,f))%q
if __name__=='__main__':
    for q,m in((3,1500),(5,300)):
        C=collections.Counter()
        k=0
        while k<m:
            g=rng.integers(0,q,(4,4))
            if k%3==0: g=g*(rng.random((4,4))<.45)       # sparse laws too
            if inv(g,q) is None: continue
            k+=1;t=kind([g],q,2);keeps=[c for c in range(1,q) if (lambda W:any(((g.T@W@g-s*W)%q==0).all() for s in range(1,q)))(np.kron(np.diag([1,c]),[[0,1],[-1,0]]))]
            mono=not g[:2,2:].any() and not g[2:,:2].any() or not g[:2,:2].any() and not g[2:,2:].any()
            C[(t.split(' ')[0],'g keeps a pairing' if keeps and not mono else 'g monomial' if mono else 'g general')]+=1
        print('q',q,'random g:',dict(C))
        for c in range(1,q): print('  control, built with ratio',c,'->',kind([sp(c,q,(1,0),(1,1))],q,2))
        print('  control two ratios together ->',kind([sp(1,q,(1,0),(1,1)),sp(2,q,(1,0),(1,1))],q,2))
    q=3
    for c in(1,2):
        for cc in((c,c,c),(c,c,c*c%q)):
            print('three cells q=3, ratios 12,23,13 =',cc,'->',kind([sp(cc[0],q,(1,0),(1,1),3,0,1),sp(cc[1],q,(1,0),(1,1),3,1,2),sp(cc[2],q,(1,0),(1,1),3,0,2)],q,3))
    # second-order motion x'=Mx-y, y'=x on 3 sites, q=5: pairing sum c_i w_i kept?
    q=5;cnt=collections.Counter()
    for _ in range(20000):
        M=rng.integers(0,q,(3,3)); 
        if rng.random()<.5: M=np.triu(M)+np.triu(M,1).T
        F=np.block([[M,-np.eye(3,dtype=int)],[np.eye(3,dtype=int),np.zeros((3,3),int)]]);J=np.block([[np.zeros((3,3),int),np.eye(3,dtype=int)],[-np.eye(3,dtype=int),np.zeros((3,3),int)]])
        cnt[((M==M.T).all(),((F.T@J@F-J)%q==0).all())]+=1
    print('second order (influences symmetric, pairing kept):',{str(k):v for k,v in cnt.items()})
