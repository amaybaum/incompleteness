from rk import *
test('N d=3 nn L=5',nodeN,6,3,5,nn(3))
test('N d=3 nn L=6',nodeN,6,3,6,nn(3))
test('N d=3 nn L=4',nodeN,6,3,4,nn(3))
test('N d=2 nn L=4',nodeN,4,2,4,nn(2))
test('N d=2 range2 L=7',nodeN,4,2,7,box(2,2))
# print the extra ones for L=4,d=2? basis of nullspace mod P
def null(step,K,d,L,rs):
    n=len(feats(np.zeros((K,)+(L,)*d,int),d,rs)); rows=[]
    for _ in range(n+25):
        a=rng.integers(-6,7,(K,)+(L,)*d); rows.append([y-x for x,y in zip(feats(a,d,rs),feats(step(a,d),d,rs))])
    M=np.array(rows)%P; piv=[]; r=0
    for c in range(n):
        nz=np.nonzero(M[r:,c])[0]
        if len(nz)==0: continue
        i=r+nz[0]; M[[r,i]]=M[[i,r]]; M[r]=M[r]*pow(int(M[r,c]),P-2,P)%P
        o=np.nonzero(M[:,c])[0]; o=o[o!=r]; M[o]=(M[o]-(M[o,c][:,None]*M[r])%P)%P; piv.append(c); r+=1
    names=[]
    for rr in rs:
        for c in range(K):
            for e in range(K):
                if (tuple(-x for x in rr),e,c)<(tuple(rr),c,e): continue
                names.append((rr,c,e))
    names+=[('lin',c) for c in range(K)]
    for f in [c for c in range(n) if c not in piv]:
        v={names[f]:1}
        for i,c in enumerate(piv):
            x=int(-M[i,f]%P); x=x-P if x>P//2 else x
            if x: v[names[c]]=x
        print(v if len(v)<14 else (len(v),list(v.items())[:14]))
null(nodeN,6,3,4,nn(3))
