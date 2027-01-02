from fractions import Fraction as Q
import math,copy
I3=[[Q(int(i==j)) for j in range(3)] for i in range(3)];eta=(1,1,-1)
mm=lambda A,B:[[sum(A[i][k]*B[k][j] for k in range(3)) for j in range(3)] for i in range(3)]
mv=lambda A,x:[sum(A[i][k]*x[k] for k in range(3)) for i in range(3)]
inv=lambda A:[[eta[i]*eta[j]*A[j][i] for j in range(3)] for i in range(3)]
dot=lambda x,y:x[0]*y[0]+x[1]*y[1]-x[2]*y[2]
add=lambda x,y,s=1:[a+s*b for a,b in zip(x,y)]
tr=lambda A:A[0][0]+A[1][1]+A[2][2]
def rot(t,sg):
    c=(1-t*t)/(1+t*t);s=sg*2*t/(1+t*t);return [[c,-s,Q(0)],[s,c,Q(0)],[Q(0),Q(0),Q(1)]]
def boost(s):
    c=(1+s*s)/(1-s*s);h=2*s/(1-s*s);return [[c,Q(0),h],[Q(0),Q(1),Q(0)],[h,Q(0),c]]
class W: pass
def build(s1=Q(1,4),s2=Q(-1,5)):
    w=W();t1,t2=Q(1,7),Q(1,5);w.sin={'A':2*t1/(1+t1*t1),'B':2*t2/(1+t2*t2)};w.c2={'A':t1,'B':t2}
    B1,B2=boost(s1),boost(s2);G1=mm(mm(B1,rot(t1,-1)),inv(B1));G2=mm(mm(B2,rot(t2,1)),inv(B2))
    xA=[Q(-3),Q(-1,2),Q(0)];xB=[Q(3),Q(1,2),Q(0)];P=lambda a,b:[Q(a),Q(b),Q(0)]
    r0=P(-14,-2);ra=P(14,-1);pos={'A':xA,'B':xB,'r0':r0,'b1':P(-7,-12),'b2':P(7,-12),'ra':ra,'ra2':add(xB,mv(G2,add(ra,xB,-1))),
     'u1':P(7,12),'u2':P(-7,12),'r02':add(xA,mv(G1,add(r0,xA,-1))),'o':P(0,5)}
    T=[('A','r0','b1'),('A','b1','b2'),('A','b2','B'),('B','b2','ra'),('B','ra2','u1'),('A','B','o'),('B','u1','o'),('o','u1','u2'),('A','o','u2'),('A','u2','r02')]
    ren={'ra2':'ra','r02':'r0'};side={};w.F={}
    for f,t in enumerate(T):
        w.F[f]=dict(v=[ren.get(a,a) for a in t],E=[add(pos[t[(i+1)%3]],pos[t[i]],-1) for i in range(3)],n=[None]*3,M=[None]*3)
        for i in range(3):side[(t[i],t[(i+1)%3])]=(f,i)
    def glue(a,b,M):
        (f,i),(g,j)=a,b;w.F[f]['n'][i]=(g,j);w.F[f]['M'][i]=M;w.F[g]['n'][j]=(f,i);w.F[g]['M'][j]=inv(M)
    for (a,b),s in side.items():
        if (b,a) in side: glue(s,side[(b,a)],I3)
    glue(side[('A','r0')],side[('r02','A')],G1);glue(side[('ra','B')],side[('B','ra2')],G2)
    w.u={}
    for f,F in w.F.items():
        for a in F['v']:
            if a not in('A','B') and a not in w.u:w.u[a]=(f,[Q(0),Q(0),Q(1)])
    return w
def star(w,v,f0=None):
    """faces round v (counter-clockwise), with map from start frame; closed? and full product"""
    if f0 is None:f0=min(f for f in w.F if v in w.F[f]['v'])
    out=[];f=f0;A=I3
    while True:
        F=w.F[f];i=F['v'].index(v);out.append((f,i,A));j=(i+2)%3  # side arriving at v: next face ccw
        if F['n'][j] is None:break
        A=mm(F['M'][j],A);f=F['n'][j][0]
        if f==f0:return out,True,A
    f=f0;A=I3
    while True:
        F=w.F[f];i=F['v'].index(v)
        if F['n'][i] is None:break
        A=mm(F['M'][i],A);f=F['n'][i][0];out.insert(0,(f,w.F[f]['v'].index(v),A))
    return out,False,None
def push(w,v,xi,f0):
    s,cl,H=star(w,v,f0);ok=(not cl) or mv(H,xi)==xi
    for f,i,A in s:
        F=w.F[f];x=mv(A,xi);F['E'][i]=add(F['E'][i],x,-1);F['E'][(i+2)%3]=add(F['E'][(i+2)%3],x)
    return ok
def axis(w,v):
    f0=min(f for f in w.F if v in w.F[f]['v']);_,cl,H=star(w,v,f0)
    a=[(H[2][1]+H[1][2])/2,(H[0][2]+H[2][0])/2,(H[1][0]-H[0][1])/2] # vector part
    # for H=B R B^-1 with angle th about unit p: antisym part of H*eta = sin(th)* eps p
    K=[[H[i][j]*eta[j] for j in range(3)] for i in range(3)];S=lambda i,j:(K[i][j]-K[j][i])/2
    a=[S(1,2),S(2,0),S(1,0)]
    for sg in((1,1,1),(-1,-1,1),(1,-1,1),(-1,1,1)):
        p=[sg[k]*a[k]/w.sin[v] for k in range(3)]
        if mv(H,p)==p:
            if p[2]<0:p=[-c for c in p]
            return f0,p
    raise SystemExit('axis')
