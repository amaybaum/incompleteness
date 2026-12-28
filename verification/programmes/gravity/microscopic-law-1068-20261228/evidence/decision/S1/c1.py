import numpy as np, sys
def S(x):
    s=np.zeros_like(x)
    for i in range(x.ndim): s+=np.roll(x,1,i)+np.roll(x,-1,i)
    return s
def orbit(d,q,Tm,pad,init):
    L=2*(Tm+pad)+1; c=(Tm+pad,)*d
    a=np.zeros((L,)*d,np.int16); b=a.copy()
    for (sl,off,val) in init: (a if sl==0 else b)[tuple(x+y for x,y in zip(c,off))]=val%q
    out=[]
    for t in range(1,Tm+1):
        a,b=b,(S(b)-a)%q
        out.append(int(np.count_nonzero(a|b)))
    return out
def blocks(N,q):
    r=[];m=0
    while q**m<=len(N):
        hi=min(q**(m+1)-1,len(N)); s=N[q**m-1:hi]; k=min(range(len(s)),key=lambda i:s[i])
        r.append((q**m,hi,s[k],q**m+k,N[q**m-1])); m+=1
    return r
for d,q,Tm in [(2,2,255),(2,3,242),(2,4,255),(2,5,130),(3,2,40),(3,3,40)]:
    N=orbit(d,q,Tm,2,[(1,(0,)*d,1)])
    k=60 if d==2 else 15
    assert N[:k]==orbit(d,q,k,9,[(1,(0,)*d,1)])
    print('d',d,'q',q,'[from,to,minN,argmin,N(q^m)]',blocks(N,q),flush=True)
for d,q,m in [(2,3,4),(2,5,3),(2,2,6),(3,3,3)]:
    P=q**m; L=2*P+5; a=np.zeros((L,)*d,np.int16); b=a.copy(); b[(P+2,)*d]=1  # U_{-1}=0,U_0=1
    p2=None
    for t in range(1,P+1):
        p2=a if t==P else p2      # placeholder, set below
        prev=a; a,b=b,(S(b)-a)%q
        U_P,U_Pm1,U_Pm2=b,a,prev
    print('P3 d',d,'q',q,'P',P,'cells in U_P-U_{P-2}:',np.count_nonzero((U_P-U_Pm2)%q),' in U_P:',np.count_nonzero(U_P))
o=orbit(1,3,200,2,[(1,(0,),1),(0,(1,),1)]); print('control d=1 sliding char: max N',max(o))
x=np.zeros((250,250),np.int16); x[0,0]=1; r=[]
for t in range(1,244):
    x=(x+np.roll(x,1,0)+np.roll(x,1,1))%3
    if t in(1,3,9,27,81,243): r.append(int(np.count_nonzero(x)))
print('control first-order rule N(3^m)',r)
