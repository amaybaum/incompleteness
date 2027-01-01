from extended import *
from collections import defaultdict

O=(0,0,0)
P=(1,0,0)
B=(1,1,0)
def ball(c,r):
    return [(x+c[0],y+c[1],z+c[2]) for x,y,z in product(range(-r,r+1),repeat=3) if abs(x)+abs(y)+abs(z)<=r]
def nn(c):
    return [s for s in ball(c,1) if s!=c]
def cones(c,n):
    return [{v:nn(v) for v in ball(c,i)} for i in range(n+1)]
def step3(a,b,D,law):
    if law==8:
        return {v:((sum(b[w] for w in N)+1)//3-a[v])%8 for v,N in D.items()}
    return {v:(sum(b[w] for w in N)-a[v])%(-law) for v,N in D.items()}
def put(r,v,z,q=8):r[v]=(r[v]+z)%q
bits=tuple(product(range(2),repeat=3))
def small():
    D=cones(O,5)
    for law in [8,-2,-8]:
        q=abs(law)
        for bias in [2,0]:
            scores=[[0,0] for _ in range(5)]
            for x,y,j in bits:
                a,b=[dict.fromkeys(D[5],3%q) for _ in range(2)]
                e=f=dict.fromkeys(D[5],3%q)
                for v,z in [((2,0,0),-x),((-2,0,0),-y),((1,1,0),-1),((0,0,2),-bias)]:put(a,v,z,q)
                trace=[]
                for t in range(1,6):
                    a,b=b,step3(a,b,D[5-t],law)
                    e,f=f,step3(e,f,D[5-t],law)
                    if t==1:
                        put(b,(1,1,0),-j,q)
                        put(b,(-1,-1,0),j,q)
                    trace.append(b[O])
                    scores[t-1][j]+=int(b[O]==(f[O]+[x,y][j])%q)
                print('small',law,bias,x,y,j,trace)
            print('scores of four',law,bias,scores)
if __name__=='__main__': small()

D=cones(P,5)
def field(r,v):
    x,y,z=v
    return 3+((1-2*(y%2))*r.get(z-327,0) if x+y==0 else 0)
def drive(R,T,h,x,y,j,V,probe):
    t=T+1650
    a,b=[{v:field(R[s],v) for v in D[5]} for s in [t-3,t-2]]
    # stock displacement t-3 is +b, t-2 is zero.
    put(a,B,1-h)
    if V:
        put(b,(2,0,1),-x)
        put(b,(1,1,-1),-y)
    else:
        put(b,(1,0,2),-x)
        put(b,(1,0,-2),-y)
        put(b,(2,0,1),-1)
    trace=[]
    for k in range(-1,4):
        a,b=b,step3(a,b,D[3-k],8)
        if k==0:
            put(b,(-1,0,0),probe)
            if V:
                put(b,(1,0,2),1-j)
                put(b,(1,0,-2),j)
            else:
                put(b,(2,0,1),-j)
                put(b,(2,0,-1),j)
        trace.append(b[P])
        if k==1:
            act=b[O]
            g=[b[v] for v in D[1][P]]
    return trace[-3:],act,g
def micro():
    for V in (0,1):
        score=defaultdict(lambda:[[0,0,0],[0,0,0],0])
        failures=0
        for T,m in L:
            for which,source,kind in [('full',True,4),('no-load',True,0),('no-sender',False,4),('front-only',True,1)]:
                R=run(T,m,kind,2,end=T+1651,source=source)
                t=T+1650
                for q in (0,1):
                    v=(0,0,0)
                    total=sum(field(R[t],i) for i in nn(v))+q
                    print('probe',which,T,m,q,((total+1)//3-field(R[t-1],v))%8)
                for h,(x,y,j) in product((0,1),bits):
                    for q in ([0,1] if which=='full' else [1]):
                        trace,act,g=drive(R,T,h,x,y,j,V,q)
                        if which=='full' and q:
                            z=[x,y][j]
                            ans=3+(m+1-h+z+1)//3
                            if act!=3+m or trace[1]!=ans:
                                failures+=1
                            print('trials',T,m,h,x,y,j,act,g,trace,ans)
                        for name,present in [('installed',m==0),('calibrated',m==h),('independent',True),('opposite',m!=h)]:
                            if present:
                                rec=score[which,q,name]
                                rec[2]+=1
                                for a,b in enumerate(trace): rec[j][a]+=int(b==3+[x,y][j])
        print('V',V,'formula failures',failures)
        for key,rec in score.items():print('scores',V,*key,rec)
if __name__=='__main__':micro()
