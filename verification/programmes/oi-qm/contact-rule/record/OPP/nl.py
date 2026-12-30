# search with continuous numbers: 12 free rows x 16 + skew of the turn = 193 unknowns, two cells, least squares on negative chances
import numpy as np, sys, time
from tang import rows,S,E2,load,mat,turn
rng=np.random.default_rng(int(sys.argv[1])); sigma=sys.argv[2]; eps=int(sys.argv[3]); n=int(sys.argv[4]); z1=len(sys.argv)>5
ri=np.array(rows); free=np.ones(193,bool)
if z1:
    for q in(2,8,10): free[rows.index(q)*16:rows.index(q)*16+16]=False
def res(T,al,B,L,jac=True):
    h1,h2,d1,d2=turn(eps); h1=h1+al*d1;h2=h2+al*d2
    U=np.linalg.inv(T); G=np.array([h1,h2,T,S @ T @ S,U,S @ U @ S]); w=rng.integers(6,size=(L,B)); r=E2[rng.integers(36,size=B)]; d=np.zeros((B,16,193)) if jac else None
    for k in range(L):
        g=G[w[k]]; r2=np.einsum('bij,bj->bi',g,r)
        if jac:
            d=g @ d
            for t in range(6):
                m=np.nonzero(w[k]==t)[0]
                if len(m)==0: continue
                if t<2: d[m,:,192]+=r[m] @ (d1,d2)[t].T; continue
                src={2:r[m],3:r[m] @ S,4:r2[m],5:r2[m] @ S}[t]
                x=np.zeros((len(m),16,193))
                for i,q in enumerate(rows): x[:,q,16*i:16*i+16]=src
                if t==3: x=S @ x
                if t==4: x=-U @ x
                if t==5: x=-(S @ U) @ x
                d[m]+=x
        r=r2
    p=r @ E2.T; neg=np.minimum(p,0)
    if not jac: return -neg.min()
    J=np.einsum('ei,bik->bek',E2,d)[p<0]; return neg[p<0],J
def choi(T):
    X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);P=[np.eye(2),Z,X,1j*X @ Z]; B=[np.kron(a,b) for a in P for b in P]
    return np.linalg.eigvalsh(sum(T[i,j]*np.kron(B[j].T,B[i]) for i in range(16) for j in range(16))/4)
known=[(v[0],v[2:]) for v in load("found3.txt")]
ks=[mat(v) for o,v in known if (v[0]==1)==(eps==-1) and (not z1 or v[4])]; tag=[("ok3" if o else "no3")+(" ord" if v[3] else "") for o,v in known if (v[0]==1)==(eps==-1) and (not z1 or v[4])]
for s in range(n):
    if sigma=="rand":
        T=np.zeros((16,16)); T[0,0]=T[4,4]=T[1,5]=T[5,1]=1; Q=np.linalg.qr(rng.normal(size=(12,12)))[0]; T[np.ix_(ri,ri)]=Q
        if z1: 
            for q in(2,8,10): T[q]=ks[0][q]
        al=0.; src="random"
    else:
        k=rng.integers(len(ks)); T=ks[k].copy(); D=rng.normal(size=(12,16))*float(sigma); al=rng.normal()*float(sigma)
        if z1: D[[rows.index(q) for q in(2,8,10)]]=0
        T[ri]+=D; src=tag[k]
    lam=.01; best=9
    for it in range(45):
        L=2+it//4 if it<40 else 12
        r,J=res(T,al,70,L)
        if len(r)==0: continue
        J=J[:,free]; step=np.linalg.solve(J.T @ J+(1e-3 if it<25 else 1e-5)*np.eye(J.shape[1]),-J.T @ r); nr=np.linalg.norm(step); step*=min(1,.6/nr) if nr>0 else 1
        f=np.zeros(193); f[free]=step; T[ri]+=f[:192].reshape(12,16); al+=f[192]
        if not np.isfinite(T).all() or abs(T).max()>50: break
    try: bad=[res(T,al,300,L,False) for L in(4,12,40)]
    except Exception: bad=[9,9,9]
    dist=[abs(T-K).max() for K in ks]; j=int(np.argmin(dist)); e=choi(T) if eps==-1 else np.zeros(16)
    # fidelity with a quantum act: largest eigenvalue 4, rest 0
    print(src,"-> worst neg. chance L=4,12,40:",*["%.1e"%x for x in bad],"| nearest list member %.2f (%s)"%(dist[j],tag[j]),"| quantum-act test %.3f %.3f"%(e[-1],e[0]),"skew %.3f"%al,"const %.3f"%abs(T[ri,0]).max(),flush=True)
