import numpy as np, itertools
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=np.array([[0,-1j],[1j,0]])
P=dict(I=I,X=X,Y=Y,Z=Z)
def kr(s):
    m=np.eye(1)
    for c in s: m=np.kron(m,P[c])
    return m
def rho(e,f): return (kr('II')+e*(kr('XX')-kr('ZZ')+kr('XZ')+kr('ZX'))+f*kr('YY'))/4
# all two-cell complete questions (stabilizer states)
lab=[''.join(p) for p in itertools.product('IXYZ',repeat=2) if ''.join(p)!='II']
M={l:kr(l) for l in lab}
def least1(r):
    m=9
    for a,b in itertools.combinations(lab,2):
        if np.allclose(M[a] @ M[b],M[b] @ M[a]):
            for s in (1,-1):
                for t in (1,-1): m=min(m,np.trace(r @ (np.eye(4)+s*M[a]) @ (np.eye(4)+t*M[b])/4).real)
    return m
bell={(x,z):(np.eye(4)+x*kr('XX')+z*kr('ZZ')-x*z*kr('YY'))/4 for x in(1,-1) for z in(1,-1)}
def least2(r):
    # pairs (1,2),(3,4); joint question on 1,3 and on 2,4
    R=np.kron(r,r).reshape([2]*8); R=R.transpose(0,2,1,3,4,6,5,7).reshape(16,16)
    return min(np.trace(R @ np.kron(b,c)).real for b in bell.values() for c in bell.values())
for e,f in ((1,1),(.75,1),(2**-.5,1),(.7,1),(.5,0),(.5,.0),(.55,0)):
    print(f"S={4*e:.4f} f={f} least chance one pair {least1(rho(e,f)):+.4f}, two pairs {least2(rho(e,f)):+.4f}, eig {np.linalg.eigvalsh(rho(e,f)).min():+.4f}")
# random tables: S^2<=8 whenever least2>=0 ?
rng=np.random.default_rng(1);bad=0;top=0
for _ in range(20000):
    c=rng.uniform(-1,1,15)
    r=(np.eye(4)+sum(x*M[l] for x,l in zip(c,lab)))/4
    d=dict(zip(lab,c)); s4=sum(d[k]**2 for k in('XX','XZ','ZX','ZZ'))
    if least2(r)>=0:
        top=max(top,s4)
        if s4>1+d['YY']**2-d['YI']**2-d['IY']**2+1e-9: bad+=1
print('exceptions',bad,'largest sum of squares',round(top,3))
