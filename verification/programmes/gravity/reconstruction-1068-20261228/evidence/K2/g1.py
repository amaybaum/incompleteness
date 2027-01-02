# D5 check. d=1. Builds, for given c, an explicit integer combination  sum k_i (delta_{F c_i} - delta_{c_i})
# equal, window pattern by window pattern (w=D+1 cells, every position), to the 4-point difference A(c)[p_n:a->a+1; y_m:v->v+1].
import random,sys,time
from collections import Counter
class Fail(Exception): pass
G=lambda s:(s+1)//3
def F(c,q):
    p,y=c;L=len(p);return (y,tuple((G(y[i-1]+y[(i+1)%L])-p[i])%q for i in range(L)))
def Fi(c,q):
    p,y=c;L=len(p);return (tuple((G(p[i-1]+p[(i+1)%L])-y[i])%q for i in range(L)),p)
def st(c,w,i,v):
    c=[list(c[0]),list(c[1])];c[w][i%len(c[0])]=v;return (tuple(c[0]),tuple(c[1]))
def four(c,n,a,a2,m,v,v2):
    f=lambda x,z:st(st(c,0,n,x),1,m,z)
    return [(1,f(a2,v2)),(-1,f(a,v2)),(-1,f(a2,v)),(1,f(a,v))]
def TR(c): return (c[1][::-1],c[0][::-1])
def yy(c,q,n,z0,z1,m,v):     # certificate for the 4-point difference [y_n: z0->z1 ; y_m: v->v+1], distance D (step 1)
    L=len(c[0]);out=[];sg=1 if z1>z0 else -1
    for Y in range(min(z0,z1),max(z0,z1)):
        b=[b for b in range(q-1) if (b+c[0][(n-1)%L])%3==1][0]
        u=Fi(st(st(st(c,1,n,Y),1,m,v),0,n+1,b),q);P=u[0][m%L]
        for x,y,k in((b,P,1),(b+1,P,-1),(b,(P-1)%q,-1),(b+1,(P-1)%q,1)): out.append((sg*k,st(st(u,1,n+1,x),0,m,y)))
    return out
def lemN(c,q,D,n,a,v,rng):   # certificate or None (left wraps) or Fail
    L=len(c[0]);j=(D-1)//2;m=n-D
    c=st(st(c,0,n,a),1,m,v);vals=list(range(q));rng.shuffle(vals)
    for z in vals:
        cur=c;w0,w1=v,v+1;tip=a;cert=[];ok=True
        if D%2==0:
            z0=c[1][n%L];cur=st(cur,1,n,z)
        for s in range(j+1):
            N=n+s;M=m+s
            sig=cur[1][(N-1)%L]
            if s==0 and D%2:
                if z>q-2 or (z+sig)%3!=1: ok=False;break
                b=z
            else:
                B=[b for b in range(q-1) if (b+sig)%3==1]; b=rng.choice(B)
            base=st(st(cur,0,N,tip+1),1,M,w0)
            for x,y,k in((b,w0,1),(b+1,w0,-1),(b,w1,-1),(b+1,w1,1)):
                cert.append((-k,st(st(base,1,N+1,x),1,M,y)))
            for k,x in four(st(cur,1,N+1,b),N,tip,tip+1,M,w0,w1): cert.append((-k,x))
            cur=st(st(cur,0,N,tip),1,N+1,b)
            nx=[F(st(cur,1,M,w),q)[1][(M+1)%L] for w in(w0,w1)]
            cur=F(st(cur,1,M,w0),q);tip=b;w0,w1=nx
            assert cur[0][(N+1)%L]==b
            if w0==w1:
                if D%2==0:
                    cert+=[(-k,x) for k,x in yy(st(c,0,n,a+1),q,n,z0,z,m,v)]+yy(c,q,n,z0,z,m,v)
                return cert
            if w1!=w0+1:
                if s<j: return None
                break
        # alive: next control value
    raise Fail
