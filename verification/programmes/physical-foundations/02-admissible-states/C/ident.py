import random
random.seed(1)
N=9
def D(f,i,d):  # nabla_i = 1 - shift
    def g(*x):
        y=list(x); y[i]-=1; return f(*x)-f(*y)
    return g
bad=0
for d in(2,3):
  for t in range(20):
    psi={}
    def p(*x): return psi.setdefault(x, random.randint(0,1)) if all(1<=c<=5 for c in x) else 0
    h1=D(p,1,d); h2=lambda *x: -D(p,0,d)(*x)
    for _ in range(200):
        x=tuple(random.randint(0,7) for _ in range(d))
        assert abs(h1(*x))<=1 and abs(h2(*x))<=1
        if D(h1,0,d)(*x)+D(h2,1,d)(*x)!=0: bad+=1
        h11,h12=h1,h2
        if D(D(h11,0,d),0,d)(*x)+D(D(h12,0,d),1,d)(*x)!=0: bad+=1
print("loop identities, violations:",bad)
# one body per plane
pos={z:(random.randint(0,8),random.randint(0,8)) for z in range(9)}
h=lambda x,y,z:int(x>=pos[z][0] and y>=pos[z][1])
err=sum(D(D(h,0,3),1,3)(x,y,z)!=int((x,y)==pos[z]) for x in range(-1,10) for y in range(-1,10) for z in range(9))
print("one body per plane, violations:",err)
# control: random contents, exchange law P1, Gauss number of each cell frozen; ring of cells 3x3 torus
L=4;K=2
m={(i,j):random.randint(0,2) for i in range(L) for j in range(L)}
hh={(i,j,a):random.randint(-K,K) for i in range(L) for j in range(L) for a in(0,1)}
def g():
    return {(i,j):hh[i,j,0]+hh[i,j,1]-hh[(i-1)%L,j,0]-hh[i,(j-1)%L,1]-m[i,j] for i in range(L) for j in range(L)}
g0=g(); moves=0
for t in range(2000):
    i,j,a=random.randrange(L),random.randrange(L),random.randrange(2); v=((i+1)%L,j) if a==0 else (i,(j+1)%L); u=(i,j)
    n=hh[i,j,a]+m[v]-m[u]
    if abs(n)<=K:
        moves+= m[u]!=m[v]; hh[i,j,a]=n; m[u],m[v]=m[v],m[u]
print("Gauss numbers unchanged:",g()==g0,"nonzero:",sum(x!=0 for x in g0.values()),"real moves:",moves)
# P2 : literal posit (iv) on small permutations, record set A : laws on union of cycles inside A
