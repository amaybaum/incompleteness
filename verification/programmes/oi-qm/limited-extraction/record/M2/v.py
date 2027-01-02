import itertools,sys,random
sys.setrecursionlimit(100000)
def t6(types,R,Dn,marks=1):
    # state (p,q,h,m) ; types[wall][m] in {0,1}
    M=Dn+3
    def rule(s):                      # outside near box only one wall can matter
        p,q,h,m=s
        if h=='B': return (p+1,q,h,m)
        if h=='C': return (p,q+1,h,m)
        if p==R: return (p,q,'B',m) if types[0][m]==0 else (p,q-1,'B',m)
        if q==R: return (p,q,'C',m) if types[1][m]==0 else (p-1,q,'C',m)
        return (p-1,q-1,h,m)
    near=lambda s:s[0]<=Dn and s[1]<=Dn
    P=range(R,M+2)
    allst=[(p,q,h,m) for p in P for q in P for h in 'ABC' for m in range(marks)]
    fixed=[rule(s) for s in allst if not near(s)]
    assert len(set(fixed))==len(fixed)
    used=set(fixed); src=[s for s in allst if near(s)]
    tg=[s for s in allst if s not in used and s[0]<=Dn+1 and s[1]<=Dn+1]; T=set(tg)
    def suc(s):
        p,q,h,m=s
        for u in itertools.product((0,1),repeat=3):
            for h2 in 'ABC':
                if {h,h2}=={'B','C'}: continue
                for m2 in range(marks):
                    x=(p+u[1]-u[0],q+u[2]-u[0],h2,m2)
                    if x in T: yield x
    mt={}
    def aug(s,seen):
        for x in suc(s):
            if x in seen: continue
            seen.add(x)
            if x not in mt or aug(mt[x],seen): mt[x]=s; return True
        return False
    ok=sum(aug(s,set()) for s in src)
    return len(src),len(tg),ok, ok==len(src)==len(tg)
print("T6 (near states, targets, matched, perfect)")
for ty in itertools.product((0,1),repeat=2):
    print("types AB,AC",ty,[t6([[ty[0]],[ty[1]]],2,Dn) for Dn in (2,3,5,7)])
print("token mark, both walls (0,+) by mark (mirror symmetric):",[t6([[0,1],[0,1]],2,Dn,2) for Dn in (3,5)])
print("token mark, both walls (0,0) by mark:",[t6([[0,0],[0,0]],2,Dn,2) for Dn in (3,5)])
# T7
def step(x,i,S,ctrl=False):
    N=len(x); x=list(x)
    if i+1<N and (x[i+1]-x[i]==1 or x[i+1]-x[i]==S+1): return tuple(x),i+1
    f=i
    while f>0 and x[f]-x[f-1]<=S: f-=1
    last= i+1==N or x[i+1]-x[i]>S
    if last and x[i]-x[f]==S:
        if not ctrl:
            for k in range(f,i+1): x[k]+=1
        return tuple(x),f
    x[i]+=1; return tuple(x),i
def ok(x,S):
    f=0
    for k in range(1,len(x)):
        if x[k]-x[k-1]>S: f=k
        elif x[k]-x[f]>S: return False
    return True
print("T7 every state in a window")
for S,N,W in ((2,3,11),(2,4,13),(3,4,13),(3,5,14)):
    st=[(x,i) for x in itertools.combinations(range(W),N) if ok(x,S) for i in range(N)]
    im=[step(x,i,S) for x,i in st]; leg=all(ok(x,S) for x,i in im); s=set(im)
    inn=[z for z in st if z[0][0]>=1]           # preimages lie at most one cell lower
    miss=sum(z not in s for z in inn if z[0][-1]<=W-1)
    e=im[:]; e[0]=e[-1]
    inv=all(sum(b[0])+b[1]-sum(a[0])-a[1]==1 for a,b in zip(st,im))
    print("S",S,"N",N,"states",len(st),"legal kept",leg,"one-to-one",len(s)==len(st),"unreached",miss,"sum x+index-t constant",inv,"| control",len(set(e))==len(e))
S=7; random.seed(1); tot=tk=0; worst=0
for N in range(2,9):
    shapes=[(0,)+c for c in itertools.combinations(range(1,S+1),N-1)]
    for sh in shapes:
        x=(-S-3,)+sh; i=0
        for T in range(3*N*(S+2)): x,i=step(x,i,S)
        tot+=1; tk+= i>0 and x[0]==-S-1-0 and x[1]-x[0]>S+1
print("S=7, all",tot,"cold rest shapes, N=2..8: push taken up",tk)
for N in (2,5,8):
    for ctrl in (False,True):
        x=tuple(range(N-1))+(S,);i=0;c0=sum(x);w=0;mx=0
        for T in range(1,10001):
            x,i=step(x,i,S,ctrl); w=max(w,abs(sum(x)-c0-T)/N); mx=max(mx,x[-1]-x[0])
        print("N",N,"control(no group move)" if ctrl else "rule","worst centre error over 10000 steps",w,"span max",mx)
# strange: moving group hits resting group
x=(0,2,5)+(20,21,24,27);i=0
for T in range(400): x,i=step(x,i,S)
print("group hits group:",x,"holder",i)
