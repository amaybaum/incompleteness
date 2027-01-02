# Own rebuild, exact. 1 = minus / X asked.
from fractions import Fraction as F
from itertools import product
B=(0,1); T3=list(product(B,repeat=3)); key=[(s,a) for s in T3 for a in T3]; ix={k:i for i,k in enumerate(key)}
# quantum table: state vector of 8 equal amplitudes with a minus at 111; X read by adding/subtracting
def q(s,a):
    v={z:(-1 if z==(1,1,1) else 1) for z in T3}; n=8
    for i in range(3):
        if s[i]:
            w={}
            for z in v:
                y=z[:i]+(0,)+z[i+1:]; w[y]=w.get(y,0)+(v[z] if z[i]==0 or a[i]==0 else -v[z])
            v=w; n*=2
        else: v={z:c for z,c in v.items() if z[i]==a[i]}
    return F(sum(c*c for c in v.values()),n)
Q=[q(*k) for k in key]
def solve(rows):           # Gauss over fractions; rows: (dict,rhs); returns rank, particular solution
    M=[]; 
    for d,r in rows:
        d=dict(d)
        for p,(e,t) in M:
            if p in d:
                c=d[p]
                for k,x in e.items():
                    d[k]=d.get(k,0)-c*x
                    if d[k]==0: del d[k]
                r-=c*t
        if not d: assert r==0; continue
        p=next(iter(d)); c=d[p]; d={k:x/c for k,x in d.items()}; r=r/c
        M=[(pp,(sub(e,p,d),t-e.get(p,0)*r)) for pp,(e,t) in M]; M.append((p,(d,r)))
    return M
def sub(e,p,d):
    if p not in e: return e
    c=e[p]; e=dict(e)
    for k,x in d.items():
        e[k]=e.get(k,0)-c*x
        if e[k]==0: del e[k]
    return e
def rows(cert,fair=True,strong=False):
    R=[({ix[s,a]:F(1) for a in T3},F(1)) for s in T3]
    if fair: R+=[({ix[(0,0,0),a]:F(1)},F(1,8)) for a in T3]
    for i in range(3):
        for s in T3:
            if s[i]==0:
                for a in T3:
                    if a[i]==0:
                        d={}
                        for b in B:
                            d[ix[s,a[:i]+(b,)+a[i+1:]]]=F(1); d[ix[s[:i]+(1,)+s[i+1:],a[:i]+(b,)+a[i+1:]]]=F(-1)
                        R.append((d,F(0)))
        s=tuple(int(j==i) for j in range(3)); R+=[({ix[s,a]:F(1)},F(0)) for a in T3 if cert(i,a)]
        if strong:
            for j in range(3):
                if i!=j:
                    k=3-i-j
                    for sk in B:
                        for ak in B:
                            s=[0]*3; s[i]=s[j]=1; s[k]=sk; a=[0]*3; a[i]=1; a[k]=ak; b=a[:]; b[j]=1
                            R.append(({ix[tuple(s),tuple(a)]:F(1),ix[tuple(s),tuple(b)]:F(-1)},F(0)))
    return R
full=lambda i,a:a[i]!=(a[i-1]&a[i-2]); 
print("1 quantum table meets silence and all certainties:",all(sum(Q[k]*x for k,x in d.items())==r for d,r in rows(full,True,True)))
for st in (0,1): 
    M=solve(rows(full,True,bool(st))); print("  free numbers,","strong protection:" if st else "no protection:",64-len(M), "; equal to quantum:" ,all(t==Q[p] for p,(e,t) in M) if len(M)==64 else "-")
M=solve(rows(full,False,True)); print("  strong protection, Z not assumed fair: free",64-len(M),"; fixed values agree:",all(t==Q[p] for p,(e,t) in M if len(e)==1))
# S and P(+,-,-)
def chsh(k): 
    d={}
    for s in product(B,repeat=2):
        for b in product(B,repeat=2): d[ix[(1,)+s,(0,)+b]]=(-1)**sum(b)*(-1 if s==k else 1)*F(4,3)
    return d
def reduce(d,r=F(0)):       # value of a linear quantity modulo silence, fair Z and the certainties
    for p,(e,t) in M0:
        if p in d:
            c=d[p]; d=dict(d); r+=c*t
            for k,x in e.items():
                d[k]=d.get(k,0)-c*x
                if d[k]==0: del d[k]
    return d,r
# chances aren't negative: X_i = - beside Z_j = + never happens, whatever the third body is asked
never=[({ix[s,a]:F(1)},F(0)) for s in T3 for a in T3 if any(s[i] and a[i] and not s[j] and not a[j] for i in range(3) for j in range(3))]
M0=solve(rows(full,True,False)+never); k0=ix[(1,1,1),(0,1,1)]
def corners():             # exact corners of the region of the four free numbers
    from itertools import combinations
    fr=[i for i in range(64) if i not in dict(M0)]; H={tuple(F(int(i==j)) for j in fr)+(F(0),) for i in fr}
    for p,(e,t) in M0:
        c=tuple(-e.get(j,F(0)) for j in fr)
        if any(c): H.add(c+(t,))
    H=sorted(H); out=set()
    for co in combinations(H,len(fr)):
        m=[list(h) for h in co]; n=len(fr); good=True
        for i in range(n):
            p=next((r for r in range(i,n) if m[r][i]),None)
            if p is None: good=False; break
            m[i],m[p]=m[p],m[i]; c=m[i][i]; m[i]=[x/c for x in m[i]]
            for r in range(n):
                if r!=i and m[r][i]: c=m[r][i]; m[r]=[a-c*b for a,b in zip(m[r],m[i])]
        if good:
            v=[-r[n] for r in m]
            if all(sum(a*b for a,b in zip(h,v))+h[n]>=0 for h in H): out.add(tuple(v))
    return fr,out
