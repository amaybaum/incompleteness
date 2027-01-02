# (1) additive conserved quantities of range one in the general state; (2) memory of a long wave in the fully random state, fixed q
import numpy as np
rng=np.random.default_rng(1)
nbs=lambda c:sum(np.roll(c,s,a) for a in range(3) for s in(1,-1))
def feats(A,B,ev,q):  # A lives on cells of class ev, B on the others
    SB=nbs(B);SA=nbs(A);m=6*(q-1)+1
    f=np.bincount((A*m+SB)[ev],minlength=q*m);h=np.bincount((B*m+SA)[~ev],minlength=q*m)
    return np.concatenate([f,h])
def conserved(q,L=4):
    ev=np.indices((L,)*3).sum(0)%2==0;m=6*(q-1)+1;n=2*q*m;D=[];F=[]
    for k in range(3*n):
        w=rng.random(q)**2;w/=w.sum()   # biased as well as uniform fillings
        A=np.where(ev,rng.choice(q,(L,)*3,p=w),0);B=np.where(~ev,rng.choice(q,(L,)*3,p=w),0)
        C=np.where(ev,((nbs(B)+1)//3-A)%q,0)
        # slice pair (B,C): B plays the part of the older slice, now on the other class
        f0=feats(A,B,ev,q);f1=feats(B,C,~ev,q);F.append(f0);F.append(f1);D.append(np.concatenate([f0]) - f1)
    F=np.array(F,float);D=np.array(D,float);r=np.linalg.matrix_rank
    return r(F)-1-r(D), r(np.array(F)-F.mean(0)), r(D)
for q in(2,3,4,5): print('q=%d: independent non-constant quantities, range one, conserved: %d  (span %d, rank of change %d)'%((q,)+conserved(q)))
L=48
print('random state: correlation of the long wave (wavelength 48) with its start, all one-cell observables, largest size; noise about 0.003')
z=np.arange(L)
for q in(2,3,4,5,8,16,32):
    p=rng.integers(0,q,(L,)*3);c=rng.integers(0,q,(L,)*3);p0=p.copy();out=[]
    for t in range(1,13):
        n=((nbs(c)+1)//3-p)%q;p,c=c,n   # c = slice t+1
        best=0
        for j in range(1,q//2+1):
            a=np.exp(2j*np.pi*j*c/q);b=np.exp(2j*np.pi*j*p0/q)
            fa=np.fft.fftn(a);fb=np.fft.fftn(b);C=np.fft.ifftn(fa*fb.conj())/L**3
            d=np.minimum(z,L-z);near=(d[:,None,None]+d[None,:,None]+d[None,None,:])<=t+1
            w=np.cos(2*np.pi*z/L)[:,None,None];best=max(best,abs((C*w*near).sum())/ np.sqrt(near.sum()))
        out.append(round(best,3))
    print('q',q,out)
