import numpy as np, math
L=32;d=3;kap=1.0;A=1.0
nb=lambda f:sum(np.roll(f,s,a) for a in range(3) for s in(1,-1))
P=lambda f:.5*f+nb(f)/12
lo,hi=11,21   # cube side 10
def J(f):
    I=np.zeros((L,)*3,bool);I[lo:hi,lo:hi,lo:hi]=1
    return sum(((f-np.roll(f,s,a))[I&~np.roll(I,s,a)]).sum() for a in range(3) for s in(1,-1))/12
e=np.zeros((L,)*3);e[14,15,16]=6;e[17,17,14]=3;e[2,2,2]=5;e[27,20,9]=4
EB=e[lo:hi,lo:hi,lo:hi].sum();V=(hi-lo)**3;eb=e.mean()
read=lambda f:J(f)/kap+eb*V
T=[1,10,50,200,500,1000,1500]
print("E_B",EB)
worst={}
for seed in range(5):
    r=np.random.default_rng(seed);f=r.uniform(-A,A,e.shape);g=f.copy();u=f.copy();up=r.uniform(-A,A,e.shape);pe=e.copy();out=[]
    for t in range(1,1501):
        f=P(f)+kap*e;g=.95*P(g)+kap*e;u,up=2*P(u)-up+kap*e,u
        pe=P(pe)
        if t in T:
            # f = phi_t ; f_{t+1}-f_t = P^t(phi_1-phi_0)
            err=read(f)-EB; bound=V*(A*math.sqrt(2/(math.pi*t))/kap+abs(pe-eb).max())
            out.append((t,round(err,4),round(bound,2),round(read(u)-EB,2),round(read(g)-EB,2)));assert abs(err)<=bound
    print(seed,out)
def resp(s):
    r=np.random.default_rng(7);f=r.uniform(-A,A,e.shape);b=[[12,16,16,6],[20,16,16,3]];log=[]
    def fld():
        m=np.zeros(e.shape)
        for x in b:m[tuple(x[:3])]+=x[3]
        return m
    m=fld()
    for t in range(1,2701):
        f=P(f)+kap*m
        if t>1500 and t%60==0:
            a=(t//60)%3
            for x in b:
                p=x[:3];q=x[:3];p[a]=(p[a]+1)%L;q[a]=(q[a]-1)%L;D=s*(f[tuple(p)]-f[tuple(q)])
                if abs(D)>1e-9:x[a]=(x[a]+(1 if D>0 else -1))%L
            m=fld()
            if b[0][:3]==b[1][:3]:log.append(("met",t));break
        if t%300==0:log.append((t,[abs((b[0][i]-b[1][i]+16)%32-16) for i in range(3)]))
    EBm=m[lo:hi,lo:hi,lo:hi].sum();print("s",s,b,log,"E_B",EBm,"read",round(J(f)/kap+m.mean()*V,3))
for s in(1,-1):resp(s)
