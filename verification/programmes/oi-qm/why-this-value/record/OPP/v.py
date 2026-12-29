import random, itertools, numpy as np
from fractions import Fraction as F
random.seed(3); f=lambda:F(random.randint(-99,99),100)
ok1=ok2=0
for _ in range(300):
    a,b,c,d=[[f(),f()] for _ in range(4)]
    T={('x','x'):a,('x','p'):b,('p','x'):c,('p','p'):d}
    YA=[f(),f()];YB=[f(),f()];e=[[f(),f()],[f(),f()]]
    Q=[(('x','x'),('p','p')),(('x','p'),('p','x'))]
    odd=[[f() for _ in range(8)] for _ in range(4)]
    def P(A,B,s,t):
        m=1+s[0]*s[1]*YA[A]+t[0]*t[1]*YB[B]+s[0]*s[1]*t[0]*t[1]*e[A][B]
        for i in(0,1):
            for j in(0,1):
                q,r=Q[A][i],Q[B][j]; m+=s[i]*t[j]*T[q[0],r[0]][0]*T[q[1],r[1]][1]
        o=odd[2*A+B]; m+=s[0]*o[0]+s[1]*o[1]+t[0]*o[2]+t[1]*o[3]+s[0]*s[1]*(t[0]*o[4]+t[1]*o[5])+t[0]*t[1]*(s[0]*o[6]+s[1]*o[7])
        return m/16
    pl=[(0,0,(-1,-1),(1,1)),(1,0,(1,1),(-1,1)),(0,1,(1,-1),(-1,-1)),(1,1,(1,-1),(1,-1))]
    n=lambda s:(-s[0],-s[1])
    tot=sum(P(A,B,s,t)+P(A,B,n(s),n(t)) for A,B,s,t in pl)
    S=[a[i]+b[i]+c[i]-d[i] for i in(0,1)]
    ok1+= 8*tot==4+e[0][0]-e[0][1]-e[1][0]+e[1][1]-S[0]*S[1]
    # one side joint {xx,pp} (Bob), Alice single questions q1,q2, parity r
    E=f()
    def R(q,r,t):  # r = Alice's parity, Bob's marginals cancel between opposites
        return (1+r*t[0]*T[q[0],'x'][0]*T[q[1],'x'][1]+r*t[1]*T[q[0],'p'][0]*T[q[1],'p'][1]+t[0]*t[1]*E)/4  # sum of two opposite outcomes, /8*2
    tt=R('xx',-1,(1,1))+R('pp',-1,(1,1))+R('xp',-1,(1,-1))+R('px',-1,(1,-1))
    ok2+= 4*tt==4-(a[0]+c[0])*(a[1]+c[1])-(b[0]-d[0])*(b[1]-d[1])
print("four-plan identity exact:",ok1,"of 300; one-sided identity exact:",ok2,"of 300")
for r in(2**-.5,1): print("table r,r,r,-r with r=%.4f: one-sided sum %.4f (limit 4), S=%.4f"%(r,(2*r)**2*2,4*r))
# digit maps d=2; cells 1,2,N,M,R : x and p. contact(kind,i,R): xR+=x_i, p_i+=pR ; or xR+=p_i, x_i+=pR
def con(k,i,r):
    def g(z):
        z=list(z)
        if k=='x': z[2*r]^=z[2*i]; z[2*i+1]^=z[2*r+1]
        else: z[2*r]^=z[2*i+1]; z[2*i]^=z[2*r+1]
        return tuple(z)
    return g
def runl(l,z):
    for h in l: z=con(*h)(z)
    return z
C1,C2,N,M,R=range(5)
def same(l1,l2,clean=()):
    g=n=0
    for z in itertools.product((0,1),repeat=10):
        if any(z[2*k] for k in clean): continue
        g+=runl(l1,z)==runl(l2,z);n+=1
    return "%d of %d"%(g,n)
via=[('x',C1,N),('x',C2,M),('x',N,R),('x',M,R),('x',C2,M),('x',C1,N)]
direct=[('x',C1,R),('x',C2,R)]
xx=[('x',C1,N),('x',C2,N)];pp=[('p',C1,M),('p',C2,M)]
Y=[('x',C1,R),('x',C2,R),('p',C1,R),('p',C2,R)];Y2=[('x',C1,R),('p',C2,R),('p',C1,R),('x',C2,R)]
print("digits: via notes+undone = direct (notes clean, x only read):",end=" ")
g=n=0
for z in itertools.product((0,1),repeat=10):
    if z[2*N] or z[2*M]: continue
    u,w=runl(via,z),runl(direct,z); n+=1; g+= all(u[i]==w[i] for i in range(10) if i not in(2*N+1,2*M+1))
print(g,"of",n,"| xx,pp commute:",same(xx+pp,pp+xx),"| Y = Y':",same(Y,Y2),"| control x1,p1 commute:",same([('x',C1,N),('p',C1,M)],[('p',C1,M),('x',C1,N)]))
# matrices
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1])
def op(d):
    m=np.eye(1)
    for k in range(5): m=np.kron(m,d.get(k,I))
    return m
def U(l):
    m=np.eye(32)
    for k,i,r in l:
        q=Z if k=='x' else X
        m=((op({})+op({i:q}))/2+(op({})-op({i:q}))/2 @ op({r:X})) @ m
    return m
P0=(op({})+op({N:Z})) @ (op({})+op({M:Z}))/4
print("matrices: via=direct",np.allclose(U(via) @ P0,U(direct) @ P0),"| commute",np.allclose(U(xx+pp),U(pp+xx)),"| Y=Y'",np.allclose(U(Y),U(Y2)),"| Y=Y' then R flipped",np.allclose(U(Y),op({R:X}) @ U(Y2)),"| control x1,p1",np.allclose(U([('x',C1,N),('p',C1,M)]),U([('p',C1,M),('x',C1,N)])))
