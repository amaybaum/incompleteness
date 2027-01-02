import numpy as np,ctypes,itertools,sys,time
L=ctypes.CDLL('./pair.so'); I=ctypes.POINTER(ctypes.c_int); ip=lambda a:a.ctypes.data_as(I)
rng=np.random.default_rng(11)
w_=sys.argv[1]
def dl(m,cap,two):
    r=np.arange(-m,m+1,dtype=np.int8); q=np.stack(np.meshgrid(*[r]*6,indexing='ij'),-1).reshape(-1,6)
    n=(q.astype(np.int16)**2).sum(1); s=q.sum(1); k=(n<=cap)&((s==2) if two else True); return q[k].astype(np.int32)
d=dl(5,44,True) if w_=='p' else dl(3,24,False) if w_ in 'h' else dl(3,14,False) if w_ in 'n' else dl(4,22,True)
if w_=='p': d=np.concatenate([d]) 
key=((d-1/3)**2).sum(1).round(6); o=np.lexsort((rng.random(len(d)),key)); d=np.ascontiguousarray(d[o]); L.setd(ip(d),len(d))
def g(n,t): return t.in_dll(L,n)
# involution / length test
bad=0;b=np.zeros(6,np.int32);c=np.zeros(6,np.int32)
for s in(1,2,4,8):
    for _ in range(1500):
        a=np.rint(rng.normal(size=6)*s).astype(np.int32); f0=g('failc',ctypes.c_long).value; L.cellmap(ip(a),ip(b),0); L.cellmap(ip(b),ip(c),0)
        bad+= (c!=a).any() or (b@b!=a@a) or b.sum()!=a.sum()
