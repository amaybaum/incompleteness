"""Numbers for WHOLE.md.  Part 1 exact integers; part 2 floating point (illustration of the pointer model)."""
from math import comb, log2, sqrt, pi, cos, sin
import itertools, sys
print("n  N  bound a_N on sign vectors without two at distance N/2 ; hidden states >= ; bits >=")
for n in range(2,11):
    N=2**n; q=N//4; a=4*sum(comb(N-1,i) for i in range(q)); H=-(-2**N//a)
    print(n,N,a if n<7 else '..',H if n<7 else '..',round(N-log2(a),2),' bits per cell',round((N-log2(a))/n,2))
def alpha(N):       # exact: even vectors with first bit 0, no two at distance N/2 ; branch and bound
    V=[v for v in range(2**(N-1)) if bin(v).count('1')%2==0]; bad=[u for u in V if bin(u).count('1')==N//2]
    ok={v:{u for u in V if u!=v and bin(u^v).count('1')!=N//2} for v in V}; best=0
    def go(size,cand):
        nonlocal best
        best=max(best,size)
        # greedy colouring bound
        cl=[]
        for v in sorted(cand):
            for c in cl:
                if not(c&ok[v]): c.add(v);break
            else: cl.append({v})
        if size+len(cl)<=best: return
        order=[v for c in cl for v in c]; cand=set(cand)
        for k in range(len(order)-1,-1,-1):
            v=order[k]
            if size+sum(1 for c in cl if c&cand)<=best: return
            go(size+1,cand&ok[v]); cand.discard(v)
    go(1,ok[0]); return best    # vertex-transitive: 0 may be assumed in the set
for N in(4,8): print("exact maximum N=",N,":",4*alpha(N),"bound",4*sum(comb(N-1,i) for i in range(N//4)))
for e in(0,1e-6,1e-5,1e-4): print("n=4, error",e,": hidden states >=",2**16/2304/(1+2*e*comb(16,8)))
# --- pointer model: one number y in [0,1), amplitudes psi ; digits read in a fixed order of cells
import random
random.seed(5)
def digits(psi,order,y):
    k=len(order); fixed={}; lo=0.;
    for c in order:
        p0=sum(abs(a)**2 for i,a in enumerate(psi) if all(i>>d&1==v for d,v in fixed.items()) and not i>>c&1)
        if y<lo+p0: fixed[c]=0
        else: fixed[c]=1; lo+=p0
    return fixed
def rot(psi,c,t):
    o=list(psi)
    for i in range(len(psi)):
        if not i>>c&1: a,b=psi[i],psi[i|1<<c]; o[i]=cos(t)*a-sin(t)*b; o[i|1<<c]=sin(t)*a+cos(t)*b
    return o
def cn(psi,c,t): return [psi[i^(1<<t)] if i>>c&1 else psi[i] for i in range(len(psi))]
# two linked cells; far side A first in the order; answer of B against A's choice
M=20000; Y=[(k+.5)/M for k in range(M)]; pair=[1/sqrt(2),0,0,1/sqrt(2)]
A=(0,pi/4);Bs=(pi/8,-pi/8); ans={}
for i,a in enumerate(A):
    for j,b in enumerate(Bs): ps=rot(rot(pair,0,-a),1,-b); ans[i,j]=[digits(ps,(0,1),y) for y in Y]
E=lambda i,j:sum((-1)**(d[0]^d[1]) for d in ans[i,j])/M
S=E(0,0)+E(1,0)+E(0,1)-E(1,1); print("Bell value",round(S,4))
print("B's chance of 1, for the four settings:",[sum(d[1] for d in v)/M for v in ans.values()])
dep=sum(any(ans[0,j][k][1]!=ans[1,j][k][1] for j in(0,1)) for k in range(M))/M
print("share of y for which B's answer depends on A's choice:",dep)
known=[k for k in range(M) if .1<Y[k]<.4]; print("someone knows .1<y<.4: B's chance of 1 for A's two choices:",[sum(ans[i,1][k][1] for k in known)/len(known) for i in(0,1)])
# memory stays, later chances are right, undoing restores
bad=0
for tr in range(30):
    psi=[1.]+[0.]*7
    for _ in range(6): psi=rot(psi,random.randrange(1,3),random.uniform(0,3)); psi=cn(psi,1,2) if random.random()<.5 else cn(psi,2,1)
    psi=cn(psi,1,0)                     # memory = cell 0 records cell 1
    m0=[digits(psi,(0,1,2),y)[0] for y in Y[::200]]; back=psi
    for _ in range(4): psi=rot(psi,random.randrange(1,3),random.uniform(0,3)); psi=cn(psi,1,2)
    m1=[digits(psi,(0,1,2),y)[0] for y in Y[::200]]; bad+=sum(a!=b for a,b in zip(m0,m1))
print("changes of the memory under later laws:",bad,"of",30*100)
