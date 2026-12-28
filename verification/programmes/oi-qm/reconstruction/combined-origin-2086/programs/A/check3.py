from fractions import Fraction as F
import itertools, math
# real quantum model, unnormalised vectors: control y=(A,B), cell x=(c,d), recorder 0; decision = flip recorder iff both 1; read control in (1,1), recorder 0
def filt(y,x):
    st={}
    for i,j in itertools.product((0,1),repeat=2): st[(i,j,i&j)]=y[i]*x[j]
    return tuple(sum(st.get((i,j,0),0) for i in (0,1)) for j in (0,1))
S=[F(1),F(1,2),F(-1,2),F(2,3),F(5,7),F(-3)]
print("ratio rule rho/(1+sigma):",all(filt((1,s),(1,r))==(1+s,r) for s in S for r in S if s!=-1))
# general formulas: y=(A2,B2,G) means A2 a+B2 a'+2G v ; F_y = diag on a,a',v
def Fy(y,p): A,B,G=y; return (p*A+(1-p)*B+G, p*A, p*A+p*G)
h=F(1,2)
print("p=1/2 gives squares:",all(Fy((1,s*s,s),h)==((1+s)**2*h,h,(1+s)*h) for s in S))
print("M^2-AL=(G^2-A2 B2)/4:",all((lambda t:t[2]**2-t[0]*t[1])(Fy((A,B,G),h))==(G*G-A*B)/4 for A in S for B in S for G in S))
print("p=3/4: n-filter",Fy((h,h,h),F(3,4)),"M^2-AL",(lambda t:t[2]**2-t[0]*t[1])(Fy((h,h,h),F(3,4))))
f=lambda q:(1-q)*math.log(2)+q*math.log(q); print("numeric min of (1-q)ln2+q ln q on (0,.499):",min(f(i/1000) for i in range(1,500)))
# growth for p=3/4 (numeric): combine small plus steps with F_y, y=(1,p/2,-p)
p=.75;k=20
def lg(t): return [math.log(z) for z in t]
P=lg(Fy((1,(p/2)**k,p**k),p)); Q=lg(Fy((1,p/2,-p),p)); j=1000; i=round(j*(Q[1]-Q[0])/(P[0]-P[1]))
T=[i*a+j*b for a,b in zip(P,Q)]; print("numeric growth of v per F_y step",(T[2]-max(T[0],T[1]))/j)
# greedy density
def greedy(t,K):
    r=F(1)
    for k in range(1,K+1):
        if r*(1+F(1,2**k))<=t: r*=1+F(1,2**k)
    return r
K=12; print("greedy worst rel. error K=12",float(max(1-greedy(F(1000+i,1000),K)/F(1000+i,1000) for i in range(0,1001,7))),"bound",2.0**(1-K),"uses",K*(K+3)//2)
# triangle world: states 0=a,1=a',2=n ; contact and decision are permutations
V={0:1,1:0,2:2}; g={(x,y):(x,V[y]) if x==1 else (x,y) for x in range(3) for y in range(3)}
D={(c,)+z:(c,)+(g[z] if c==1 else z) for c in range(3) for z in g}
print("triangle: one-to-one",len(set(D.values()))==27,"record",g[0,0],g[1,0],"quiet",g[1,2]==(1,2))
