from lin import *
q=3
def trace(L,kind,ts):
    A=torus(L,1); S=step(A,1,q); n=L
    print('ring',L,'supply',kind,'| t : smallest r holding 1, 2 quantities; outside of that arc holds; arc r2-1 holds')
    for t in ts:
        St=np.eye(2*n,dtype=np.int64)
        for _ in range(t): St=(S @ St)%q
        K=supply(kind,n,[0],q,None); r1=r2=None; 
        for r in range(L//2+1):
            R=sorted({x%n for x in range(-r,r+1)}); a=len(FR(St,R,K,[0],q))
            if r1 is None and a>=1: r1=r; o1=len(FR(St,[i for i in range(n) if i not in R],K,[0],q))
            if a==2: r2=r; o2=len(FR(St,[i for i in range(n) if i not in R],K,[0],q)); break
            prev=a
        print('  t',t,':',r1,r2,'| outside',o1 if r1 is not None else None,o2 if r2 is not None else None,'| one less:',prev if r2 else '-')
for k in ('c','p','full'): trace(41,k,[1,2,3,5,8,12,16])
trace(41,'none',[1,2,3,5,8,12,16])
# search: one quantity held by two disjoint regions, half-known
def search(A,n,name,kinds,ts,q):
    S=step(A,1,q); St=np.eye(2*n,dtype=np.int64); hits=0
    for t in range(max(ts)+1):
        if t in ts:
            for kind in kinds:
                K=supply(kind,n,[0],q,None)
                h=[(i,j) for i in range(n) for j in range(i,n)]
                D={}
                for R in h:
                    R=sorted(set(R)); a=FR(St,R,K,[0],q)
                    if len(a)==1:
                        b=FR(St,[i for i in range(n) if i not in R],K,[0],q)
                        D[tuple(R)]=(a.tolist(),b.tolist())
                if D:
                    hits+=1
                    if hits<=4:
                        k=min(D,key=lambda z:len(z)); print(name,'q',q,'t',t,kind,'region',k,'holds',D[k][0],'rest holds',D[k][1],'; number of 1-2 cell regions',len(D))
        St=(S @ St)%q
    if not hits: print(name,'q',q,'none')
for qq in (2,3,5): search(torus(8,1),8,'ring8',('c','p'),range(1,14),qq)
search(torus(5,2),25,'d2L5',('c','p'),range(1,7),3)
# three later readers with random half-known supplies
rng=np.random.default_rng(5); N=bad=two=0; A=torus(9,1); n=9; S=step(A,1,q); T=[0,1]; O=om(2)
for t in range(1,13):
    St=np.linalg.matrix_power(S.astype(object),t)%q; St=St.astype(np.int64)
    for _ in range(12):
        K=supply('rand',n,T,q,rng); w=rng.integers(0,3,n)
        F=[FR(St,list(np.nonzero(w==k)[0]),K,T,q) for k in range(3)]; N+=1
        for i,j in ((0,1),(0,2),(1,2)): bad+=bool(np.any((F[i] @ O @ F[j].T)%q)); two+= len(F[i])>0 and len(F[j])>0
print('three readers: cases',N,'pairs both informed',two,'non-commuting pairs',bad)
