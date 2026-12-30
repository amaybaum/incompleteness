# one column, side counts k(z,t) in 0..4 free (period 4), side cells never changed (relaxation): contents A,B differ only in 0<=z<h, both return after 4
# every flip of every cell in U (cells differing at some tick) at every tick [strong] / when it differs [weak] leaves: no change for -r<=z<h+r at ticks K-1,K
import sys,time;sys.path.insert(0,'py')
from pysat.solvers import Cadical153
h,K,r=map(int,sys.argv[1:4]);mode=sys.argv[4];ks=[int(c) for c in sys.argv[5]] if len(sys.argv)>5 else [0,1,2,3,4]
F=(0,0,1,1,1,0,0);n=0;cl=[]
def nv():
    global n;n+=1;return n
kv={};sA={}
def kk(z,t):
    t%=4
    if (z,t) not in kv:
        o=[nv() for _ in range(5)];kv[z,t]=o;cl.append([o[k] for k in ks])
        for i in range(5):
            for j in range(i): cl.append([-o[i],-o[j]])
    return kv[z,t]
def xor(a,b):
    z=nv();cl.extend([[-z,a,b],[-z,-a,-b],[z,-a,b],[z,a,-b]]);return z
def Fz(k,a,b):
    f=nv()
    for i in range(5):
        for x in (0,1):
            for y in (0,1): cl.append([-k[i],-a if x else a,-b if y else b,f if F[i+x+y] else -f])
    return f
# value written at tick t (z+t even), t mod 4
W=h+K+2
rng=range(-W,h+W+1)
A={(z,t):nv() for z in rng for t in range(4) if (z+t)%2==0}
def a(z,t): return A[z,t%4]
def eq(x,y): cl.extend([[-x,y],[x,-y]])
B=dict(A)
for z in range(h):
    for t in range(4):
        if (z+t)%2==0: B[z,t]=nv()
def b(z,t): return B[z,t%4]
for z in rng[1:-1]:
    for t in range(4):
        if (z+t)%2: # updated from tick t to t+1
            eq(a(z,t+1),xor(a(z,t-1),Fz(kk(z,t),a(z-1,t),a(z+1,t))))
            if -1<=z<=h: eq(b(z,t+1),xor(b(z,t-1),Fz(kk(z,t),b(z-1,t),b(z+1,t))))
tw=sys.argv[8] if len(sys.argv)>8 else ''
if tw:
    sg=-1 if 'C' in tw else 1
    def im(z,t): return (h-1-z if 'R' in tw else z, (t+2)%4 if 't' in tw else t)
    for (z,t),x in B.items():
        i=im(z,t)
        if i in A: eq(x,sg*A[i])
    for (z,t),o in list(kv.items()):
        i=im(z,t)
        if i in kv:
            for j in range(5): eq(o[j],kv[i][4-j if sg<0 else j])
D={p:xor(A[p],B[p]) for p in A if 0<=p[0]<h}
if h>0: cl.append(list(D.values()))
U={z:nv() for z in range(h)}
for (z,t),d in D.items(): cl.append([-d,U[z]])
sel=sys.argv[6] if len(sys.argv)>6 else 'AB'; qs=[int(x)%h for x in sys.argv[7].split(',')] if len(sys.argv)>7 else range(h)
for s in [x for x,y in ((a,'A'),(b,'B')) if y in sel]:
    for q in qs:
        for tf in range(4):
            if (q+tf)%2: continue
            g=U[q] if mode=='strong' else D[q,tf]
            T=nv();cl.append([T]);d={(q,tf):T};lo=hi=q
            def dd(z,t): return d.get((z,t))
            for u in range(K):
                t=tf+u
                for z in range(q-u-1,q+u+2):
                    if (z+t)%2==0: continue
                    xs=[]
                    for y in (z-1,z+1): v=dd(y,t);xs.append(s(y,t) if v is None else xor(s(y,t),v))
                    w=xor(s(z,t+1),s(z,t-1));c=xor(Fz(kk(z,t),*xs),w);o=dd(z,t-1)
                    d[z,t+1]=c if o is None else xor(c,o)
            for (z,t),v in d.items():
                if t>=tf+K-1 and -r<=z<h+r: cl.append([-g,-v])
if h>0: cl.append([D[z,t] for (z,t) in D if z==h-1])
t0=time.time()
with Cadical153(bootstrap_with=cl) as so:
    R=so.solve();print('h',h,'K',K,'r',r,mode,sys.argv[5:],'SAT' if R else 'UNSAT',len(cl),round(time.time()-t0,1),flush=True)
    if R:
        m=set(x for x in so.get_model() if x>0)
        for t in range(4):
            print(' t',t,'k ',''.join(str([o in m for o in kv[z,t]].index(True)) if (z+t)%2 else '.' for z in range(-6,h+6)))
            print('    A ',''.join(str(int(A[z,t] in m)) if (z+t)%2==0 else '.' for z in range(-6,h+6)))
            print('    B ',''.join(str(int(B[z,t] in m)) if (z+t)%2==0 else '.' for z in range(-6,h+6)))
