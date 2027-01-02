"""One AND device (lane programme). The choice is made by a hand near the device: two cells of the question lane are flipped
at height -L, one slot apart, at a tick fixed in advance. Compared: answers in the plain code and in the equal-delay code."""
import numpy as np, itertools
def lanes(a0,b0,T,hand=()):
    """a0,b0: (K,...) lists of start ticks per history; hand: list per history of (tick, height). Returns firing ticks."""
    K=len(a0); L=2*T+40; z0=T+20
    a=np.zeros((2,K,L),bool); b=a.copy(); f=np.zeros((2,K),bool); out=[]
    for k in range(K):
        for t in a0[k]: a[0,k,z0-t]^=1; a[1,k,z0-t+1]^=1
        for t in b0[k]: b[0,k,z0+t]^=1; b[1,k,z0+t-1]^=1
    H={}
    for k,h in enumerate(hand):
        for t,z in h: H.setdefault(t,[]).append((k,z0+z))
    for n in range(T):
        for k,z in H.get(n+1,()): a[1,k,z]^=1           # slice n+1 is the newer one
        e=(n+1)%2==0
        nf=f[0]^(e&a[1][:,z0]&b[1][:,z0])
        def adv(l):
            u=l[1]; s=np.zeros(u.shape,np.int8); s[:,1:]+=u[:,:-1]; s[:,:-1]+=u[:,1:]; c=np.zeros(u.shape,np.int8); c[:,z0]=f[1]
            return np.stack([u,l[0]^(s>c)])
        for l in (a,b):
            pass
        bad=f[1]&~((a[1][:,z0+1]|b[1][:,z0+1])&(a[1][:,z0-1]|b[1][:,z0-1])); assert not bad.any()
        a,b=adv(a),adv(b); f=np.stack([f[1],nf]); out.append(nf)
    out=np.array(out); return [list(np.nonzero(out[:,k])[0]+2) for k in range(K)],(a,b,z0)
def equal_code(N,Q,P,LEAD,base,dt=0,dz=0,cyc_shift=None,hand=True):
    """all 8^N histories (c,y0,y1 per cycle). returns number with a wrong or missing answer, kinds of failure"""
    hist=list(itertools.product(itertools.product((0,1),repeat=3),repeat=N)); a0=[];b0=[];hd=[];exp=[]
    for h in hist:
        A=[];B=[];E=[];X=[]
        for j,(c,y0,y1) in enumerate(h):
            t0=base+P*j; D=2*j                                  # equal delay: j answers before cycle j
            B+=[t0+Q*y0,t0+Q*(2+y1)]
            sh=(cyc_shift==j or cyc_shift is None)
            for s in (2*c,2*c+1):
                t=t0+Q*s
                if hand:
                    late=2 if (s==2*c+1 and not (y0,y1)[c]) else 0       # not used for timing: the hand doesn't know the answer
                    X.append((t+D-LEAD+(dt if sh else 0),-LEAD+(dz if sh else 0)))
                else: A.append(t)
            E.append(t0+D+Q*(2*c+(y0,y1)[c])+1)
        a0.append(A);b0.append(B);hd.append(X);exp.append(E)
    got,_=lanes(a0,b0,base+(P+2)*N+20,hd)
    return hist,got,exp
if __name__=='__main__':
    for N,Q,P in ((1,12,60),(2,12,60),(3,12,60)):
        h,g,e=equal_code(N,Q,P,5,30)
        print('equal-delay code, hand',N,'cycles:',sum(x!=y for x,y in zip(g,e)),'wrong of',len(h))
    for N,Q,P in ((3,4,16),(3,6,24)):
        h,g,e=equal_code(N,Q,P,5,30,hand=False)
        print('equal-delay code, all in lanes, slots',Q,'ticks:',sum(x!=y for x,y in zip(g,e)),'wrong of',len(h))
    # plain code: fact i in slot i only if 1; one question signal; hand timed for no delay
    for hand in (1,0):
        H=list(itertools.product(itertools.product((0,1),repeat=3),repeat=2)); a0=[];b0=[];X=[];E=[]
        for h in H:
            A=[];B=[];x=[];e=[];d=0
            for j,(c,y0,y1) in enumerate(h):
                t0=30+40*j
                B+=[t0+12*i for i,y in enumerate((y0,y1)) if y]
                if hand: x.append((t0+12*c-5,-5))
                else: A.append(t0+12*c)
                if (y0,y1)[c]: e.append(t0+12*c+d+1); d+=2
            a0.append(A);b0.append(B);X.append(x);E.append(e)
        g,_=lanes(a0,b0,140,X); print('plain code,','hand' if hand else 'all in lanes','2 cycles:',sum(list(p)!=q for p,q in zip(g,E)),'wrong of',len(H))
    # displaced choice in the first of two cycles
    print('displaced hand (ticks, cells): cycle 1 right/missing/wrong, cycle 2 right/missing/wrong, of 64')
    for dt,dz in ((0,0),(1,0),(-1,0),(2,0),(-2,0),(0,1),(0,-1),(0,2),(1,1),(1,-1),(2,2),(-3,-3),(4,0),(6,0),(12,0)):
        h,g,e=equal_code(2,12,80,9,40,dt,dz,0); r=[[0,0,0],[0,0,0]]
        for a,b in zip(g,e):
            for j in (0,1):
                w=[t for t in a if 40+80*j-6<=t<40+80*j+60]
                r[j][0 if w==[b[j]] else 1 if not w else 2]+=1
        print((dt,dz),r)
