from dev import *
z=np.arange(-900,901)
Bs=np.arange(250,570,2)
out=[]
for A in(310,514):
    def st(t): return (clock(t)*(abs(z)==72)+pulse(z,t,0)+pulse(z,t,A)+pulse(-z,t,Bs[:,None])).astype(np.int8)
    a,b=st(-1),st(0); acc=[]
    for t in range(1,731):
        a,b=step(a,b)
        if t in(620,624,640,660,680,700,728): acc.append(b[:,900+72])
    out.append(np.array(acc))
for i,Bv in enumerate(Bs):
    if Bv%2==0 and (abs(int(Bv)-310)<=30 or abs(int(Bv)-514)<30): print(Bv,out[0][:,i],out[1][:,i])
