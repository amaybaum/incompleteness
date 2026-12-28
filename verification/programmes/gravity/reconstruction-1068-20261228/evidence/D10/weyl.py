import numpy as np
sx=np.array([[0,1],[1,0]],complex);sy=np.array([[0,-1j],[1j,0]]);sz=np.diag([1.+0j,-1]);S=(sx,sy,sz)
def Ak(L):
    k=2*np.pi*np.fft.fftfreq(L); K=np.meshgrid(k,k,k,indexing='ij')
    e=[np.cos(q)[...,None,None]*np.eye(2)-1j*np.sin(q)[...,None,None]*s for q,s in zip(K,S)]
    return e[0]@e[1]@e[2]
def series(T,L):
    A=Ak(L); U=np.broadcast_to(np.eye(2,dtype=complex),A.shape).copy(); out=[]
    for t in range(1,T+1):
        U=A@U; G=np.fft.ifftn(U,axes=(0,1,2)); f=(abs(G)**2).sum((3,4)); W=[]
        for ax,s in enumerate(S):
            v=np.linalg.eigh(s)[1][:,1]; a=np.einsum('i,...ij,j',v.conj(),G,v)*f
            W.append(a.sum(tuple(i for i in range(3) if i!=ax)))
        out.append(W)
    return np.array(out) # tau,axis,x
if __name__=="__main__":
    T=20;L=48; w=series(T,L); x=(np.arange(L)+L//2)%L-L//2; c=np.zeros(3)
    print("max imag",abs(w.imag).max())
    for t in range(1,T+1):
        d=np.array([((t-x)*w[t-1,a]).sum().real for a in range(3)]); c+=d
        print(t,"sum w",np.round(w[t-1].sum(1).real,5),"term",np.round(d,5),"cumulated dc/(g n)^2",np.round(c,5),flush=True)
