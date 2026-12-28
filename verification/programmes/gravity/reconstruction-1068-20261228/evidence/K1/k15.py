import numpy as np
r=np.random.default_rng(2);n=400
def half(x,z,p,w):
    s=np.arange(p,n,2)
    for A,B in((x,z),(z,x)):
        new=A[s-1]+A[(s+1)%n]-A[s];ok=w(new,B[s])==w(A[s],B[s]) if A is x else w(B[s],new)==w(B[s],A[s]);A[s]=np.where(ok,new,A[s]);R.append(ok.mean())
q=lambda x:int(((np.roll(x,-1)-x)**2).sum())
i=np.arange(n)
for nm,w in(("w=(x-z)^2",lambda x,z:(x-z)**2),("w=1 if x=z",lambda x,z:(x==z)*1),("w=x z mod 2",lambda x,z:(x*z)%2),("w=0",lambda x,z:0*x)):
    x=np.rint(20*np.cos(2*np.pi*3*i/n)).astype(int);z=np.rint(20*np.sin(2*np.pi*2*i/n)).astype(int);W0=w(x,z).copy();a=(q(x),q(z),int(W0.sum()));sl=(sorted(np.roll(x,-1)-x));R=[]
    for t in range(300):half(x,z,0,w);half(x,z,1,w)
    print(nm,"start E_x,E_z,W",a,"end",(q(x),q(z),int(w(x,z).sum())),"w at every place unchanged",(w(x,z)==W0).all(),"slopes only permuted",sorted(np.roll(x,-1)-x)==sl,"moves allowed %.2f"%np.mean(R))
# K1's variant: rotate (p,q)=(slope difference of x, of z) by 90 degrees when parities agree
def rot(x,z,p,inv=False):
    s=np.arange(p,n,2);l=s-1;h=(s+1)%n;Sx=x[l]+x[h];Sz=z[l]+z[h];P=Sx-2*x[s];Q=Sz-2*z[s] # P = second difference
    ok=(P-Q)%4==0;ok=((P-Q)%2==0);P2=np.where(ok,Q if not inv else -Q,-P);Q2=np.where(ok,-P if not inv else P,-Q)
    x[s]=(Sx-P2)//2;z[s]=(Sz-Q2)//2
    assert ((Sx-P2)%2==0).all() and ((Sz-Q2)%2==0).all()
x=np.rint(20*np.cos(2*np.pi*3*i/n)).astype(int);z=0*x;x0=x.copy();print("variant",q(x),q(z),end=" -> ")
for t in range(300):rot(x,z,0);rot(x,z,1)
print(q(x),q(z),"sum",q(x)+q(z),end=" ")
for t in range(300):rot(x,z,1,True);rot(x,z,0,True)
print("back at start",(x==x0).all() and (z==0).all())
