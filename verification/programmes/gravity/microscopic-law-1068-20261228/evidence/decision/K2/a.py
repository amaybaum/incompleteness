import numpy as np, itertools, sys
def nullity(M,q):
    M=M.copy()%q; r=0; R,C=M.shape
    for c in range(C):
        nz=np.nonzero(M[r:,c])[0]
        if len(nz)==0: continue
        i=r+nz[0]
        if i!=r: M[[r,i]]=M[[i,r]]
        M[r]=M[r]*pow(int(M[r,c]),-1,q)%q
        rows=r+nz[nz>0] if i==r else np.nonzero(M[r+1:,c])[0]+r+1
        if len(rows): M[rows,c:]=(M[rows,c:]-np.outer(M[rows,c],M[r,c:]))%q
        r+=1
        if r==R: break
    return C-r
def inhull(p,m,W):
    # exists l in[0,1]: p-l*m in [0,W-1]^2 (exact with fractions by integer endpoints)
    from fractions import Fraction as F
    lo,hi=F(0),F(1)
    for x,mm in zip(p,m):
        if mm==0:
            if not 0<=x<=W-1: return False
        else: lo=max(lo,F(x-W+1,mm)); hi=min(hi,F(x,mm))
    return lo<=hi
def excess(W,m,rest,q,g=1):
    # rest: window lengths of the remaining axes for f; first remaining axis is time (+), others space(-); plane axes space
    pl=[(a,b) for a in range(m[0]+W) for b in range(m[1]+W)]
    H={p for p in pl if inhull(p,m,W)}
    Gp=[p for p in H if all((p[0]+a,p[1]+b) in H for a,b in((1,0),(-1,0),(0,1),(0,-1)))]
    ins=lambda p:(0<=p[0]<W and 0<=p[1]<W) or (m[0]<=p[0]<m[0]+W and m[1]<=p[1]<m[1]+W)
    lens=[l-2 if g else l for l in rest]; off=1 if g else 0
    V=[p+r for p in Gp for r in itertools.product(*[range(off,off+l) for l in lens])]
    if not V: return 0,0
    eq={}; ent=[]
    k=2+len(rest)
    for j,v in enumerate(V):
        for ax in range(k):
            if ax>=2 and not g: continue
            c=1 if ax==2 else -1
            for s in(1,-1):
                w=list(v); w[ax]+=s; w=tuple(w)
                if ins(w[:2]): continue
                ent.append((eq.setdefault(w,len(eq)),j,c))
    M=np.zeros((max(1,len(eq)),len(V)),dtype=np.int32)
    for i,j,c in ent: M[i,j]+=c
    one=max(0,W-2)**2*int(np.prod(lens))
    ov=max(0,W-2-m[0])*max(0,W-2-m[1])*int(np.prod(lens))
    return nullity(M,q)-(2*one-ov),len(V)
if __name__=="__main__":
    print("control g=0, W=3, diagonal:",[(k,excess(3,(k,k),(3,),3,0)[0]) for k in(5,10,18)],flush=True)
    print("control g=0, off-diagonal (18,9):",excess(3,(18,9),(3,),3,0)[0])
    for q in(2,3,5):
      for W,Ls in((2,(6,10)),(3,(6,10)),(4,(8,))):
        for L in Ls:
          mx=2*W+1; ms=[(a,b) for a in range(W,mx+1) for b in range(a+1)]
          if W<=3: ms+=[(6*W,6*W),(6*W,3*W),(6*W,0)]
          d=[(m,x) for m in ms for x in[excess(W,m,(L,),q)[0]] if x]
          print("d=2 q",q,"W",W,"L",L,"dependent",d,flush=True)
    for q in(2,3):
        ms=[(a,b) for a in range(3,8) for b in range(a+1)]
        print("d=3 q",q,"W 3 L 6x6 dependent",[(m,x) for m in ms for x in[excess(3,m,(6,6),q)[0]] if x],flush=True)
