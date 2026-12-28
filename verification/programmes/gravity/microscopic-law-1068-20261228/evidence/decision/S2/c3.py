import sys; from c1 import *
def kern(q,T,cut):
    if not cut: return kernels(q,2,T)
    A,B=kernels(q,1,T); f=lambda a:{(k[0],0):v for k,v in a.items()}
    return [f(a) for a in A],[f(b) for b in B]
def run(q,W,ln,TT,cut):
    K=kern(q,max(TT),cut); out=[]
    # tick -1 form = B only: prepend
    A=[{}]+K[0]; B=[{(0,0):1}]+K[1]; K2=(A,B)
    for T in TT:
        N=2*(2*T+ln+W)+9
        def add(b,t,s):
            for tt in(t,t+1):
                for i in range(W):
                    for j in range(ln): b.add(form(K2,tt,(i+s,j),q,N,2))
        for s in range(0,T+W+1):
            b=Basis2() if q==2 else Basis(q); add(b,0,0); r0=b.r
            add(b,T,s); d=4*W*ln-b.r
            if d: out.append((T,s,d))
    return out
q,W,ln=map(int,sys.argv[1:4]); TT=eval(sys.argv[4]); cut=len(sys.argv)>5
o=run(q,W,ln,TT,cut)
print("q",q,"W",W,"len",ln,"T",TT,"cut" if cut else "rule","last dependent T:",max([x[0] for x in o],default=None),"(T,shift,deficit):",o[-4:])
