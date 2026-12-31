import itertools, math
from collections import Counter,defaultdict
print("== 1 ordered register on a FIXED cut: product space, q=3, N=4 links, d in {0,1}^2")
q,N,m=3,4,4
F=[0,2,5,10,17]            # convex energy of n active links = concave s(E), the fixed-Lambda sign (price falls as A falls)
hid=[(l,d) for n in range(N+1) for l in itertools.product(range(q),repeat=n) for d in itertools.product((0,1),repeat=2)]
e=[F[N]-F[N-i] for i in range(m+1)]          # visible levels matched to first-law steps
def En(v,h): return e[v]+F[len(h[0])]
def exch(v,h):                                # parity-paired exchange: an involution
    l,d=h; n=len(l)
    if n>0 and n%2==d[0]:
        if v<m and l[-1]==0 and En(v+1,(l[:-1],d))==En(v,h): return v+1,(l[:-1],d)
    elif n<N and (n+1)%2==d[0]:
        if v>0 and En(v-1,(l+(0,),d))==En(v,h): return v-1,(l+(0,),d)
    return v,h
def step(v,h):                                # exchange, then scramble labels and write v into d
    v,(l,d)=exch(v,h)
    l=tuple((x+1)%q for x in l) if d[1] else l
    return v,(l,(d[1]^(v%2),d[0]))
full=[(v,h) for v in range(m+1) for h in hid]
im=[step(*x) for x in full]
print("one-to-one",len(set(im))==len(full),"energy kept",all(En(*a)==En(*b) for a,b in zip(full,im)))
E=F[N]; shell=[x for x in full if En(*x)==E]; c=Counter(v for v,_ in shell)
print("Omega_H(E-e_i)",[c[i] for i in range(m+1)],"= 4*q^n",[4*q**(N-i) for i in range(m+1)])
c1=len({(v,step(v,h)[0]) for v,h in shell}); print("visible moves on shell",c1,"(C1: several per v)")
# pure exchange: N_ij=N_ji
print("exchange is its own inverse",all(exch(*exch(*x))==x for x in full))
M=Counter((v,exch(v,h)[0]) for v,h in shell)
print("N_ij",[(M[i,i+1],M[i+1,i]) for i in range(m)],"rate ratio up/down",[M[i,i+1]/c[i]/(M[i+1,i]/c[i+1]) for i in range(m)])
print("== 1c control: same cut, all N links always counted (labels q^N), energy in a plain hidden store g=0..4")
st=[(v,g,l) for v in range(5) for g in range(5) for l in itertools.product(range(q),repeat=N)]
def ctl(v,g,l):
    k=1 if l[0]==0 else 0                     # label steers the exchange (v+g kept): swap v<->g
    v,g=(g,v) if k else (v,g)
    return v,g,tuple((x+1)%q for x in l[1:])+(l[0],)
ic=[ctl(*x) for x in st]; cc=Counter(v for v,g,l in st if v+g==4)
print("one-to-one",len(set(ic))==len(st),"energy",all(a[0]+a[1]==b[0]+b[1] for a,b in zip(st,ic)),"Omega_H by exact count",[cc[i] for i in range(5)])
print("== 2 independent switching: Omega(k off)=C(N,k)q^(N-k)")
for NN,qq in((6,2),(24,2),(24,30)):
    w=[math.comb(NN,k)*qq**(NN-k) for k in range(NN+1)]
    print(NN,qq,"k=0..4",w[:5],"max at k=",w.index(max(w)),"rule N-k>q(k+1):",all((w[k+1]>w[k])==(NN-k>qq*(k+1)) for k in range(NN)))
