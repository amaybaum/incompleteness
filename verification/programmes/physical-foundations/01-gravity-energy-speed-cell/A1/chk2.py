# control example 2: generic front registers. Species A (energy 1, speed 1, four directions), B (energy 2, at rest).
# contact cycle in a cell holding exactly these: {+x,-x} -> {B} -> {+y,-y} -> {+x,-x}
import random
import numpy as np
V={'x':(1,0),'X':(-1,0),'y':(0,1),'Y':(0,-1),'B':(0,0)}; EN={'x':1,'X':1,'y':1,'Y':1,'B':2}
cyc=[frozenset('xX'),frozenset('B'),frozenset('yY')]
def fronts(D):   # integer function on velocities, sum 0, first moment 0, as list (c,v,f,g), f,g independent
    # here: +-(d_a + d_-a - 2 d_0): two parallelograms with helper b
    out=[]
    def second(a,b,c):  # c*(d_a+d_-a-2d_0)
        neg=(-a[0],-a[1]); 
        out.append((-c,(0,0),a,b))                       # -(d0 - da - db + d(a+b))
        out.append((c,neg,a,(a[0]+b[0],a[1]+b[1])))      # +(d-a - d0 - db + d(a+b))
    if D.get((1,0),0): second((1,0),(0,1),D[(1,0)])
    if D.get((0,1),0): second((0,1),(1,0),D[(0,1)])
    chk={}
    for c,v,f,g in out:
        for s,w in ((1,v),(-1,(v[0]+f[0],v[1]+f[1])),(-1,(v[0]+g[0],v[1]+g[1])),(1,(v[0]+f[0]+g[0],v[1]+f[1]+g[1]))):
            chk[w]=chk.get(w,0)+s*c
    assert {k:q for k,q in chk.items() if q}=={k:q for k,q in D.items() if q}
    assert all(f[0]*g[1]-f[1]*g[0] for _,_,f,g in out)
    return out
def sh(A,v): return np.roll(A,v,(0,1))
def d(A,f): return A-sh(A,f)
def quarter(z,n): 
    Q=np.zeros((n,n),int); Q[z[0]:,z[1]:]=1; return Q   # d1 d2 Q = delta away from the wrap edge
def run(seed,T=20,n=161,N=8):
    r=random.Random(seed); c0=n//2; m={}
    for q in range(N//2):
        x,y,k=c0+r.randint(-9,9),c0+r.randint(-9,9),r.randint(1,5)
        a,b,dx,dy=('x','X',k,0) if r.random()<.5 else ('y','Y',0,k)
        m.setdefault((x-dx,y-dy),set()).add(a); m.setdefault((x+dx,y+dy),set()).add(b)
    H={v:np.zeros((n,n),int) for v in V.values()}      # H^(v): d1 d2 H^(v) = free-flight density
    for z,s in m.items():
        for q in s: H[V[q]]+=EN[q]*quarter(z,n)
    R={}; ev=0; bad=0; mx=0
    for t in range(T):
        w=slice(30,n-30); e=np.zeros((n,n),int)
        for z,s in m.items():
            for q in s: e[z]+=EN[q]
        tot=sum(d(d(h,(1,0)),(0,1)) for h in H.values())+sum(d(d(Q[3],f),g) for (v,f,g),Q in R.items())
        bad+=int(np.abs(tot-e)[w,w].sum())
        mx=max(mx,max(np.abs(h).max() for h in H.values()),max([np.abs(X).max() for Q in R.values() for X in Q]+[0]))
        new={}
        for z,s in m.items():
            fs=frozenset(s)
            if fs in cyc:
                o=cyc[(cyc.index(fs)+1)%3]; ev+=1; D={}
                for q in o: D[V[q]]=D.get(V[q],0)+EN[q]
                for q in fs: D[V[q]]=D.get(V[q],0)-EN[q]
                for c,v,f,g in fronts(D):
                    R.setdefault((v,f,g),[np.zeros((n,n),int) for _ in range(4)])[0][z]+=c
                s=o
            for q in s: new.setdefault((z[0]+V[q][0],z[1]+V[q][1]),set()).add(q)
        m=new
        for v in H: H[v]=sh(H[v],v)
        for (v,f,g),(C,A,B,Q) in list(R.items()):
            vf=(v[0]+f[0],v[1]+f[1]); vg=(v[0]+g[0],v[1]+g[1]); vv=(vf[0]+g[0],vf[1]+g[1])
            R[(v,f,g)]=[sh(C,vv),sh(A+C,vf),sh(B+C,vg),sh(Q+A+B+C,v)]
    return ev,mx,bad
for s in range(5): print('seed',s,'contacts %d, largest register %d, errors %d'%run(s))
