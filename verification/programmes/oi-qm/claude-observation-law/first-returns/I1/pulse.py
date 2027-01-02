import numpy as np
L=161;c=L//2;I,J=np.mgrid[0:L,0:L];r=np.hypot(I-c,J-c)
nb=lambda x:np.roll(x,1,0)+np.roll(x,-1,0)+np.roll(x,1,1)+np.roll(x,-1,1)
def go(x0,kind,T,marks):
    b=x0.copy();x=x0.copy();out={0:x.copy()}
    e0=2*(b*b).sum()+2*(x*x).sum()-(b*nb(x)).sum()
    for t in range(1,T+1):
        S=nb(x)
        if kind=='W': y=np.where(S%2==0,S//2-b,b)
        elif kind=='F': y=(S+1)//2-b
        else: y=S/2-b
        b,x=x,y
        if t in marks: out[t]=x.copy()
    e1=2*(b*b).sum()+2*(x*x).sum()-(b*nb(x)).sum()
    return out,e0,e1
rad=lambda x:(np.abs(x)*r).sum()/np.abs(x).sum()
for A in (50,500,5000):
    x0=np.rint(A*np.exp(-r**2/72)).astype(np.int64)
    m=(20,50,100)
    W,e0,e1=go(x0,'W',100,m);F,_,_=go(x0,'F',100,m);R,_,_=go(x0.astype(float),'R',100,m)
    print("A",A,"energy W",e0,e1,"start radius %.1f"%rad(x0))
    for t in m:
        co=lambda a,b:(a*b).sum()/np.sqrt((a*a).sum()*(b*b).sum()+1e-30)
        sm=lambda a:sum(np.roll(np.roll(a,i,0),j,1) for i in range(-2,3) for j in range(-2,3))
        print("  t",t,"radius linear %.1f W %.1f floor %.1f | corr with linear: W %.2f floor %.2f; smoothed 5x5: W %.2f floor %.2f; max|x| W %d lin %.1f"%(rad(R[t]),rad(W[t]),rad(F[t]),co(W[t],R[t]),co(F[t],R[t]),co(sm(W[t].astype(float)),sm(R[t])),co(sm(F[t].astype(float)),sm(R[t])),np.abs(W[t]).max(),np.abs(R[t]).max()))
