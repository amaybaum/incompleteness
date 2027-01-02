# Own rank search: batches of random ring states, reduced basis mod P, stop after 3 batches without gain (null space = upper bound).
import numpy as np, sys
def rk(gen,U,P,bs=128,maxr=None):
    B=np.zeros((0,U));piv=np.zeros(0,int);idle=0
    while idle<3 and len(piv)<(maxr or U):
        X=np.mod(gen(bs).astype(float),P)
        if len(piv): X=np.mod(X-X[:,piv]@B,P)
        new=[];rows=[]
        for i in range(bs):
            nz=np.flatnonzero(X[i])
            if nz.size==0: continue
            c=nz[0];X[i]=np.mod(X[i]*pow(int(X[i,c]),P-2,P),P)
            f=X[:,c].copy();f[i]=0;k=np.flatnonzero(f)
            X[k]=np.mod(X[k]-np.outer(f[k],X[i]),P);new.append(c);rows.append(i)
        if not new: idle+=1;continue
        idle=0;X=X[rows]
        if len(piv): B=np.mod(B-B[:,new]@X,P)
        B=np.vstack([B,X]);piv=np.concatenate([piv,new])
    return len(piv)
def search(name,G,q,w,P=4093,steps=1,chi=1,stag=False,seed=5):
    rng=np.random.default_rng(seed);L=w+2*steps+3;L+=L%2;U=q**(2*w)
    def cnt(p,y,sg):
        s=p*q+y;i=np.zeros_like(s)
        for j in range(w): i=i*q*q+np.roll(s,-j,1)
        M=np.zeros((len(p),U));r=np.arange(len(p))
        for j in range(L): np.add.at(M,(r,i[:,j]),(-1)**j if sg else 1)
        return M
    def gen(b):
        a,c=rng.integers(0,q,(2,b,L));p,y=a,c
        for _ in range(steps): p,y=y,(G(np.roll(y,1,1)+np.roll(y,-1,1))-p)%q
        return cnt(p,y,stag)-chi*cnt(a,c,stag)
    r=rk(gen,U,P);t=q**(2*w-2)
    if stag: pass                  # g(shifted)+g : dimension q^(2w-2); constants included
    elif chi==-1: t=t-1            # g(shifted)-g ; no constants
    print(f"{name:8s} q={q} w={w} mod {P} steps={steps} chi={chi} stag={stag}: null {U-r} trivial {t} excess {U-r-t}",flush=True)
f3=lambda s:(s+1)//3
idn=lambda s:s
m=sys.argv[1]
if m=='a':
    for q in(4,5):
        search('rounded',f3,q,2);search('rounded',f3,q,2,steps=2);search('rounded',f3,q,2,chi=-1);search('rounded',f3,q,2,stag=True)
    search('rounded',f3,4,2,P=2);search('rounded',f3,4,2,P=3);search('rounded',f3,5,2,P=2);search('rounded',f3,5,2,P=5)
    search('control',idn,4,2);search('control',idn,3,2,steps=2)
if m=='b': search('rounded',f3,3,3);search('rounded',f3,4,3)
if m=='c': search('rounded',f3,6,2);search('rounded',f3,6,2,P=2);search('rounded',f3,6,2,P=3)
