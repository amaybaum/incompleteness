import numpy as np,sys
def S(x): 
    return sum(np.roll(x,s,j) for j in range(3) for s in(1,-1))
def rnd(z,K): return np.sign(z)*((2*abs(z)+K-1)//(2*K))   # nearest, half toward zero
def step(r,u,v):
    if r=='SITE': return (S(v)+1)//3-u
    if r=='LIN': return S(v)/3-u
    if r=='REFL':
        s=S(v); return np.where(s%3==0,s//3-u,u)
    K=int(r[4:]); out=2*v-u
    for j in range(3):
        z=np.roll(v,-1,j)-v; f=rnd(z,K); out=out+f-np.roll(f,1,j)
    return out
def E3(u,v): return (3*u*u+3*v*v-u*S(v)).sum()   # 3*energy
if __name__=='__main__':
    L=24;N=L**3
    G=np.indices((L,)*3)
    # Q0,Q1,Q3
    for r in('SITE','BOND3','BOND4','REFL','LIN'):
        rng=np.random.default_rng(5); u=rng.integers(-3,4,(L,)*3); v=rng.integers(-3,4,(L,)*3)
        if r=='LIN': u=u*1.;v=v*1.
        e0=E3(u,v); p0=(v-u).sum(); bal=True; T=600; pc=True
        for t in range(T):
            w=step(r,u,v); 
            if t<20: bal&=bool(abs(E3(v,w)-E3(u,v)-((3*(w+u)-S(v))*(w-u)).sum())<1e-6)
            u,v=v,w; pc&=bool((v-u).sum()==p0)
        print('Q1',r,'balance',bal,'heating/cell/tick %.4f'%((E3(u,v)-e0)/3/N/T),'start e %.2f'%(e0/3/N),'Pi conserved',pc,'max',abs(v).max())
    # Q2
    for r in('LIN','SITE','BOND3','BOND4','REFL'):
        for m in((1,0,0),(1,1,0),(1,1,1)):
            for warm in(0,1):
                rng=np.random.default_rng(7); k=2*np.pi/L*np.array(m); ph=sum(k[j]*G[j] for j in range(3))
                cv=np.cos(k).mean() if r!='BOND4' else 1-(1-np.cos(k)).sum()/4
                w0=np.arccos(cv)
                bg=lambda: rng.integers(-3,4,(L,)*3) if warm else 0
                f=(lambda y:y) if r=='LIN' else (lambda y:np.rint(y).astype(int))
                u=f(50*np.cos(ph))+bg(); v=f(50*np.cos(ph-w0))+bg()
                if r=='LIN':u=u*1.
                c=np.exp(-1j*ph); b=[(u*c).mean(),(v*c).mean()]; T=int(6*2*np.pi/w0)
                for t in range(T): u,v=v,step(r,u,v); b.append((v*c).mean())
                b=np.array(b); num=(np.conj(b[1:-1])*(b[2:]+b[:-2])).real.sum()/2/(abs(b[1:-1])**2).sum()
                sp=np.arccos(np.clip(num,-1,1))/np.linalg.norm(k); P=int(2*np.pi/w0)
                print('Q2',r,m,'warm' if warm else 'clean','speed %.4f lattice %.4f'%(sp,w0/np.linalg.norm(k)),'|b| at period 0,1,6: %.2f %.2f %.2f'%tuple(abs(b[[0,P,-1]])))