def omega(c,q,D,n,a):
    j=(D-1)//2;L=len(c[0]);X,Y=st(c,0,n,a),st(c,0,n,a+1)
    for r in range(1,j+1):
        X,Y=Fi(X,q),Fi(Y,q);e=Y[0][(n-r)%L]-X[0][(n-r)%L]
        if e==0: return 99
        if e!=1: return r
    return 99
def kill(c,q,D,n,a,v,rng,sab=False,dep=0):
    L=len(c[0]);m=n-D;c=st(st(c,0,n,a),1,m,v);om=omega(c,q,D,n,a)
    stat[(dep,om)]+=1
    if om==99:
        r=lemN(TR(c),q,D,L-1-m%L,v,a,rng) if True else None
        if r is None: raise Fail('Nprime wrap')
        return [(-k,Fi(TR(x),q)) for k,x in r]
    sig=c[1][(n-1)%L];b=rng.choice([b for b in range(q-1) if (b+sig)%3==1])
    base=st(c,0,n,a+1);cert=[]
    for x,y,k in((b,v,1),(b+1,v,-1),(b,v+1,-1),(b+1,v+1,1)):
        cert.append((-k,st(st(base,1,n+1,x),1,m,y)))
    c1=st(c,1,n+1,b);cert+=[(-k,x) for k,x in four(c1,n,a,a+1,m,v,v+1)];v0,v1=[F(st(c1,1,m,x),q)[1][(m+1)%L] for x in(v,v+1)];c1=F(c1,q)
    if v0==v1: return cert
    lo,hi=min(v0,v1),max(v0,v1);sg=1 if v1>v0 else -1
    if hi-lo>1: stat['leftwrap']+=1
    for u in ([lo] if sab else range(lo,hi)):
        cx=st(c1,1,m+1,u);o2=omega(cx,q,D,n+1,b)
        assert o2==99 or o2==om+1,(om,o2)     # the claim of section 4
        cert+=[(sg*k,x) for k,x in kill(cx,q,D,n+1,b,u,rng,sab,dep+1)]
    return cert
def residue(cert,target,q,w):
    C=Counter()
    def add(k,c):
        p,y=c;p=p+p;y=y+y
        for i in range(len(c[0])): C[(i,p[i:i+w],y[i:i+w])]+=k
    for k,x in cert: add(k,F(x,q));add(-k,x)
    for k,x in target: add(-k,x)
    return sum(1 for v in C.values() if v)
def go(q,D,T,sab=False,force=False,L=None,sec=6):
    global stat;stat=Counter();rng=random.Random(q*100+D);out=Counter();L=L or 2*D+5;t0=time.process_time();mx=0
    for _ in range(T):
        if time.process_time()-t0>sec: break
        c=tuple(tuple(rng.randrange(q) for _ in range(L)) for _ in(0,1));n=rng.randrange(L);a,v=rng.randrange(q-1),rng.randrange(q-1)
        if force:   # first backward map wraps: S=a+p[n-2]=1 mod 3 and value q-1 -> 0
            a=rng.choice([a for a in range(min(q-1,60)) if (a+c[0][(n-2)%L])%3==1]);c=st(c,1,n-1,(G(a+c[0][(n-2)%L])+1)%q)
        try:
            z=kill(c,q,D,n,a,v,rng,sab);mx=max(mx,len(z));out['ok' if residue(z,four(c,n,a,a+1,n-D,v,v+1),q,D+1)==0 else 'BAD']+=1
        except Fail: out['no route']+=1
    j=(D-1)//2
    print(f"q={q} D={D} w={D+1} L={L} bound={(j+1)*3**j+4 if j else 6}{' SABOTAGE' if sab else ''}: {dict(out)} longest={mx} firstwraps={dict(sorted(((k,v) for k,v in stat.items() if k!='leftwrap')))} leftwraps={stat['leftwrap']} {time.process_time()-t0:.1f}s",flush=True)
if __name__=='__main__':
    for x in eval(sys.argv[1]): go(**x)
