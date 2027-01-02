# rule R from the text of M2/CROSS.md B, own code. particle: z,rho,lam (2-vectors), h, front f, back b (index or -1); av[i]= rest vector of bond i->f[i]
import itertools,random,sys
from collections import defaultdict
A=[(5,0),(0,5),(-5,0),(0,-5)]
class S:
    def __init__(s,z,c):
        n=len(z);s.c=c;s.z=[list(q) for q in z];s.r=[[0,0] for _ in z];s.l=[[0,0] for _ in z];s.h=[0]*n;s.f=[-1]*n;s.b=[-1]*n;s.a=[None]*n
    def key(s): return (tuple(map(tuple,s.z)),tuple(map(tuple,s.r)),tuple(map(tuple,s.l)),tuple(s.h),tuple(s.f),tuple(s.b),tuple(s.a))
    def copy(s):
        t=S(s.z,s.c);t.r=[q[:] for q in s.r];t.l=[q[:] for q in s.l];t.h=s.h[:];t.f=s.f[:];t.b=s.b[:];t.a=s.a[:];return t
    def E(s): return sum(x*x for q in s.r+s.l for x in q)+sum(s.h)-3*sum(j>=0 for j in s.f)
    def P(s): return tuple(sum(q[d] for q in s.r+s.l) for d in(0,1))
    def legal(s):
        for i,j in enumerate(s.f):
            if j>=0:
                for d in(0,1):
                    if s.z[j][d]-s.z[i][d]!=s.a[i][d]+s.l[i][d]-s.r[j][d]: return False
        return all(abs(x)<=s.c for q in s.r+s.l for x in q) and min(s.h)>=0
def sites(s):
    m=defaultdict(list)
    for i,q in enumerate(s.z): m[tuple(q)].append(i)
    return m
def slot(s,i,m,bad):
    if bad: return (i,i)
    if s.b[i]>=0: return (i,s.b[i])
    if s.f[i]>=0:
        j=s.f[i]; return (j,i) if len(m[tuple(s.z[j])])==1 else None
    return (i,i)
def contact(s,bad=False):
    m=sites(s);n=0
    for q in list(m.values()):
        if len(q)!=2: continue
        i,j=q
        if s.f[i]==j or s.f[j]==i: continue
        u=slot(s,i,m,bad);v=slot(s,j,m,bad)
        if u is None or v is None: continue
        for d in(0,1):
            D=(s.r[u[0]][d]+s.l[u[1]][d])-(s.r[v[0]][d]+s.l[v[1]][d])
            if D%2 or D==0: continue
            e=-D//2
            x=[s.r[u[0]][d]+e,s.l[u[1]][d]+e,s.r[v[0]][d]-e,s.l[v[1]][d]-e]
            if max(map(abs,x))>s.c: continue
            s.r[u[0]][d],s.l[u[1]][d],s.r[v[0]][d],s.l[v[1]][d]=x;n+=1
    return n
