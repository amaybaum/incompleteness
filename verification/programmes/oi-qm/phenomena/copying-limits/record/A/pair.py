# raw 3-D check: a plane-wave word drives a 1x3x4 box so that a two-cell region (both slices, 16 states) is preserved and cloned twice
import numpy as np
def nb(C):
    s=np.zeros(C.shape,np.int8)
    for a in range(3):
        l=[slice(None)]*3;r=[slice(None)]*3;l[a]=slice(1,None);r[a]=slice(None,-1);l=tuple(l);r=tuple(r)
        s[r]+=C[l]; s[l]+=C[r]
    return s
LM=5
def run(sol,p,c,R,noapp=False):
    """sol[w]=(a,word). cells (0,y,z), y<3,z<4, index y+3z. finite preparation on the cube |.|<=R, vacuum outside. returns start and end contents of the box"""
    u={}
    for w in(0,1):
        S=LM+((LM^w)&1)
        for j,ch in enumerate(sol[w][1]): u[S+2*(j+1)]=int(ch)
    T=2*len(sol[0][1]); n=2*R+1; ax=np.arange(-R,R+1); l=ax[:,None,None]+ax[None,:,None]+ax[None,None,:]
    top=3*R+5; tab=np.zeros(2*top+1,np.uint8)
    for s,b in u.items():
        if abs(s)<=top: tab[s+top]=b
    P=tab[l-1+top].copy(); C=tab[l+top].copy()
    for t,A in((-1,P),(0,C)):
        for z in range(4):
            for y in range(3):
                i=y+3*z; w=(y+z+t)&1; v=sol[w][0]>>i&1
                if y==0 and z<2: v=(p if t<0 else c)[z]
                elif noapp: v=0
                A[R,R+y,R+z]=v
    st=(P[R,R:R+3,R:R+4].copy(),C[R,R:R+3,R:R+4].copy())
    for _ in range(T):
        s=nb(C); P,C=C,P^((s>=2)&(s<=4)).astype(np.uint8)
    return st,(P[R,R:R+3,R:R+4],C[R,R:R+3,R:R+4])
def ok(sol,cl,R,**k):
    good=0
    for m in range(16):
        p=(m&1,m>>1&1);c=(m>>2&1,m>>3&1); _,(O,W)=run(sol,p,c,R,**k)
        good+=all(tuple(O[y,z:z+2])==p and tuple(W[y,z:z+2])==c for y,z in cl)
    return good
if __name__=="__main__":
    import re,sys
    S={0:[],1:[]}
    for ln in open('w.txt'):
        m=re.match(r'world (\d) apparatus (\d+) word (\d+) N=16 T=32 clones at(.*)',ln)
        if m: S[int(m[1])].append((int(m[2]),m[3],set(re.findall(r'\((\d),(\d)\)',m[4]))))
    for a in S[0]:
        for b in S[1]:
            cl=a[2]&b[2]; print(a,b,sorted(cl))
            if len(cl)>=2:
                C=[(0,0)]+[(int(y),int(z)) for y,z in cl]; print("raw 3-D, states cloned:",ok((a,b),C,36),"of 16; control without apparatus:",ok((a,b),C,36,noapp=True))