fr_,C=corners(); g=fr_.index(ix[(1,1,1),(0,1,1)]); print("2 exact region of tables:",len(C),"corners; P(+,-,-) from",min(c[g] for c in C),"to",max(c[g] for c in C),"; S from",min(2+F(16,3)*c[g] for c in C),"to",max(2+F(16,3)*c[g] for c in C))
print("2 no protection, but chances not negative: free numbers",64-len(M0)); fr=[i for i in range(64) if i not in dict(M0)]; print("  free entry:",[key[i] for i in fr])
for k in product(B,repeat=2):
    d=chsh(k)
    for sg in (1,-1):
        f={a:sg*b for a,b in d.items()}; f[k0]=f.get(k0,0)-F(16,3); R=reduce(f)
        if not R[0]: print("2 for every silent table with the certainties: CHSH form with the minus at (X2,X3) =",k,": S = ",R[1],"+ 4 P(-,-|X1=+)")
e={(s,t):sum(Q[ix[(1,s,t),(0,b,c)]]*(-1)**(b+c) for b in B for c in B)*F(4,3) for s in B for t in B}
print("  quantum: S =",max(abs(sum(e.values())-2*e[k]) for k in e)," 2+4 P(-,-|X1=+) =",2+4*Q[ix[(1,1,1),(0,1,1)]]*F(4,3))
# 3 any fact as decider: n=4, all rules f
n=4; Zs=list(product(B,repeat=n)); I={z:i for i,z in enumerate(Zs)}
fl=[[I[z[:i]+(1-z[i],)+z[i+1:]] for z in Zs] for i in range(n)]
def deg3(t):
    a=list(t)
    for i in range(n):
        for k,z in enumerate(Zs):
            if z[i]: a[k]^=a[fl[i][k]]
    return any(a[k] for k,z in enumerate(Zs) if sum(z)>=3)
def exposed(t):
    x=[[t[k]^t[fl[i][k]] for k in range(16)] for i in range(n)]; z=[[w[i] for w in Zs] for i in range(n)]
    for i in range(n):
        o=[j for j in range(n) if j!=i]
        for s in product(B,repeat=n-1):
            g={}
            for k in range(16): g.setdefault(tuple((x if q else z)[j][k] for j,q in zip(o,s)),set()).add((z[i][k],x[i][k]))
            for v in g.values():
                if len({a for a,b in v})==1 and len({b for a,b in v})==1: return True
    return False
low=[k for k,z in enumerate(Zs) if sum(z)<=1]; free=[k for k in range(16) if k not in low]
ok=tot=0
for v in product(B,repeat=len(free)):
    t=[0]*16
    for k,b in zip(free,v): t[k]=b
    tot+=1; ok+=exposed(t)==deg3(t)
print("3 four bodies, all rules f up to renaming of X's sign:",tot,"; exposed exactly if f has degree 3 or more:",ok==tot)
# 4 comparisons on 2,3.  Table of (answer of 1, ZZ, XX) for X1 or Z1
def ctx(w):  # w(z1)-> dict (zz,xx)->chance ; quantum computed below
    return w
def comp(t):
    v={z:(-1 if z==(1,1,1) else 1) for z in T3}; r={}
    for a,zz,xx in T3:
        # project: body1, ZZ, XX ; unnormalised amplitude list
        u=dict(v)
        if t: u={z:u[z]+(-1)**a*u[(1-z[0],)+z[1:]] for z in T3}; c=4
        else: u={z:(u[z] if z[0]==a else 0) for z in T3}; c=1
        u={z:(u[z] if z[1]^z[2]==zz else 0) for z in T3}
        u={z:u[z]+(-1)**xx*u[(z[0],1-z[1],1-z[2])] for z in T3}
        r[a,zz,xx]=F(sum(x*x for x in u.values()),8*c*4)
    return r
sh=lambda b:'-' if b else '+'
def report(name,X,Z):
    sil=all(sum(X[a,z,x] for a in B)==sum(Z[a,z,x] for a in B) for z in B for x in B)
    bad=[(sh(z),sh(x)) for z in B for x in B if sum(X[a,z,x] for a in B) and 0 in (X[0,z,x],X[1,z,x]) and 0 in (Z[0,z,x],Z[1,z,x])]
    rec=all(X[1,1,x]==0 for x in B); idle=all(Z[0,z,1]==0 for z in B)
    print(f"  {name}: silent {sil}, recoil readable beside ZZ {rec}, no contact when Z1=+ {idle}; body 1 exposed by (ZZ,XX) = {bad}; pair after contact shows",[(sh(z),sh(x)) for z in B for x in B if Z[1,z,x]])
print("4 body 1 beside the comparisons"); report("quantum",comp(1),comp(0))
# SW's 'no sum rule' world: XX reports (-1)^(Z1(Z2+Z3)); X1 as in quantum theory beside ZZ
Z={(a,z,x):F(1,4)*(x==(a&z)) for a,z,x in T3}
X={(a,z,x):(F(1,4)*(x==0) if z==0 else F(1,4)*(a==0)) for a,z,x in T3}
report("SW's even world",X,Z)
# a world with only the pair average missing: XX = + always
Z={(a,z,x):F(1,4)*(x==0) for a,z,x in T3}; X={(a,z,x):(F(1,4) if z==0 else F(1,2)*(a==0))*(x==0) for a,z,x in T3}
report("XX always + (no sum rule, no constant product)",X,Z)