sg=lambda x:(x>0)-(x<0)
def bonds(s,back=False):
    m=sites(s);cl=defaultdict(list);n=len(s.z)
    al=[len(m[tuple(q)])==1 for q in s.z]
    for i in range(n):
        for j in range(n):
            if i==j or not(al[i] and al[j]): continue
            for k,a in enumerate(A):
                t=(s.z[j][0]-s.z[i][0]-a[0],s.z[j][1]-s.z[i][1]-a[1])
                if max(map(abs,t))>2*s.c: continue
                W=sum((x*x-x%2)//2 for x in t)-3
                if W>=0: cl[(k,t)].append((i,j,W))
    ch=0
    for (k,t) in sorted(cl,reverse=back):
        for i,j,W in cl[(k,t)]:
            if s.f[i]==j and s.a[i]==A[k]:
                for d in(0,1):
                    T=s.l[i][d]+s.r[j][d];e=sg(t[d]) if t[d]%2 else 0
                    s.l[i][d]=(T+e)//2;s.r[j][d]=(T-e)//2
                s.h[i]+=W;s.f[i]=s.b[j]=-1;s.a[i]=None;ch+=1
            elif s.f[i]<0 and s.b[j]<0 and s.h[i]>=W:
                new=[]
                for d in(0,1):
                    e=sg(t[d]) if t[d]%2 else 0
                    if s.l[i][d]-s.r[j][d]!=e: break
                    T=s.l[i][d]+s.r[j][d];x,y=(T+t[d])//2,(T-t[d])//2
                    if max(abs(x),abs(y))>s.c: break
                    new.append((x,y))
                else:
                    for d in(0,1): s.l[i][d],s.r[j][d]=new[d]
                    s.h[i]-=W;s.f[i]=j;s.b[j]=i;s.a[i]=A[k];ch+=1
    return ch
def move(s):
    n=len(s.z)
    for i in range(n):
        for d in(0,1): s.z[i][d]+=s.r[i][d]+s.l[i][d]
    r,l=s.r,s.l;s.r=[None]*n;s.l=[None]*n
    for i in range(n):
        if s.f[i]>=0: s.r[s.f[i]]=r[i]
        else: s.l[i]=r[i]
        if s.b[i]>=0: s.l[s.b[i]]=l[i]
        else: s.r[i]=l[i]
def unmove(s):
    n=len(s.z);r=[None]*n;l=[None]*n
    for i in range(n):
        r[i]=s.r[s.f[i]] if s.f[i]>=0 else s.l[i]
        l[i]=s.l[s.b[i]] if s.b[i]>=0 else s.r[i]
    s.r=[q[:] for q in r];s.l=[q[:] for q in l]
    for i in range(n):
        for d in(0,1): s.z[i][d]-=s.r[i][d]+s.l[i][d]
def step(s,bad=False): a=contact(s,bad);b=bonds(s);move(s);return a,b
def back(s): unmove(s);bonds(s,True);contact(s)
def link(s,i,j,a): s.f[i]=j;s.b[j]=i;s.a[i]=a
def randstate(n,c,line,rng):
    # random partition in chains/loops, random numbers, places from legality
    z=[None]*n;s=S([(0,0)]*n,c);g=lambda:[rng.randint(-c,c),0 if line else rng.randint(-c,c)]
    s.r=[g() for _ in z];s.l=[g() for _ in z];s.h=[rng.choice([0,0,1,2,5,9]) for _ in z]
    box=lambda:[rng.randint(-6,6),0 if line else rng.randint(-6,6)]
    AA=A[::2] if line else A
    for i in range(n):
        if i and rng.random()<.6:
            a=rng.choice(AA);link(s,i-1,i,a);s.z[i]=[s.z[i-1][d]+a[d]+s.l[i-1][d]-s.r[i][d] for d in(0,1)]
        else: s.z[i]=box()
    return s
if __name__=="__main__":
    rng=random.Random(5);nb=nc=0;bad=0;T=0
    for t in range(9000):
        n=rng.randint(2,7);s=randstate(n,rng.randint(1,4),t%3==0,rng);assert s.legal()
        k=s.key();e,p=s.E(),s.P();u=s.copy();a,b=step(u);nc+=a;nb+=b;T+=1
        if not u.legal() or u.E()!=e or u.P()!=p: bad+=1
        back(u);bad+=u.key()!=k
        u=s.copy();back(u);
        if not u.legal() or u.E()!=e: bad+=1
        step(u);bad+=u.key()!=k
    print("random states",T,"faults",bad,"contacts",nc,"bond changes",nb)
    bad=0
    for t in range(1500):
        s=randstate(6,3,True,rng);step(s,True);bad+=not s.legal()
    print("CONTROL contact ignoring slots: illegal after",bad,"of 1500")
    # all states, 2 on a line c=2
    im=set();N=0
    for d in range(-9,10):
      for q in itertools.product(range(-2,3),repeat=4):
        for bd in [None,(0,1,A[0]),(0,1,A[2]),(1,0,A[0]),(1,0,A[2]),"D1","D2"]:
          for h in itertools.product(range(0,3),range(0,2)):
            s=S([(0,0),(d,0)],2);s.r=[[q[0],0],[q[1],0]];s.l=[[q[2],0],[q[3],0]];s.h=list(h)
            if bd=="D1": link(s,0,1,A[0]);link(s,1,0,A[2])
            elif bd=="D2": link(s,0,1,A[2]);link(s,1,0,A[0])
            elif bd: link(s,*bd)
            if not s.legal(): continue
            N+=1;step(s);x=s.z[0][0];s.z=[[0,0],[s.z[1][0]-x,0]];im.add((x,)+s.key())
    print("2 on a line incl. double bonds: states",N,"images",len(im))
    # folded bodies
    def hit(chain,axes,v,site,off,side=0,loop=False,Tm=60):
        c=6;pos=[(0,0)]
        for a in axes: pos.append((pos[-1][0]+a[0],pos[-1][1]+a[1]))
        n=len(pos);z=pos+[None]
        u=[(1,0),(-1,0),(0,1),(0,-1)][side];tg=pos[site]
        z[n]=(tg[0]-u[0]*(v*4)-u[0]*off,tg[1]-u[1]*(v*4)-u[1]*off)
        s=S(z,c)
        for i,a in enumerate(axes): link(s,i,i+1,a)
        if loop: link(s,n-1,0,loop)
        s.r[n]=[u[0]*((v+1)//2),u[1]*((v+1)//2)];s.l[n]=[u[0]*(v//2),u[1]*(v//2)]
        assert s.legal();k0=[q[:] for q in s.z[:n]];br=0
        for _ in range(Tm): br+=step(s)[1]
        return s.z[:n]!=k0,br,s.E()
    x,X=A[0],A[2]
    for name,axes,loop in [("folded chain 0,5,0,5",[x,X,x],False),("folded loop of 4",[x,X,x],X),("unfolded chain of 4 (control)",[x,x,x],False),("folded 0,5,0",[x,X],False)]:
        for odd in(0,1):
            m=t=0
            for v in range(1+(odd==0),11,2):
                for site in range(len(axes)+1):
                    for off in range(v):
                        for sd in range(4):
                            t+=1;m+=hit(None,axes,v,site,off,sd,loop)[0]
            print(name,"odd" if odd else "even","speeds: moved in",m,"of",t)
    print("landing hits only, pair: breaks for even speeds 2..12:",[hit(None,[x],v,st,0,sd)[1] for v in range(2,13,2) for st in(0,1) for sd in range(4)].count(0),"of 48 without bond change")
