# tube.py w Lz H k [z] : inside a w x w tube (endless in z) of the column crystal: medium A (T=4, period Lz in z) and content B = A + finite difference
# within height H, difference at tick 0 >=1 cell; everything outside the tube is and stays the column crystal
import sys,itertools,time;sys.path.insert(0,'py');sys.path.insert(0,'SEC')
from pysat.solvers import Cadical153
from leave import N6
w,Lz,H=map(int,sys.argv[1:4]); C4=[(p,q) for p in itertools.combinations(range(6),2) for q in itertools.combinations([i for i in range(6) if i not in p],2)]
n=1;cl=[[1]]
def nv():
    global n;n+=1;return n
h=(0,0,1,1)
def perf(c,t): # value held at tick t (now or before)
    u=t if (sum(c)+t)%2==0 else t-1
    return 1 if (c[0]+c[1]+h[u%4])%2 else -1
tube=lambda c:0<=c[0]<w and 0<=c[1]<w
def Fz(xs):
    f=nv()
    for i in range(6):
        o=[xs[j] for j in range(6) if j!=i];cl.append([-f]+o);cl.append([-f]+[-x for x in o])
    for a,b in C4: cl.append([f,-xs[a[0]],-xs[a[1]],xs[b[0]],xs[b[1]]])
    return f
def xor(a,b):
    z=nv();cl.extend([[-z,a,b],[-z,-a,-b],[z,-a,b],[z,a,-b]]);return z
def run(s0,val,zs,look):
    s=dict(s0)
    for t in range(4):
        new=dict(s)
        g=lambda c:look(s,c,t)
        for x in range(-1,w+1):
            for y in range(-1,w+1):
                if (x in(-1,w)) and (y in(-1,w)): continue
                for z in zs:
                    c=(x,y,z)
                    if (x+y+z+t)%2==0: continue
                    f=Fz([g(tuple(c[i]+e[i] for i in range(3))) for e in N6])
                    if tube(c): new[c]=xor(s[c],f)
                    else: cl.append([f])   # column crystal flips every time
        s=new;val.append(dict(s))
    for c in s0: cl.extend([[-s0[c],s[c]],[s0[c],-s[c]]])
A0={(x,y,z):nv() for x in range(w) for y in range(w) for z in range(Lz)};Av=[dict(A0)]
run(A0,Av,range(Lz),lambda s,c,t:s[c[0],c[1],c[2]%Lz] if tube(c) else perf(c,t))
B0={(x,y,z):nv() for x in range(w) for y in range(w) for z in range(H)};Bv=[dict(B0)]
run(B0,Bv,range(-1,H+1),lambda s,c,t:(s[c] if 0<=c[2]<H else Av[t][c[0],c[1],c[2]%Lz]) if tube(c) else perf(c,t)) if 0 else None
def runB():
    s=dict(B0)
    for t in range(4):
        new=dict(s)
        def g(c): return (s[c] if 0<=c[2]<H else Av[t][c[0],c[1],c[2]%Lz]) if tube(c) else perf(c,t)
        for x in range(-1,w+1):
            for y in range(-1,w+1):
                if (x in(-1,w)) and (y in(-1,w)): continue
                for z in range(-1,H+1):
                    c=(x,y,z)
                    if (x+y+z+t)%2==0: continue
                    f=Fz([g(tuple(c[i]+e[i] for i in range(3))) for e in N6])
                    if not tube(c): cl.append([f]);continue
                    if 0<=z<H: new[c]=xor(s[c],f)
                    else: r=xor(Av[t][x,y,z%Lz],f);q=Av[t+1][x,y,z%Lz];cl.extend([[-r,q],[r,-q]])
        s=new;Bv.append(s)
    for c in B0: cl.extend([[-B0[c],s[c]],[B0[c],-s[c]]])
runB()
D=[xor(B0[c],A0[c[0],c[1],c[2]%Lz]) for c in B0];cl.append(D)
t0=time.time()
with Cadical153(bootstrap_with=cl) as so:
    r=so.solve();print('tube',w,'Lz',Lz,'H',H,'SAT' if r else 'UNSAT',len(cl),round(time.time()-t0,1))
    if r:
        m=set(x for x in so.get_model() if x>0)
        for t in range(4): print(' tick',t,'difference',[c for c in B0 if (Bv[t][c] in m)!=(Av[t][c[0],c[1],c[2]%Lz] in m)])
        L=w+4+(w%2)
        import json
        one=[(x,y,z) for x in range(L) for y in range(L) for z in range(Lz) if ((A0[x,y,z] in m) if tube((x,y,z)) else perf((x,y,z),0)>0)]
        json.dump(dict(T=4,o=0,CR=[L,L,Lz],CELL=one,Dcells=[c for c,x in zip(B0,D) if x in m],w=w),open(f'SEC/tube_{w}_{Lz}_{H}.json','w'))
