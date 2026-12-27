# independent numerical simulation (evidence only): full kernel for general a, KS-prepared b
import math,random
random.seed(5);p=.34;k=.8
c=(2*p-(1+p)*(1-k*k))/(2*(.5+2*p)*k**3/3);h=(p-c*k**3/3)/(1-k*k);A_=(p-4*p*c*k**3/3)/(1-k*k)
n=4000;I=sum(math.sqrt((1-u*u)*(1-c*c*u*u)) for u in [(i+.5)*k/n for i in range(n)])*k/n/2; red=p/I
def sph():
    z=random.uniform(-1,1);f=random.uniform(0,2*math.pi);s=math.sqrt(1-z*z);return [s*math.cos(f),s*math.sin(f),z]
def run(a,b,M):  # a=(ax,0,az)
    D={};tot=0
    sn=a[0]
    for _ in range(M):
        l=sph();w=4*max(sum(x*y for x,y in zip(l,b)),0)
        if w==0: continue
        u=l[0];s=math.sqrt(1-u*u);sg=1 if u>0 else -1
        cf,sf=l[1]/s,l[2]/s   # b' = (C, S*(cf,sf)) in (y,z)
        be=sph()
        if abs(u)>k:
            q=[(1+x*h+y*A_+x*y*p)/4 for x in(1,-1) for y in(1,-1)];i=random.choices(range(4),q)[0]
            bx=[1,1,-1,-1][i]*sg;ax=[1,-1,1,-1][i]*sg
            # B hidden state: definite along x, random otherwise -> response x only
            al=[ax,0,0];rb=[bx,0,0]
        else:
            C=c*u;S=math.sqrt(1-C*C)
            if random.random()>(1+C*be[0])/(1+abs(C)): be=[-x for x in be]
            # (accept/flip gives density proportional to? corrected by weight below)
            pr=(1+C*be[0])/(1+abs(C)); qr=(1-C*be[0])/(1+abs(C)); w*=(1+C*be[0])/(pr+(1-qr))
            d=1+C*be[0]
            e=red if True else 1
            # tensor target: ZZ=q sf, ZY=q cf, YY=-q sf, YZ=q cf
            al=[2*p*(be[0]+C)/d, e*S*(-sf*be[1]+cf*be[2])/d, e*S*(cf*be[1]+sf*be[2])/d]
            rb=[math.copysign(1,x) for x in be]
        wf=w*(1+a[2]*al[2]); al2=[sn*al[0]/(1+a[2]*al[2]),sn*al[1]/(1+a[2]*al[2]),(al[2]+a[2])/(1+a[2]*al[2])]
        assert sum(x*x for x in al2)<=1+1e-9
        tot+=w
        P=[1]+al2;Q=[1]+rb
        for i in range(4):
            for j in range(4): D[i,j]=D.get((i,j),0)+wf*P[i]*Q[j]
    return {k_:v/tot for k_,v in D.items()}
def target(a,b):
    ax,ay,az=a;bx,by,bz=b
    T=dict(((i,j),0) for i in range(4) for j in range(4))
    T[0,0]=1;T[3,0]=az;T[0,1]=p*bx;T[3,1]=p*az*bx;T[1,1]=p*ax;T[1,0]=p*ax*bx
    T[3,3]=p*bz;T[0,3]=p*az*bz;T[3,2]=p*by;T[0,2]=p*az*by
    T[2,2]=-p*ax*bz;T[2,3]=p*ax*by
    return T
for a,b in [((1,0,0),(0,0,1)),((1,0,0),(1,0,0)),((.6,0,.8),(0.48,0.6,0.64)),((.8,0,-.6),(0,1,0))]:
    D=run(a,b,120000);T=target(a,b);print(a,b,"max deviation",round(max(abs(D[x]-T[x]) for x in T),4))
