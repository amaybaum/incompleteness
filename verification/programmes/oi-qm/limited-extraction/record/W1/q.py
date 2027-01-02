import itertools,random,sys
# positions as tuples of dim D ; types list of offsets
class Q:
    def __init__(s,x,p,types,w,H=None,bonds=(),form=True,ctl=None):
        s.x=[tuple(v) for v in x]; s.y=[tuple(a+b for a,b in zip(v,q)) for v,q in zip(x,p)]
        s.ty=types; s.w=w; s.H=list(H or [0]*len(x)); s.b=set(bonds); s.form=form; s.ctl=ctl; s.log=[]
    def e(s,X,i,j,t): a=s.ty[t]; return tuple(X[j][k]-X[i][k]-a[k] for k in range(len(a)))
    def T(s):
        w=s.w;n=len(s.x);c=[];cnt=[0]*n
        for i in range(n):
            for j in range(n):
                if i==j: continue
                for t in range(len(s.ty)):
                    e=s.e(s.x,i,j,t);f=s.e(s.y,i,j,t)
                    if (max(map(abs,e))<=w)!=(max(map(abs,f))<=w):
                        c.append((i,j,t,sum(a*b for a,b in zip(e,f))-w*w)); cnt[i]+=1;cnt[j]+=1
        deg=[0]*n
        for i,j,t in s.b: deg[i]+=1;deg[j]+=1
        ch=0
        for i,j,t,V in c:
            if s.ctl!='conflict' and (cnt[i]>1 or cnt[j]>1): continue
            k=(i,j,t)
            if k in s.b:
                if s.H[i]+V>=0:
                    s.b.discard(k);ch+=1
                    if s.ctl!='heat': s.H[i]+=V
            elif s.form and (deg[i]<2 and deg[j]<2 or s.ctl=='deg') and s.H[i]-V>=0:
                s.b.add(k);ch+=1
                if s.ctl!='heat': s.H[i]-=V
        return ch
    def kick(s,X):
        n=len(X);F=[[0]*len(X[0]) for _ in range(n)]
        for i,j,t in s.b:
            e=s.e(X,i,j,t)
            for k in range(len(e)): F[i][k]+=e[k];F[j][k]-=e[k]
        return F
    def M(s):
        F=s.kick(s.y); z=[tuple(2*b-a+f for a,b,f in zip(u,v,g)) for u,v,g in zip(s.x,s.y,F)]
        s.x,s.y=s.y,z
    def Mi(s):
        F=s.kick(s.x); z=[tuple(2*b-a+f for a,b,f in zip(u,v,g)) for u,v,g in zip(s.y,s.x,F)]
        s.y,s.x=s.x,z
    def step(s): c=s.T(); s.M(); return c
    def back(s): s.Mi(); s.T()
    def E2(s):
        E=sum(s.H)+sum((b-a)**2 for u,v in zip(s.x,s.y) for a,b in zip(u,v))
        for i,j,t in s.b: E+=sum(a*b for a,b in zip(s.e(s.x,i,j,t),s.e(s.y,i,j,t)))-s.w**2
        return E
    def P(s): return tuple(sum(v[k]-u[k] for u,v in zip(s.x,s.y)) for k in range(len(s.x[0])))
    def st(s): return (tuple(s.x),tuple(s.y),tuple(s.H),frozenset(s.b))
    def comps(s):
        n=len(s.x);r=list(range(n))
        def f(a):
            while r[a]!=a:a=r[a]
            return a
        for i,j,t in s.b:r[f(i)]=f(j)
        d={}
        for i in range(n):d.setdefault(f(i),[]).append(i)
        return sorted(d.values())
def path(n,a,x0=0): return [(x0+a*i,) for i in range(n)],{(i,i+1,0) for i in range(n-1)}