print("== 3 interacting ring: cells {0,1..q}, E=w*active+J*mismatch, probe levels, gate bits d")
def ring(N,q,w,J,top,sign=1):
    H=lambda s: sign*(w*sum(x>0 for x in s)+J*sum((s[j]>0)!=(s[(j+1)%N]>0) for j in range(N)))
    cells=list(itertools.product(range(q+1),repeat=N)); ds=list(itertools.product((0,1),repeat=N))
    def upd(v,s,d):
        s=list(s)
        for j in range(N):
            if d[j] and s[j]<=1:
                t=s[:]; t[j]=1-s[j]; nv=v+H(s)-H(t)
                if 0<=nv<=top: s,v=t,nv
        s=tuple((x%q)+1 if x else 0 for x in s)
        d=tuple(d[(j+1)%N]^(s[j]>0) for j in range(N))
        return v,s,d
    full=[(v,s,d) for v in range(top+1) for s in cells for d in ds]
    im=[upd(*x) for x in full]
    print(" N",N,"q",q,"w",w,"J",J,"sign",sign,"states",len(full),"one-to-one",len(set(im))==len(full),"energy",all(a[0]+H(a[1])==b[0]+H(b[1]) for a,b in zip(full,im)))
    O=Counter(H(s) for s in cells); na=defaultdict(float)
    for s in cells: na[H(s)]+=sum(x>0 for x in s)
    return O,{k:na[k]/O[k] for k in O}
for J in(0,1):
    for sg in(1,-1):
        O,na=ring(4,2,2,J,8,sg); ks=sorted(O); print("  Omega_H",[(k,O[k]) for k in ks])
def poly(N,q,w,J):    # transfer count of (E, active)
    tot=Counter()
    for a in(0,1):
        st={a:Counter({(w*a,a):q if a else 1})}
        for _ in range(N-1):
            ns=defaultdict(Counter)
            for b,cn in st.items():
                for t in(0,1):
                    for (E,n),c in cn.items(): ns[t][E+w*t+J*(t!=b),n+t]+=c*(q if t else 1)
            st=ns
        for b,cn in st.items():
            for (E,n),c in cn.items(): tot[E+J*(b!=a),n]+=c
    return tot
O4=Counter()
for (E,n),c in poly(4,2,2,1).items(): O4[E]+=c
print(" transfer=enumeration",O4==ring(4,2,2,1,1)[0])
for J in(0,1,2):
    t=poly(40,2,2,J); O=Counter(); A=Counter()
    for (E,n),c in t.items(): O[E]+=c; A[E]+=n*c
    print(" N=40 J",J,[(E,round(math.log(O[E]),2),round(A[E]/O[E],2),round((math.log(O[E+2])-math.log(O[E-2]))/4,3),round((math.log(O[E+2])-math.log(O[E-2]))/(A[E+2]/O[E+2]-A[E-2]/O[E-2]),3)) for E in(20,40,60,70)],"(E, s, <n>, ds/dE, ds/d<n>)")
print("== 4 crossing links")
def ball(R2,c=(0,0,0)):
    r=int(math.sqrt(R2))+2
    return {(x,y,z) for x in range(-r,r+2) for y in range(-r,r+2) for z in range(-r,r+2) if (x-c[0])**2+(y-c[1])**2+(z-c[2])**2<=R2}
def links(S):
    o=set()
    for (x,y,z) in S:
        for a,t in enumerate(((x+1,y,z),(x,y+1,z),(x,y,z+1))):
            if t not in S:o.add(((x,y,z),a))
        for a,t in enumerate(((x-1,y,z),(x,y-1,z),(x,y,z-1))):
            if t not in S:o.add((t,a))
    return o
N2=lambda n:sum(x*x+y*y<=n for x in range(-20,21) for y in range(-20,21))
print("6N2 check",all(len(links(ball(n)))==6*N2(n) for n in range(0,40)))
seq=[6*N2(n) for n in range(0,400)]; ju=[b-a for a,b in zip(seq,seq[1:])]
print("site-centred: smallest nonzero step",min(j for j in ju if j),"flat fraction",round(ju.count(0)/len(ju),3),"mean per unit R^2",round((seq[-1]-seq[0])/399,2),"6pi=18.85")
g=(.137,.291,.443); L=[len(links(ball(20+.02*k,g))) for k in range(400)]; dj=Counter(b-a for a,b in zip(L,L[1:]))
print("generic centre: steps",sorted(dj.items()),"all even",all(x%2==0 for x in L))
for R2 in(36,100,196):
    a=ball(R2);la=links(a)
    out=[]
    for c in((1,0,0),(1,1,1),(3,0,0),(.5,.5,.5),g):
        b=ball(R2,c); lb=links(b); out.append((c,len(lb),len(la&lb),len(a^b)))
    print("R2",R2,"N",len(la),"1.5A",round(6*math.pi*R2,1),"shift:(c,N',common links,sites changing side)",out)
