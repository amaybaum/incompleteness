# CONTROL: quantum copy followed / preceded by phases must pass; then start the search near it
import sys; sys.argv=["x","1","0.2","-1","0"]
exec(open("nl.py").read())
def ptm(U):
    X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);P=[np.eye(2),Z,X,1j*X @ Z]; B=[np.kron(a,b) for a in P for b in P]
    return np.array([[np.trace(b @ U @ c @ U.conj().T).real/4 for c in B] for b in B])
C=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]],complex)
for ph in([0,0,0,0],[0,.3,0,.3],[0,0,.5,.5],[0,0,0,.4],[0,.3,.7,1.9]):
    T=ptm(C @ np.diag(np.exp(1j*np.array(ph)))); print("phases",ph,"negative:",["%.1e"%res(T,0.,300,L,False) for L in(4,12,40)],"in list" if min(abs(T-K).max() for K in ks)<1e-9 else "")
print("start = copy with phases (0,.3,.7,1.9) + noise")
T1=ptm(C @ np.diag(np.exp(1j*np.array([0,.3,.7,1.9]))))
for sg in(.01,.05,.1,.2,.2):
    T=T1.copy(); T[ri]+=rng.normal(size=(12,16))*sg; al=rng.normal()*sg; tr=[]
    for it in range(110):
        r,J=res(T,al,70,min(3+it//8,14))
        if len(r): 
            s=np.linalg.solve(J.T @ J+(1e-3 if it<60 else 1e-6)*np.eye(193),-J.T @ r); s*=min(1,.6/np.linalg.norm(s)); T[ri]+=s[:192].reshape(12,16); al+=s[192]
        if it%20==0: tr.append(round(float(min(abs(T-K).max() for K in ks)),2))
    e=choi(T); print(sg,"neg %.1e"%res(T,al,300,30,False),"distance to list along the way",tr,"to start %.2f"%abs(T-T1).max(),"act test %.3f %.3f"%(e[-1],e[0]))
