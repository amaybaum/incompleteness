"""Exact (fractions). 1 balls as ways; 2 third order; 3 recombination with marks; 4 uncopied test; 5 ports; 6 phases."""
from fractions import Fraction as F
import random
random.seed(5)
def hit(m,n,u,v): return ((m-n)*u+2*n*v)/(m+n),(2*m*u+(n-m)*v)/(m+n)
print("1 TWO BALLS, masses 3 and 1, heavy one has all the energy")
u,v=hit(F(3),F(1),F(1),F(0)); E=3*F(1)
a,b=3*u*u/E,v*v/E; u2,v2=hit(F(3),F(1),u,v)
print("  energy shares after one collision",a,b," after the second",3*u2*u2/E,v2*v2/E," a blind token with the same shares",a*a+b*b)
print("2 THREE WAYS: n balls, random masses and speeds, 12 random collisions, a way is shut by stopping its ball at the start")
def third(power,N=200):
    bad=0;big=F(0);loss=0
    for _ in range(N):
        n=4;m=[F(random.randint(1,6)) for _ in range(n)];v0=[F(random.randint(-4,4)) for _ in range(n)]
        net=[random.sample(range(n),2) for _ in range(12)]
        def run(S):
            v=[v0[i] if i in S or i==3 else F(0) for i in range(n)]
            e0=sum(m[i]*v[i]**2 for i in range(n))
            for i,j in net: v[i],v[j]=hit(m[i],m[j],v[i],v[j])
            return v,sum(m[i]*v[i]**2 for i in range(n))-e0
        def g(S):
            v,d=run(S); return m[0]*abs(v[0])**power,d
        sets=[(0,1,2),(0,1),(0,2),(1,2),(0,),(1,),(2,),()]
        r=[g(S) for S in sets]; loss+=sum(x[1]!=0 for x in r)
        t=r[0][0]-r[1][0]-r[2][0]-r[3][0]+r[4][0]+r[5][0]+r[6][0]-r[7][0]
        bad+=t!=0
    return bad,loss
for p in (1,2,3,4):
    b_,l=third(p); print(f"  count like |speed|^{p}: third-order term non-zero in {b_} of 200 networks; energy lost in {l} runs")
print("3 RECOMBINATION (body yes along 0, contact along 60, device turned by phi, contact run back, asked 0)")
# amounts on ways 'yes','no' in velocities of masses 3,1; phase as a turn of the velocity in the plane: (c,s) rational points
def share0(vy,vn): # energy of the common motion: (3a+b)^2/4 per component
    return sum((3*a+b)**2 for a,b in zip(vy,vn))/4/sum(3*a*a+b*b for a,b in zip(vy,vn))
ok=True
for c,s in ((F(1),F(0)),(F(0),F(1)),(F(-1),F(0)),(F(3,5),F(4,5)),(F(-5,13),F(12,13))):
    p=share0((F(1),F(0)),(c,s)); ok&=(p==F(5,8)+F(3,8)*c); print(f"  cos phi={c}: p={p}")
print("  equals 5/8+3/8 cos phi:",ok)
p=sum(share0((F(1),F(0)),(c,F(0))) for c in (1,-1))/2
print("  device copied, copier's partner kicks the stored sign at random: p=",p)
for w in (F(3,4),F(1,2)): print(f"  copier kicks with chance {1-w}: p=",w*share0((F(1),F(0)),(F(1),F(0)))+(1-w)*share0((F(1),F(0)),(F(-1),F(0))),"= 5/8+3/8 v, v=",2*w-1)
print("4 UNCOPIED TEST")
def sh(t,a,b): # share yes along t of velocities a,b (masses 3,1)
    e=3*a*a+b*b
    return {60:3*a*a/e,0:(3*a+b)**2/4/e,120:(3*a-b)**2/4/e}[t]
# ball world: way settled by a throw with the energy shares, old motion stored in the device, device hands the store to the next body
EZ={0:F(0),120:F(0)};EH={0:F(0),120:F(0)}
for way,ch,vel in ((1,F(3,4),(F(1),F(0))),(-1,F(1,4),(F(0),F(1)))):
    for t in (0,120):
        x=2*sh(t,*vel)-1; EZ[t]+=ch*x*way
        h=2*sh(0,F(1),F(1))-1      # fresh body takes the stored motion (1,1)
        EH[t]+=ch*x*h
