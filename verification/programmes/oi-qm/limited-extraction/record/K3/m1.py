# M1's rule from REPORT section 2, own code
from collections import defaultdict
R=[(5,0),(0,5)]
sg=lambda x:(x>0)-(x<0)
class W:
    def __init__(s,parts,bonds):
        s.z=[list(p[0]) for p in parts];s.y=[[p[0][0]-p[1][0],p[0][1]-p[1][1]] for p in parts];n=len(parts)
        s.h=[0]*n;s.f=[-1]*n;s.b=[-1]*n;s.t=[None]*n
        for i,j,t in bonds: s.f[i]=j;s.b[j]=i;s.t[i]=t
    def st(s,q,i): j=s.f[i];a=R[s.t[i]];return [q[j][d]-q[i][d]-a[d] for d in(0,1)]
    def F(s,skip=-1):
        F=[[0,0] for _ in s.z]
        for i,j in enumerate(s.f):
            if j>=0 and i!=skip:
                x=s.st(s.z,i)
                for d in(0,1): F[i][d]+=x[d];F[j][d]-=x[d]
        return F
    def w(s,i): return [s.z[i][d]-s.y[i][d] for d in(0,1)]
    def E4(s):
        e=2*sum(x*x for i in range(len(s.z)) for x in s.w(i))+sum(s.h)
        for i,j in enumerate(s.f):
            if j>=0: u,v=s.st(s.z,i),s.st(s.y,i);e+=2*(u[0]*v[0]+u[1]*v[1])-9
        return e
    def step(s):
        m=defaultdict(list);ev=0
        for i,q in enumerate(s.z): m[tuple(q)].append(i)
        F=s.F()
        for q in m.values():
            if len(q)==2 and s.f[q[0]]!=q[1] and s.f[q[1]]!=q[0]:
                i,j=q
                for d in(0,1):
                    Q=2*(s.w(i)[d]-s.w(j)[d])+F[i][d]-F[j][d]
                    if Q%2==0: s.y[i][d]+=Q//2;s.y[j][d]-=Q//2
        n=len(s.z);cl=[]
        for i in range(n):
            for j in range(n):
                if i==j or len(m[tuple(s.z[i])])>1 or len(m[tuple(s.z[j])])>1: continue
                D=[s.z[j][d]-s.z[i][d] for d in(0,1)]
                for t in(0,1):
                    x=[D[d]-R[t][d] for d in(0,1)]
                    if x==[0,0] or max(map(abs,x))>12 or x[t]<0: continue
                    if (s.z[i][0]-D[0],s.z[i][1]-D[1]) in m or (s.z[j][0]+D[0],s.z[j][1]+D[1]) in m: continue
                    cl.append((t,x[0],x[1],i,j))
        for t,a,b,i,j in sorted(cl):
            x=(a,b);closed=s.f[i]==j and s.t[i]==t
            if not closed and (s.f[i]>=0 or s.b[j]>=0): continue
            if s.f[j]==i: continue
            c=t if x[t]>=abs(x[1-t]) else 1-t;g=sg(x[c]);F=s.F(i if closed else -1)
            wi,wj=s.w(i),s.w(j);Q=2*(wi[c]-wj[c])+F[i][c]-F[j][c]
            def U(dy): # 2 s.s'-9 with y_i lowered by dy.. relative to present y
                p=[s.y[j][d]-s.y[i][d]-R[t][d] for d in(0,1)];p[c]+=dy;return 2*(x[0]*p[0]+x[1]*p[1])-9
            def plain(closed,Q,dy,h):
                if g*Q>=0: return None
                u=U(dy)
                if u<0: return None
                return h+u if closed else (h-u if h-u>=0 else None)
            r=plain(closed,Q,0,s.h[i])
            if r is not None: s.h[i]=r;ev+=1;s.tog(i,j,t,closed);continue
            if closed: # to open: Q+4g, y_i -= g, y_j += g
                Wd=U(0)-2*g*Q-4;Q2=Q+4*g;h2=s.h[i]+Wd
                if g*Q2<0 and Wd>=0 and plain(False,Q2,2*g,h2) is None:
                    # Q=2(wi-wj): raising Q by 4g needs w_i up by g => y_i down by g
                    s.y[i][c]-=g;s.y[j][c]+=g;s.h[i]=h2;ev+=1;s.tog(i,j,t,True)
            else:
                Qc=Q-4*g;Wd=U(-2*g)-2*g*Qc-4;h2=s.h[i]-Wd
                if g*Q<0 and Wd>=0 and h2>=0 and plain(True,Qc,-2*g,h2) is None:
                    s.y[i][c]+=g;s.y[j][c]-=g;s.h[i]=h2;ev+=1;s.tog(i,j,t,False)
        F=s.F()
        for i in range(n):
            z=s.z[i];s.z[i]=[2*z[d]-s.y[i][d]+F[i][d] for d in(0,1)];s.y[i]=z
        return ev
    def tog(s,i,j,t,closed):
        if closed: s.f[i]=s.b[j]=-1;s.t[i]=None
        else: s.f[i]=j;s.b[j]=i;s.t[i]=t
O=(0,0)
def A(event,drop=(),T=130):
    p=[((0,0),O),((5,0),O)]+[((6+5*k,20),O) for k in range(5)]+[((66,81),(-1,-1)),((1,-10),(0,1))]
    p+=[(q,O) for q in[(6,0),(6,1),(26,21),(25,20)] if q not in drop]
    if event: p.append(((-4,0),(1,0)))
    s=W(p,[(0,1,0)]+[(k,k+1,0) for k in range(2,6)]);e=s.E4();ev=0;bad=0
    for _ in range(T): ev+=s.step();bad+=s.E4()!=e
    return s.z[:7],s.w(0),ev,bad
if __name__=="__main__":
    for e in(1,0): r=A(e);print("A event",e,"record",r[0][:2],"copy",r[0][2],r[0][6],"flips",r[2],"energy faults",r[3])
    r=A(1,[(6,0)]);print("CONTROL no catcher (6,0): record",r[0][:2],"copy",r[0][2])
    out=[]
    for cat in(1,0):
      for v in(1,2,3):
        for x in(-18,-36):
          p=[((0,0),O),((0,5),O),((42,0),O),((42,5),O),((x,0),(v,0))]
          if cat: p+=[((u,5+k),O) for u in(1,2,3) for k in(0,1)]+[((42+u,0),O) for u in(1,2,3)]
          for u,t in((1,20),(2,11),(3,8)): p.append(((u,-t),(0,1)))
          s=W(p,[(0,1,1),(2,3,1)]);T=90;ev=sum(s.step() for _ in range(T))
          fz=[(tuple(s.z[i]),tuple(s.w(i))) for i in range(4,len(p))]
          free=((x+v*T,0),(v,0));late=((x+v*(T-2),0),(v,0));late4=((x+v*(T-4),0),(v,0))
          print("B2 cat",cat,"v",v,"x",x,"pair1",s.z[0],s.z[1],"w",s.w(0),"traveller: free",free in fz,"2 late",late in fz,"4 late",late4 in fz,"flips",ev)
    # repeated hits and break thresholds end hit
    for v in(1,2,3,4,5,6,12,13,20):
        s=W([((5*k,0),O) for k in range(4)]+[((-3*v,0),(v,0))],[(k,k+1,0) for k in range(3)]);print("end hit v",v,"open after 60:",3-sum((s.step(),0)[1] for _ in range(60))-sum(j>=0 for j in s.f),end="; ")
    print()
