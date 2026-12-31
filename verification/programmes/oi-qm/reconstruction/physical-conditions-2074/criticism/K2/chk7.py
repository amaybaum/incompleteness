# random devices: B = convex hull of random points in R^k (not a ball), pair = square-type map followed by a random flag, damped undoing.
# check V = E[Xg] with g built ONLY from fresh-A runs, and the bound with errors.
import random,math
random.seed(3)
worst=9;dev=0
for _ in range(20000):
    k=random.randint(1,4);p=[random.random() for _ in range(k)];s=sum(p);p=[q/s for q in p]   # classical flag, square sheet for each value
    v=[random.uniform(-1,1) for _ in p]                 # signed coherence per flag
    kap=[random.uniform(-1,1)*(1-abs(x)) for x in v]     # undoing also leaks: x' = v*C(X,g)+kap*(b_g) ; |x'|<=... zero effect on a_i
    c=[math.sqrt(max(0,1-(abs(x)+abs(y))**2)) if False else 1 for x,y in zip(v,kap)]
    # omega_+: Zz=1, X g_f=1, b_g=0 on each sheet
    V=sum(q*x for q,x in zip(p,v))
    # device record h_+-: fresh A at x_+-: x' = +-v*g+kap*g ; (h_+ - h_-)/2 = v*g
    EXg=sum(q*((x+y)-(-x+y))/2 for q,x,y in zip(p,v,kap)); dev=max(dev,abs(EXg-V))
    t=math.atan(V);worst=min(worst,2*math.cos(t)+2*EXg*math.sin(t)-2*math.sqrt(1+V*V))
print("max |E[Xg]-V|",dev,"min S-2sqrt(1+V^2)",worst)
print("example 0.02,0.02,0.9:",2*math.hypot(1-.04,.9-math.sqrt(.04)))
# shared-noise world against W's bracket: A = disc carrier read with noise that B's outcome also uses
r=math.sqrt(.5);m=lambda t,z:math.cos(t)*z[0]+math.sin(t)*z[1]
def given(b): # A state x: Z=+1 or -1 fair; clicks sign(u-threshold) with u shared; B outputs A's click at t0=45deg
    N=20000;e={0:0,1:0};n=0
    for z in((1,0),(-1,0)):
        for i in range(N):
            u=(i+.5)/N;c=[1 if u<(1+m(t,z))/2 else -1 for t in(math.pi/4,-math.pi/4)]
            if c[0]==b:
                n+=1
                for j in(0,1): e[j]+=c[j]
    return e[0]/n,e[1]/n
x=given(1);print("A given b=+: X_45,X_-45 =",x,"norm",math.hypot(*x),"(disc needs <=1)")
