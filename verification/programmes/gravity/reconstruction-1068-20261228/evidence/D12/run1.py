from g import *
import random
w=build();print("start ok",check(w));R0,n=rim(w);t0=tr(R0);print("rim trace",t0,float(t0),"triangles used",n)
ang=lambda t,s=1:math.degrees(math.acos((float(t)-1)/2))
a,b=math.atan(1/7),math.atan(1/5);ch=math.cosh(math.atanh(8/17)+math.atanh(5/13));cs=math.cos(a)*math.cos(b)-ch*math.sin(a)*math.sin(b)
print("angle read",ang(t0),"formula",2*math.degrees(math.acos(cs)),"at rest",2*math.degrees(a+b),"trace formula",4*cs*cs-1)
w0=build(Q(0),Q(0));print("rest world angle",ang(tr(rim(w0)[0])))
V=['A','B','o','r0','b1','b2','ra','u1','u2'];nf=0;hist=[];log=[];relax(w,log);nf0=len(log);sp=True;random.seed(1)
for t in range(1,61):
    # commuting finite pushes: two random orders
    if t%6==0:
        c=[copy.deepcopy(w) for _ in range(2)];
        for z in c:
            o=V[:];random.shuffle(o)
            for v in o:
                f,p=axis(z,v) if v in z.sin else z.u[v];push(z,v,[Q(1,4)*q for q in p],f)
        assert c[0].F==c[1].F
    pre=len(log);tick(w,Q(1,4),V,log);hist.append(len(log)-pre)
    o,s=check(w);T,n=rim(w);assert o,t;assert tr(T)==t0;sp&=s
    if not s and sp is False:print("slice not spacelike at",t);break
    if t%10==0:print("tick",t,"flips",len(log),"trace same",tr(T)==t0,"digits",max(len(str(x)) for F in w.F.values() for e in F['E'] for x in e),"rim tri",n,"of 10; A-B edge^2",[float(dot(F['E'][i],F['E'][i])) for F in w.F.values() for i in range(3) if {F['v'][i],F['v'][(i+1)%3]}=={'A','B'}][:1])
print("spacelike always",sp,"flips",len(log)-nf0)
z=copy.deepcopy(w);f,p=axis(z,'A');print("C1 off-axis push accepted?",push(z,'A',[Q(1,4),Q(0),Q(0)],f),check(z)[0])
z=copy.deepcopy(w);f=min(z.F);i=[i for i in range(3) if z.F[f]['n'][i]][0];g_,j=z.F[f]['n'][i];M=mm(boost(Q(1,9)),z.F[f]['M'][i]);z.F[f]['M'][i]=M;z.F[g_]['M'][j]=inv(M);print("C2 wrong boost ok?",check(z)[0])
