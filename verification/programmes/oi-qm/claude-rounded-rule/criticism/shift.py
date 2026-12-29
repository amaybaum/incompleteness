import numpy as np
def S(x): return sum(np.roll(x,s,a) for a in range(3) for s in(1,-1))
def run(a,b,t,q=None):
    for _ in range(t):
        n=(S(a)+1)//3-b
        if q:n%=q
        a,b=n,a
    return a,b
g=np.random.default_rng(5);N=24;x,y,z=np.indices((N,)*3)
fs=[(1,1,1),(1,1,-1),(1,-1,1),(-1,1,1)]
def W(t,F): # each family: right mover f(n-t) and left mover g(n+t), arbitrary whole-number profiles
    return sum(F[i][0][(a*x+b*y+c*z-t)%N]+F[i][1][(a*x+b*y+c*z+t)%N] for i,(a,b,c) in enumerate(fs))
F=[g.integers(-9,10,(2,N)) for _ in fs]
n0,n1=g.integers(-1,2,(2,N,N,N)); T=600
a,b=run(n0,n1,T); c,d=run(n0+W(0,F),n1+W(-1,F),T)
print("noise + eight arbitrary diagonal profiles after",T,"ticks: difference equals the moved profiles exactly:",(c-a==W(T,F)).all(),(d-b==W(T-1,F)).all(),"| rms noise by then",round(a.std(),2))
# control: same with one axis profile
f=g.integers(-9,10,N); c,d=run(n0+f[(x-0)%N],n1+f[(x+1)%N],20);a,b=run(n0,n1,20);print("control, axis profile: exact?",(c-a==f[(x-20)%N]).all())
for q in(7,8,32):
    f=g.integers(0,q,N);a,b=run(f[(x+y+z)%N],f[(x+y+z+1)%N],50,q);print("q",q,"one diagonal profile over the whole alphabet, moved 50 cells exactly:",(a==f[(x+y+z-50)%N]).all())
