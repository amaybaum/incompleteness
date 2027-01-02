# all plans of one side on (half, record, note): 8x2 whole-number tables K (column = value the half had); any pair
import numpy as np, itertools, sys
from fractions import Fraction as F
Z=np.array(list(itertools.product((0,1),repeat=3)))
def perm(f): return np.array([int(''.join(map(str,f(list(z)))),2) for z in Z])
G=[]
for i in range(3): G.append(('t',i))
def mk(ctrl,R):
    def f(z):
        if all(z[c] for c in ctrl): z[R]^=1
        return z
    return perm(f)
pair=[mk([i],j) for i in range(3) for j in range(3) if i!=j]
steer=[mk([i for i in range(3) if i!=j],j) for j in range(3)]
def step(T,st):
    out=[T[:,p,:] for p in pair+(steer if st else [])]
    for i in range(3):
        b=1<<(2-i); lo=np.array([k for k in range(8) if not k&b]); U=np.empty_like(T)
        U[:,lo]=T[:,lo]+T[:,lo|b]; U[:,lo|b]=T[:,lo]-T[:,lo|b]; out.append(U)
    X=np.concatenate(out)
    while True:
        ev=~(X&1).any(axis=(1,2)); 
        if not ev.any(): break
        X[ev]//=2
    fl=X.reshape(len(X),16); s=np.sign(fl[np.arange(16*0+len(X)),(fl!=0).argmax(1)]); return X*s[:,None,None]
def uniq(X):
    v=np.ascontiguousarray(X.reshape(len(X),16)).view('V16').ravel(); _,i=np.unique(v,return_index=True); return X[np.sort(i)]
def dirs(T):
    r=T.reshape(-1,2).astype(int); r=r[(r!=0).any(1)]; g=np.gcd(abs(r[:,0]),abs(r[:,1])); r=r//g[:,None]
    return set(map(tuple,np.unique(r,axis=0)))
def check(T):
    # K^T K must be a multiple of 1 : far side sees nothing, whatever it asks, whatever the pair
    K=T.astype(int); g=np.einsum('nai,naj->nij',K,K)
    bad=int((g[:,0,1]!=0).sum()+(g[:,0,0]!=g[:,1,1]).sum()); N=g[:,0,0]
    # two guesses in two different cells: Bell sum with T
    best={}
    sg=1-2*Z
    q=np.einsum('ac,nai,naj->ncij',sg,K,K)
    gz=(q[:,:,0,0]-q[:,:,1,1])/2/N[:,None]; gx=q[:,:,0,1]/N[:,None]
    for nm,c,s in (('82/29',21/29,20/29),('4',1,1)):
        e0=gz*c+gx*s; e1=gz*s-gx*c      # with B's question 0, 1
        m=0;one=0
        for i in range(3):
            one=max(one,0)
            for j in range(3):
                if i!=j:
                    for a in (1,-1):
                        for b in (1,-1): m=max(m,(a*(e0[:,i]+e1[:,i])+b*(e0[:,j]-e1[:,j])).max())
        best[nm]=(round(float(m),6), round(float((abs(e0+e1).max()+abs(e0-e1).max())),6))
    return bad,best
S0=np.zeros((1,8,2),dtype=np.int8); S0[0,0,0]=1; S0[0,4,1]=1
def bfs(st,L):
    seen=S0; new=S0; D=dirs(S0); bad=0; l=0
    while len(new) and l<L:
        l+=1; X=uniq(step(new,st)); assert abs(X.astype(int)).max()<60
        a=np.concatenate([seen,X]); v=np.ascontiguousarray(a.reshape(len(a),16)).view('V16').ravel()
        _,i=np.unique(v,return_index=True); i=np.sort(i); new=a[i[i>=len(seen)]]; seen=a[i]
        if not len(new): print('closed: nothing new at length',l); break
        b,be=check(new); D|=dirs(new); 
        u=np.array([((x*x-y*y)/(x*x+y*y),2*x*y/(x*x+y*y)) for x,y in D]); mx=(u @ np.array([[1,1],[1,-1]]) @ u.T).max()
        print('steered' if st else 'plain','length',l,'tables',len(seen),'signals',b,'both-answers sum/separate sum',be,'directions',len(D),'smallest chance factor at S=4: %.4f; largest S without negative chance %.5f'%(1-mx,4/mx),flush=True)
bfs(False,99); bfs(True,int(sys.argv[1]))