print("  ball world:",EZ[0],EZ[120],EH[0],EH[120]," S=",EZ[0]+EZ[120]+EH[0]-EH[120])
# ways of the couple (and of a fresh body): amounts on (body, pointer, fresh), weights 3,1 | 1,1 | 3,1
W={'y':3,'n':1}
def prep():
    st={(a,0,f):F(1) for a in 'yn' for f in 'yn'}            # both bodies yes along 0
    return {(a,z^(a=='n'),f):x for (a,z,f),x in st.items()}  # contact rearranges ways
def wt(st): return sum(W[a]*W[f]*x*x for (a,z,f),x in st.items())
def proj(st,pos,t,yes): # amounts kept at the exit 'yes'/'no' along t for body at key position pos
    sg=1 if t==0 else -1; out={}
    for k,x in st.items():
        o=list(k); o[pos]='n' if k[pos]=='y' else 'y'; y=st.get(tuple(o),F(0))
        a,b=(x,y) if k[pos]=='y' else (y,x)
        c=(3*a+sg*b)/4; A,B=c,sg*c
        v=(A if k[pos]=='y' else B); out[k]=v if yes else x-v
    return out
def full(st): return {(a,z,f):st.get((a,z,f),F(0)) for a in 'yn' for z in (0,1) for f in 'yn'}
def U(mark):
    """mark v: a further ball copies the pointer with chance 1-v (then ways up and down don't add)"""
    r={}
    st=full(prep()); n=wt(st)
    parts=[(mark,[st]),(1-mark,[{k:(x if k[1]==z else F(0)) for k,x in st.items()} for z in (0,1)])]
    for t in (0,120):
        ez=eh=F(0)
        for c,l in parts:
            for s0 in l:
                for ya in (1,-1):
                    s1=proj(s0,0,t,ya==1)
                    ez+=c*ya*sum((1 if k[1]==0 else -1)*W[k[0]]*W[k[2]]*x*x for k,x in s1.items())/n
                    s2={(a,z^(f=='n'),f):x for (a,z,f),x in s1.items()}
                    for yf in (1,-1): eh+=c*ya*yf*wt(proj(s2,2,0,yf==1))/n
        r[t]=(ez,eh)
    return r,r[0][0]+r[120][0]+r[0][1]-r[120][1]
for v in (F(1),F(8,9),F(1,2),F(0)):
    r,S=U(v); print("  joint ways, coherence",v,":",[str(x) for x in (r[0][0],r[120][0],r[0][1],r[120][1])]," S=",S,S==1+9*v/8)
print("5 PORTS: count function n^2+mn, allowed with every way open, shut or reversed")
from itertools import product
bad=lambda a:a[1]**2+a[0]*a[1]
# a port: (amount, level k); count 2^-k f(amount)
x,y=(1,0),(0,1); lev=0
ports=[x,y,(0,0),(0,0)]
def both(p,q): return (p[0]+q[0],p[1]+q[1]),(p[0]-q[0],p[1]-q[1])
a,b=both(ports[0],ports[2]); c,d=both(ports[1],ports[3])   # split each way: two halves, level 1
print("  after splitting: x,x,y,y level 1, counts",[F(bad(t),2) for t in (a,b,c,d)])
p,q=both(c,a); r1,r2=both(b,(0,0)); s1,s2=both(d,(0,0))    # level 2
print("  after y meets x: counts",[F(bad(t),4) for t in (p,q,r1,r2,s1,s2)])
g,h=both(q,r1); rest=[both(t,(0,0)) for t in (p,r2,s1,s2)]
cs=[F(bad(t),8) for t in (g,h)]+[F(bad(t),8) for l in rest for t in l]
print("  y-x meets x: counts",[str(t) for t in cs]," sum",sum(cs)," (all runs counted, one port negative)")
print("6 PHASES: same one-stage chances, different two-stage chances (4 ways, all 1/4)")
import cmath
V0=[1,1,1,1];V1=[1,1j,1j,1]
Hh=[[(-1)**(((i&1)&(j&1))^((i>>1)&(j>>1))) for j in range(4)] for i in range(4)]
for name,V in (("phases 1,1,1,1",V0),("phases 1,i,i,1",V1)):
    out=[abs(sum(Hh[i][j]*V[j] for j in range(4)))**2/16 for i in range(4)]; print("  ",name,"->",out)
