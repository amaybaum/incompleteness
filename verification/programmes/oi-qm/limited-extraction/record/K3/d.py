import re,random,itertools
src=open('m1.py').read().split('if __name__')[0]
# split step into C, B(order), H so that the inverse can be formed
src=src.replace("def step(s):","def step(s,do='CBH',rev=False,ctl=False):").replace("        for q in m.values():\n            if len(q)==2","        for q in (m.values() if 'C' in do else []):\n            if len(q)==2")
src=src.replace("for t,a,b,i,j in sorted(cl):","for t,a,b,i,j in (sorted(cl,reverse=rev) if 'B' in do else []):").replace("        F=s.F()\n        for i in range(n):\n            z=s.z[i];","        F=s.F()\n        for i in (range(n) if 'H' in do else []):\n            z=s.z[i];")
src=src.replace("h2) is None","h2) is None or ctl and 0==0 and g*Q!=0 and OK(ctl)") if 0 else src
exec(src)
def back(s):
    # undo H: y_old=2z-z'+F(z), z=y_now
    n=len(s.z);zn=s.z;s.z=[q[:] for q in s.y];F=s.F();s.y=[[2*s.z[i][d]-zn[i][d]+F[i][d] for d in(0,1)] for i in range(n)]
    s.step('B',True);s.step('C')
key=lambda s:(tuple(map(tuple,s.z)),tuple(map(tuple,s.y)),tuple(s.h),tuple(s.f),tuple(s.b),tuple(s.t))
rng=random.Random(8);bad=ev=0
for T in range(6000):
    n=rng.randint(2,7);line=T%3==0;p=[];b=[]
    for i in range(n):
        if i and rng.random()<.6:
            t=0 if line else rng.randint(0,1);a=R[t];q=p[-1][0];p.append(((q[0]+a[0]+rng.randint(-3,8),q[1]+a[1]+(0 if line else rng.randint(-3,8))),0));b.append((i-1,i,t))
        else: p.append(((rng.randint(-8,8),0 if line else rng.randint(-8,8)),0))
    p=[(q[0],(rng.randint(-5,5),0 if line else rng.randint(-5,5))) for q in p]
    s=W(p,b);s.h=[rng.choice([0,0,3,7,20,60]) for _ in p];k=key(s);e=s.E4();P=[sum(s.w(i)[d] for i in range(n)) for d in(0,1)]
    ev+=s.step();bad+=s.E4()!=e or P!=[sum(s.w(i)[d] for i in range(n)) for d in(0,1)] or min(s.h)<0;back(s);bad+=key(s)!=k
print("M1 random: states 6000 bond changes",ev,"faults (energy, momentum, heat, back)",bad)
im=set();N=0
for d in range(-14,15):
  for w0,w1 in itertools.product(range(-3,4),repeat=2):
    for h in range(0,14):
      for bd in([],[(0,1,0)],[(1,0,0)]):
        s=W([((0,0),(w0,0)),((d,0),(w1,0))],bd);s.h=[h,0] if bd!=[(1,0,0)] else [0,h];N+=1;s.step()
        x=s.z[0][0];im.add((tuple((q[0]-x) for q in s.z+s.y),x,tuple(s.h),tuple(s.f)))
print("M1 2 on a line: states",N,"images",len(im))
# later question set by an outside moment: moving pair crosses lane at the free traveller's moment 78
def later(read,shift):
    p=[((-18,0),(1,0)),((60,-78-shift),(0,1)),((65,-78-shift),(0,1))];b=[(1,2,0)]
    if read:
        p+=[((0,0),O),((0,5),O)]+[((u,5+k),O) for u in(1,2,3) for k in(0,1)]+[((1,-20),(0,1))];b.append((3,4,1))
    s=W(p,b)
    for _ in range(140): s.step()
    return s.w(1),s.w(2)
print("later body meets traveller: free",later(0,0),"after reading",later(1,0),"after reading, body also 2 steps later",later(1,2))
# relay lemma for v off axis and larger
def relay(N,v,steps=None):
    p=[((5*k,0),O) for k in range(N)]+[((-2*v[0],-2*v[1]),v),((5*(N-1)+v[0],v[1]),O)]
    s=W(p,[(k,k+1,0) for k in range(N-1)]);ev=0
    for _ in range(2+N+20): ev+=s.step()
    return s.z[:N]==[[5*k+v[0],v[1]] for k in range(N)] and ev==0 and s.w(N+1)==list(v)
print("relay ok for N=2..6:",{v:[relay(N,v) for N in range(2,7)] for v in[(1,0),(2,0),(3,0),(0,3),(2,2),(3,1),(3,3),(4,0)]})
