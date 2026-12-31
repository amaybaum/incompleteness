import numpy as np, math
def drop(L,g,Emax):
    # exact transfer: sets of B in L x L, A outside; weight g^#B; energy = A|B links. index e = energy
    n=1<<L; T=np.zeros((n,Emax+1)); T[0,0]=1.0   # row above = all A
    idx=np.arange(n)
    def sh(X,k):
        if k==0: return X
        Y=np.zeros_like(X); Y[:,k:]=X[:,:-k]; return Y
    for r in range(L):
        for c in range(L):
            N=np.zeros_like(T); bit=1<<c
            up=(idx>>c)&1; left=((idx>>(c-1))&1) if c>0 else np.zeros(n,int)
            for new in (0,1):
                cost=(up!=new).astype(int)+(left!=new).astype(int)
                if c==L-1: cost=cost+(new!=0)
                tgt=(idx&~bit)|(bit if new else 0)
                for k in range(4):
                    m=np.nonzero(cost==k)[0]
                    if len(m): 
                        a=sh(T[m],k)*(g if new else 1)
                        np.add.at(N,tgt[m],a)
            T=N
    out=np.zeros(Emax+1)
    for b in range(n):
        k=bin(b).count('1')
        out[k:]+=T[b,:Emax+1-k] if k else T[b]
    return out
def ln(x): return math.log(x) if x>0 else -math.inf
# control 1: brute force L=3
from itertools import product
L=3;g=2;br={}
for x in product((0,1),repeat=9):
    f=lambda i,j: x[3*i+j] if 0<=i<3 and 0<=j<3 else 0
    e=sum(f(i,j)!=f(i-1,j) for i in range(4) for j in range(3))+sum(f(i,j)!=f(i,j-1) for i in range(3) for j in range(4))
    br[e]=br.get(e,0)+g**sum(x)
o=drop(3,2,24); assert all(abs(o[e]-br.get(e,0))<1e-6 for e in range(25)); assert o.sum()==3**9; print("control brute force, total 3^9 ok")
# control 2: independent cells -> concave binomial
for (L,g) in ((6,16),(8,16),(10,16),(12,16),(12,2)):
    o=drop(L,g,4*L+12); M=2*L*(L+1)
    s={e:ln(o[e]) for e in range(0,4*L+13,2) if o[e]>0}
    for e in s: assert s[e]>=((e//2)**2//4 if e<=4*L else 0)*math.log(g)-1e-9; 
    for e in s:
        if 4<=e<=4*L: assert s[e]<=((e//2)**2//4)*math.log(g)+e*math.log(math.e*M/e)
    print(f"L={L} g={g}: E, s, s/lng, step slope (s(E+4)-s(E))/4, E ln g/8")
    for e in range(4,4*L+9,4): print("  ",e,round(s[e],2),round(s[e]/math.log(g),2), round((s[e+4]-s[e])/4,3) if e+4 in s else "", round((e+2)*math.log(g)/8,3))
    if L==12 and g==16:
        E=40; b=(s[E+4]-s[E-4])/8; print("probe from E=40: b=",b)
        for x in (4,8,12): print("   e",x,"ln P",round(s[E-x]-s[E],2),"-be",round(-b*x,2),"-be+be^2/2E",round(-b*x+b*x*x/2/E,2))
        for be in (1.0,b,L*math.log(g)/4,8.0):
            w={e:s[e]-be*e for e in s}; m=max(w.values()); Z=sum(math.exp(v-m) for v in w.values())
            print("  bath beta",round(be,3),"P(E<=8)",round(sum(math.exp(w[e]-m) for e in w if e<=8)/Z,4),"P(8<E<4L-8)",round(sum(math.exp(w[e]-m) for e in w if 8<e<4*L-8)/Z,6),"P(E>=4L-8)",round(sum(math.exp(w[e]-m) for e in w if e>=4*L-8)/Z,4))