print("d-list",len(d),"map: violations of involution/length/sum",bad,"of 6000, unmatched",g('failc',ctypes.c_long).value)
X,Y,Z=32,8,8
def Uk(k):
    M=np.zeros((6,6),complex);RR=np.ones((6,6))/3-np.eye(6); sg=[1,-1]
    for i in range(6): M[i^1]+=np.exp(-1j*(k[i//2]*sg[i%2]))*RR[i]   # b_i moves to n+e_i
    return M
k=np.array([2*np.pi/X,0,0]); w,V=np.linalg.eig(Uk(k)); om=np.arccos((2+np.cos(k[0]))/3)
ph=-np.angle(w); j=np.argmin(abs(ph-om)); jm=np.argmin(abs(ph+om)); print("frequencies of the six modes",np.round(np.sort(ph),4),"expected +-",round(om,4))
Q=[V[:,j]/np.linalg.norm(V[:,j]),V[:,jm]/np.linalg.norm(V[:,jm])]
ex=np.exp(-1j*k[0]*np.arange(X))
def modes(a):
    h=np.einsum('x,xyzi->i',ex,a.reshape(X,Y,Z,6))/(X*Y*Z); return h
def allsplit(a): # share of energy in v-waves, over all k
    f=np.fft.fftn(a.reshape(X,Y,Z,6),axes=(0,1,2),norm='ortho'); kx,ky,kz=[2*np.pi*np.fft.fftfreq(n) for n in(X,Y,Z)]
    K=np.stack(np.meshgrid(kx,ky,kz,indexing='ij'),-1)
    near=np.ones(K.shape[:3]+(6,))/1.+0j; far=np.stack([np.exp(1j*K[...,i//2]*(1 if i%2==0 else -1)) for i in range(6)],-1)
    # sums that drive v: near sum conj, far-end sum
    A=np.stack([near,np.conj(far)],-1); G=np.einsum('...ia,...ib->...ab',A.conj(),A); y=np.einsum('...ia,...i->...a',A.conj(),f)
    P=np.einsum('...a,...ab,...b->...',y.conj(),np.linalg.pinv(G,rcond=1e-9,hermitian=True),y).real; return P.sum()/(abs(f)**2).sum()
def go(A,mode,T,dt,ns=.5):
    x=np.arange(X); v=Q[0]; amp=A*np.sqrt(2)
    a=np.real(amp*np.exp(1j*k[0]*x)[:,None]*v[None,:])[:,None,None,:]*np.ones((1,Y,Z,1))+ns*rng.normal(size=(X,Y,Z,6))
    a=np.ascontiguousarray(np.rint(a).astype(np.int32)).ravel(); t=np.zeros_like(a)
    N0=(a.astype(np.int64)**2).sum(); S0=a.sum(); c0=np.vdot(v,modes(a)); 
    for n in('e2sum',): g(n,ctypes.c_double).value=0.
    for n in('ncell','failc','steps'): g(n,ctypes.c_long).value=0
    rows=[];tm=time.process_time()
    for s in range(0,T+1,dt):
        h=modes(a);c=np.vdot(v,h);cm=np.vdot(Q[1],h); tot=np.vdot(h,h).real; st=tot-abs(c)**2-abs(cm)**2
        N=(a.astype(np.int64)**2).sum(); per=X*Y*Z; 
        rows.append((s,2*abs(c)**2*per/N,np.angle(c/c0*np.exp(1j*om*s)),2*abs(cm)**2*per/N,2*st*per/N,N/N0,allsplit(a)))
        if s<T: L.run(ip(a),ip(t),X,Y,Z,dt,mode)
    nc=max(1,g('ncell',ctypes.c_long).value); e2=g('e2sum',ctypes.c_double).value/nc
    r=np.array(rows); use=(r[:,1]>.15*r[0,1]); gam=-np.polyfit(r[use,0],np.log(r[use,1]),1)[0]; dw=-np.polyfit(r[use,0],np.unwrap(r[use,2]),1)[0]*-1
    print("|a|=%g mode %d: N/cell %.2f  e2 %.3f  rate g %.5f  g*N %.3f  e2/N %.5f  phase drift/omega %.4f  sum kept %s  unmatched %d  tries/cell %.0f  cpu %.1f"%(A,mode,N0/(X*Y*Z),e2,gam,gam*N0/(X*Y*Z),e2/(N0/(X*Y*Z)),dw/om,a.sum()==S0,g('failc',ctypes.c_long).value,g('steps',ctypes.c_long).value/nc,time.process_time()-tm))
    print("   t  coherent  phase  backward  standing(k)  energy  v-share(all k)")
    for q in rows[::max(1,len(rows)//4)]: print("  %5d %.3f %+.3f %.4f %.4f %.6f %.3f"%q)
    sys.stdout.flush()
if w_=='1': go(5,0,60,4); go(10,0,200,10)
if w_=='2': go(20,0,600,30)
if w_=='3': Y=Z=4; go(40,0,1600,80)
if w_=='c': go(5,1,60,4); go(10,1,200,10)

MD=dict(n=3,s=2)
if w_ in MD:
    go(5,MD[w_],60,4); go(10,MD[w_],240,12); go(20,MD[w_],600,30); Y=Z=4; go(40,MD[w_],2000,100)
if w_=='p': go(10,0,72,6)

if w_=='h':
    print("list",len(d))
    for A in(5,10,20,40,80):
        out=[]
        for kind in(0,1):
            u=rng.normal(size=(6000,6))
            if kind==0: a=A*u/np.linalg.norm(u,axis=1,keepdims=True)
            else:
                f=rng.uniform(0,2*np.pi,6000); a=np.real(np.exp(1j*f)[:,None]*Q[0][None]); a=A*a/np.sqrt((a**2).sum(1)).mean()+.5*u
            a=np.ascontiguousarray(np.rint(a).astype(np.int32)); g('e2sum',ctypes.c_double).value=0.;g('ncell',ctypes.c_long).value=0;g('failc',ctypes.c_long).value=0
            for i in range(6000): L.cellmap(ctypes.cast(ctypes.addressof(a.ctypes.data_as(I).contents)+24*i,I),ip(b),3)
            out+= [g('e2sum',ctypes.c_double).value/6000,g('failc',ctypes.c_long).value]
        print("|a|",A,"random directions e2 %.3f (unmatched %d)   wave pattern e2 %.3f (unmatched %d)"%tuple(out),flush=True)
    Y=Z=4; go(40,3,2000,100,4.); go(40,3,2000,100,.5)
