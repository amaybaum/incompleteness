"""1-D reduced rule on a signal line: d'(w)=R(d(w-1)+d(w+1))-d_old(w)."""
import numpy as np
F=np.array([1,0,-2,0,2,0,-1])
def R(m): return (m+1)//3
def pulse(z,t,c,s=1):
    """right-going pulse P_c times s (previous authors' convention)."""
    n=3*z-t+c-2
    return s*(2*(t%2)-1)*F[n%7]*((n>=0)&(n<=6))
def osc(z,t,w0,p=0): return np.array([1,0,-1,0])[(t+p)%4]*(z==w0)
def step(a,b): return b,R(np.roll(b,-1,-1)+np.roll(b,1,-1))-a
def run(a,b,n):
    for _ in range(n): a,b=step(a,b)
    return a,b
def parse(z,a,b,t,verbose=False):
    """decompose slices (t-1,t) into isolated free pulses and oscillators; None parts returned as residue"""
    out=[]; a=a.copy(); b=b.copy()
    nz=np.flatnonzero((a!=0)|(b!=0))
    groups=[]
    for i in nz:
        if groups and i-groups[-1][-1]<=2: groups[-1].append(i)
        else: groups.append([i])
    for g in groups:
        lo,hi=g[0]-2,g[-1]+3
        zz=z[lo:hi]; aa=a[lo:hi]; bb=b[lo:hi]
        found=None
        if len(g)==1:
            found=('O',int(z[g[0]]),int(aa[2]),int(bb[2]))
        else:
            for dr in (1,-1):
                for s in (1,-1):
                    base=t-3*dr*int(z[g[0]])
                    for c in range(base-14,base+15):
                        if np.array_equal(pulse(dr*zz,t-1,c,s),aa) and np.array_equal(pulse(dr*zz,t,c,s),bb):
                            found=('R' if dr==1 else 'L',c,s)
        if found is None: found=('?',[int(v) for v in zz[2:-2]],aa[2:-2].tolist(),bb[2:-2].tolist())
        out.append(found)
    return out
