# Own contents, one-to-one law, a switch that undoes itself: do longer plans expose?  Bodies 0..4.  Exact over all open bits.
# S acts on (0;1,2) and (0;3,4).  x0 += z z' + pad, x of partners as usual.
import numpy as np, sys
from itertools import product
N=5; NP=5
A=np.array(list(product((0,1),repeat=3+NP)),dtype=np.uint8)      # z0,z1,z2 open; z3 open? see start; pads
def start():
    z=np.zeros((N,len(A)),np.uint8); x=np.zeros((N,len(A)),np.uint8)
    z[:3]=A[:,:3].T; return z,x                                    # 0,1,2 blanks (X=+ sure); 3,4: Z=+ sure, X open
acts={'S':(0,1,2),"S'":(0,3,4),'C31':(3,1),'C13':(1,3),'K02':(0,2),'K01':(0,1),'F1':(1,),'F0':(0,),'T0':(0,),'T1':(1,)}
def run(word,kind,blank3=False):   # blank3: body 3 is a blank (Z open, X=+) instead of Z=+ sure
    z,x=start()
    if blank3: z[3]=A[:,-1]
    else: x[3]=A[:,-1]
    x[4]=A[:,-2]
    st=[()]*N; pads={}
    def pad(key):
        k={'none':None,'fixed':0,'pair':key[0],'tape':key}[kind]
        if kind=='none': return 0
        if k not in pads: pads[k]=len(pads)
        if pads[k]>=NP-2: raise OverflowError
        return A[:,3+pads[k]]
    for a in word:
        b=acts[a]
        tops=[st[i][-1] if st[i] else None for i in b]
        back=all(t is not None and t==tops[0] and t[0]==a for t in tops)
        tok=tops[0] if back else (a,tuple(st[i] for i in b))
        if a[0]=='S':
            i,j,k=b; x[i]=x[i]^(z[j]&z[k])^pad(tok); x[j]=x[j]^(z[i]&z[k]); x[k]=x[k]^(z[i]&z[j])
        elif a[0]=='C': i,j=b; z[j]=z[j]^z[i]; x[i]=x[i]^x[j]      # j reads Z of i
        elif a[0]=='K': i,j=b; x[i]=x[i]^z[j]; x[j]=x[j]^z[i]
        elif a[0]=='F': z[b[0]]=z[b[0]]^1
        elif a[0]=='T': i=b[0]; z[i],x[i]=x[i].copy(),z[i].copy()
        for i in b: st[i]=st[i][:-1] if back else st[i]+(tok,)
    return z,x
def lean(z,x,who=(0,1,2)):    # largest |lean| of one quantity of a body when a record on all others makes the other quantity sure
    m=0.
    for i in who:
        o=[j for j in range(N) if j!=i]
        for s in product((0,1),repeat=N-1):
            r=np.zeros(len(A),np.int64)
            for j,q in zip(o,s): r=2*r+(x if q else z)[j]
            n=np.bincount(r,minlength=16).astype(float); g=n>0
            zz=np.bincount(r,z[i],16)[g]/n[g]; xx=np.bincount(r,x[i],16)[g]/n[g]
            lz=abs(1-2*zz); lx=abs(1-2*xx)
            m=max(m,*(lx[lz==1].tolist() or [0]),*(lz[lx==1].tolist() or [0]))
    return m
L=int(sys.argv[1]); KINDS=sys.argv[2:] or ('none','fixed','pair','tape')
z,x=run(('S','S'),'tape'); z0,x0=run((),'tape'); print("S twice is nothing (contents equal):",bool((z==z0).all() and (x==x0).all()))
print("start: lean",lean(z0,x0))
w=('S','C31','S','C31')
for kind in ('none','fixed','pair','tape'):
    z,x=run(w,kind,True)
    print(f"switch, 1 reads 3, switch, 1 reads 3; pad {kind:5}: partner 2 shows Z0*Z3 {bool((x[2]==(z[0]&z[3])).all())}; X0 shows Z2*Z3 {bool((x[0]==(z[2]&z[3])).all())}; lean {lean(z,x,(0,2,3))}")
for kind in KINDS:
    first=None; n=bad=skip=0; top=0
    for l in range(1,L+1):
        for w in product(acts,repeat=l):
            if 'S' not in w: continue
            try: z,x=run(w,kind)
            except OverflowError: skip+=1; continue
            n+=1; v=lean(z,x); top=max(top,v)
            if v>0: bad+=1
            if v>=1 and first is None: first=w
    print(f"pad {kind:5}: {n} plans up to length {L}, left out {skip}; with any lean {bad}; greatest lean {top}; first exposure: {' '.join(first) if first else 'none'}")