def gram(a,b):return dot(a,a)*dot(b,b)-dot(a,b)**2
def flip(w,f,i):
    F=w.F[f];g,j=F['n'][i];G=w.F[g];M=G['M'][j] # g frame -> f frame
    a,b,c=F['v'][i],F['v'][(i+1)%3],F['v'][(i+2)%3];d=G['v'][(j+2)%3]
    bc,ca=F['E'][(i+1)%3],F['E'][(i+2)%3];ad=mv(M,G['E'][(j+1)%3]);db=mv(M,G['E'][(j+2)%3])
    dc=add(db,bc);old=[(f,(i+1)%3),(f,(i+2)%3),(g,(j+1)%3),(g,(j+2)%3)]
    ex=[(w.F[x]['n'][y],w.F[x]['M'][y]) for x,y in old]
    ex=[(n,m if x==f else (None if m is None else mm(m,inv(M)))) for (x,y),(n,m) in zip(old,ex)]
    ex=[(n,mm(M,m) if n and n[0]==g else m) for n,m in ex]   # neighbour side also re-framed
    neg=lambda x:[-q for q in x]
    mp={old[3]:(f,0),old[0]:(f,1),old[2]:(g,0),old[1]:(g,2)};ex=[(mp.get(n,n),m) for n,m in ex]
    nF=dict(v=[d,b,c],E=[db,bc,neg(dc)],n=[ex[3][0],ex[0][0],(g,1)],M=[ex[3][1],ex[0][1],I3])
    nG=dict(v=[a,d,c],E=[ad,dc,ca],n=[ex[2][0],(f,2),ex[1][0]],M=[ex[2][1],I3,ex[1][1]])
    mp={old[3]:(f,0),old[0]:(f,1),old[2]:(g,0),old[1]:(g,2)}
    w.F[f],w.F[g]=nF,nG
    for x in(f,g):
        for y in range(3):
            n=w.F[x]['n'][y]
            if n:w.F[n[0]]['n'][n[1]]=(x,y);w.F[n[0]]['M'][n[1]]=inv(w.F[x]['M'][y])
    for v,(h,u) in list(w.u.items()):
        if h in(f,g):
            u=mv(M,u) if h==g else u;w.u[v]=(f if v in nF['v'] else g,u)
def bad(w,f,i):
    F=w.F[f]
    if F['n'][i] is None:return False
    g,j=F['n'][i]
    if g==f:return False
    G=w.F[g];M=G['M'][j]
    if F['v'][(i+2)%3]==G['v'][(j+2)%3]:return False
    ca,cb=[-x for x in F['E'][(i+2)%3]],None;ca=F['E'][(i+2)%3];cb=[-x for x in F['E'][(i+1)%3]]
    da=[-x for x in G['E'][(j+1)%3]];db=G['E'][(j+2)%3]
    x,X,y,Y=dot(ca,cb),gram(ca,cb),dot(da,db),gram(da,db) # sign of x/sqrtX+y/sqrtY
    s=lambda z,Z:(1 if z>0 else -1)*z*z/Z
    if s(x,X)+s(y,Y)>=0:return False
    bc=F['E'][(i+1)%3];ad=mv(M,G['E'][(j+1)%3]);dbf=mv(M,db);dc=add(dbf,bc)
    return dot(dc,dc)>0 and gram(dbf,bc)>0 and gram(ad,dc)>0
def relax(w,log):
    n=0
    while n<50:
        for f in sorted(w.F):
            for i in range(3):
                if bad(w,f,i):flip(w,f,i);log.append((f,i));n+=1;break
            else:continue
            break
        else:return n
    return n
def check(w):
    ok=True;sp=True
    for f,F in w.F.items():
        ok&=add(add(F['E'][0],F['E'][1]),F['E'][2])==[0,0,0];sp&=gram(F['E'][0],F['E'][1])>0 and all(dot(e,e)>0 for e in F['E'])
        for i in range(3):
            if F['n'][i]:
                g,j=F['n'][i];ok&=mv(F['M'][i],F['E'][i])==[-x for x in w.F[g]['E'][j]]
    for v in('A','B','o'):
        _,cl,H=star(w,v);t=w.c2.get(v);ok&=cl and (H==I3 if t is None else tr(H)==1+2*(1-t*t)/(1+t*t))
    return ok,sp
def rim(w):
    """product of M round the rim, using only triangles that touch the rim"""
    e=[(f,i) for f in w.F for i in range(3) if w.F[f]['n'][i] is None];f0,i0=min(e);f,i=f0,i0;A=I3;used=set()
    while True:
        used.add(f);v=w.F[f]['v'][(i+1)%3];i=(i+1)%3
        while w.F[f]['n'][i] is not None:
            M=w.F[f]['M'][i];g,j=w.F[f]['n'][i];A=mm(M,A);f=g;used.add(f);i=(j+1)%3
        if (f,i)==(f0,i0):return A,len(used)
def tick(w,tau,order,log):
    for v in order:
        if v in w.sin:f,p=axis(w,v);assert dot(p,p)==-1;assert push(w,v,[tau*c for c in p],f)
        else:f,u=w.u[v];assert push(w,v,[tau*c for c in u],f)
    return relax(w,log)
