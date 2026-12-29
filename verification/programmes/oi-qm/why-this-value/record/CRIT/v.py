import random, itertools as I
from fractions import Fraction as F
random.seed(5)
# cells: 0=A half 1=A rec 2=B half 3=B rec ; f dict over 4-bit tuples, ints; norm by common factor
Z=list(I.product((0,1),repeat=4)); 
def nrm(f):
    from math import gcd
    g=0
    for v in f.values(): g=gcd(g,abs(v))
    return {z:v//g for z,v in f.items()}
def turn(f,c): 
    h={}
    for z in Z:
        z0=z[:c]+(0,)+z[c+1:]; z1=z[:c]+(1,)+z[c+1:]
        h[z]=f[z0]+(f[z1] if z[c]==0 else -f[z1])
    return nrm(h)
def pr(z,s,r): z=list(z); z[r]^=z[s]; return tuple(z)
def pair(f,s,r): return {pr(z,s,r):v for z,v in f.items()}
M=29*2**4
def cnt(f):
    n=sum(v*v for v in f.values()); o={}
    for z in Z:
        q=F(M*f[z]**2,n); assert q.denominator==1,(q,); o[z]=int(q)
    return o
def step(f,states,op):
    if op[0]=='P': g=pair(f,*op[1:]); return g,[(pr(z,*op[1:]),i) for z,i in states]
    c=op[1]; g=turn(f,c); a=cnt(f); b=cnt(g); out=[]
    for z,i in states:
        z0=z[:c]+(0,)+z[c+1:]; z1=z[:c]+(1,)+z[c+1:]
        pos=i+(a[z0] if z[c] else 0)
        out.append((z0,pos) if pos<b[z0] else (z1,pos-b[z0]))
    return g,out
f0={z:0 for z in Z}
for (a,b),v in {(0,0):5,(0,1):2,(1,0):2,(1,1):-5}.items(): f0[(a,0,b,0)]=v
c0=cnt(f0); S0=[(z,i) for z in Z for i in range(c0[z])]
A=[('T',0),('T',1),('P',0,1),('P',1,0)]; B=[('T',2),('T',3),('P',2,3),('P',3,2)]
bij=und=far=sig=0; n=0
def dist(st): 
    d={}
    for z,i in st: d[z[2:]]=d.get(z[2:],0)+1
    return d
for _ in range(60):
    w=[random.choice(A if random.random()<.5 else B) for _ in range(20)]
    f,st=f0,S0; g,sb=f0,S0
    for op in w:
        f,s2=step(f,st,op); n+=1
        bij+= len(set(s2))!=M or {z:sum(1 for s in s2 if s[0]==z) for z in Z}!=cnt(f)
        e=2 if op in A else 0
        far+= any(x[0][e:e+2]!=y[0][e:e+2] for x,y in zip(st,s2)); st=s2
        if op in B: g,sb=step(g,sb,op)
        sig+= dist(st)!=dist(sb)
    for op in reversed(w): f,st=step(f,st,op)
    und+= st!=S0
print("V1 contacts",n,"not one-to-one",bij,"not undone",und,"far cell changed",far,"signals",sig)
# S from lots
def E(a,b):
    f,st=f0,S0
    for op in [('T',0)]*a+[('P',0,1)]+[('T',2)]*b+[('P',2,3)]: f,st=step(f,st,op)
    return F(sum(1-2*(z[1]^z[3]) for z,i in st),M)
print("S",E(0,0)+E(0,1)+E(1,0)-E(1,1))
# control: silent copy of A half x (outside table), then turn twice etc: B? A remembers x, turns; and wrong sign
def sil(a):
    f,st=f0,S0
    if a: f,st=step(f,st,('T',0))
    mem=[z[2] for z,i in st]        # B's silent note of x
    f,st=step(f,st,('T',2)); d={}
    for m,(z,i) in zip(mem,st): d[m,z[2]]=d.get((m,z[2]),0)+1
    return d
d0,d1=sil(0),sil(1); print("control silent copy, signal",sum(abs(F(d0.get(k,0)-d1.get(k,0),M)) for k in set(d0)|set(d1))/2)
# V2
v=[F(0)]*8; v[0]=F(1); sq=0; out=[]
def H(v,c): return [ (v[z&~(1<<c)]+(v[z|(1<<c)] if not z>>c&1 else -v[z|(1<<c)])) for z in range(8)]
for t in range(1,13):
    for c in(0,1,2): v=H(v,c); sq+=1
    v=[v[z^4] if z&3==3 else v[z] for z in range(8)]
    out.append(F(sum(v[z]**2 for z in range(8) if z&1),2**sq).denominator)
print("V2 denominators",out)
# V3
bad=badsig=0
for _ in range(2000):
    r=lambda:F(random.randrange(-9,10),9)
    t1=[[r(),r()],[r(),r()]]; t2=[[r(),r()],[r(),r()]]
    Q={0:((0,0),(1,1)),1:((0,1),(1,0))}
    yA=[r(),r()];yB=[r(),r()];e=[[r(),r()],[r(),r()]]; odd={}
    tab=[(0,0,(-1,-1),(1,1)),(1,0,(1,1),(-1,1)),(0,1,(1,-1),(-1,-1)),(1,1,(1,-1),(1,-1))]
    for ctl in(0,1):
        tot=F(0)
        for i,j,s,t in tab:
            od=[r() for _ in range(8)]
            for sg in(1,-1):
                a=[sg*x for x in s]; b=[sg*x for x in t]
                c=1+a[0]*a[1]*(yA[i]+(ctl*j)*F(1,3))+b[0]*b[1]*yB[j]+a[0]*a[1]*b[0]*b[1]*e[i][j]
                for k in(0,1):
                    for l in(0,1):
                        q=Q[i][k];u=Q[j][l]; c+=a[k]*b[l]*t1[q[0]][u[0]]*t2[q[1]][u[1]]
                c+=sum(x*y for x,y in zip(od,[a[0],a[1],b[0],b[1],a[0]*b[0]*b[1],a[1]*b[0]*b[1],a[0]*a[1]*b[0],a[0]*a[1]*b[1]]))
                tot+=c/16
        S=lambda t:t[0][0]+t[0][1]+t[1][0]-t[1][1]
        ok=8*tot==4+e[0][0]-e[0][1]-e[1][0]+e[1][1]-S(t1)*S(t2)
        if ctl: badsig+=not ok
        else: bad+=not ok
print("V3 failures",bad,"of 2000; with far-dependent parity",badsig)
