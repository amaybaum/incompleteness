# DA1 checks. numpy, scipy. Exact cases use whole numbers.
import numpy as np, itertools, math, time
from scipy.optimize import linprog
t0=time.time(); ok=True; B=(0,1); sg=lambda u:1-2*u
def say(t,c):
    global ok; ok&=bool(c); print(("ok   " if c else "FAIL ")+t)
# 1. World A: one rule for all cells. Blocks of three cells (u,v,w), the division moves on by one cell each tick.
#    u=S: v and w are swapped, whatever they are. u=Qy and v a half: asked once. Else nothing.
BL,S,Q0,Q1,R0,R1,X=range(7); F=lambda s,m:7+2*s+m; P=lambda s,m,x:11+4*s+2*m+x   # s: side
FR=np.zeros(19,bool); FR[7:11]=1; PR=np.zeros(19,bool); PR[11:19]=1
def tick(st,t):
    """st: array runs x cells (ring, a multiple of 3 cells). Vectorised."""
    n=st.shape[1]; new=st.copy(); primed=np.full((2,len(st)),-1)     # question reaching side s
    asks=[]
    for b in range(n//3):
        i,j,k=[(3*b+t+d)%n for d in range(3)]; u,v,w=st[:,i],st[:,j],st[:,k]
        sw=u==S; new[sw,j]=w[sw]; new[sw,k]=v[sw]
        q=(u==Q0)|(u==Q1); y=u-Q0
        f=q&FR[v]; p=q&PR[v]; asks.append((i,j,f,p,y))
        for s in B: h=f&((v-7)//2==s); primed[1-s][h]=y[h]
    for i,j,f,p,y in asks:
        v=st[:,j]
        m=(v-7)%2; side=(v-7)//2; same=np.where(side==1,primed[1],-1)  # both asked in one tick: side 1 takes the far question
        r=m^np.where(same>=0,same&y,0); new[f,i]=(R0+r)[f]; new[f,j]=X
        z=v-11; r=((z%4)//2)^((z%4)%2&y); new[p,i]=(R0+r)[p]; new[p,j]=X
    for s in B:
        for j in range(n):
            v=new[:,j]; h=FR[v]&((v-7)//2==s)&(primed[s]>=0); new[h,j]=P(s,(v[h]-7)%2,primed[s][h])
    return new
E={}
for x,y,m in itertools.product(B,B,B):
    for gap in range(0,4):      # B asks `gap` ticks after A (first cell of a block at that tick)
        st=np.zeros((1,18),int); st[0,0]=Q0+x; st[0,1]=F(0,m); o=9+gap; st[0,o]=Q0+y; st[0,o+1]=F(1,m)
        # keep B's question away from its half until its tick: phases before `gap` never start a block at cell o
        for t in range(gap+1): st=tick(st,t)
        a=st[0,0]-R0; b=st[0,o]-R0; E.setdefault((gap,x,y),[]).append(sg(a)*sg(b))
Sv=[int(np.mean(E[g,0,0])+np.mean(E[g,0,1])+np.mean(E[g,1,0])-np.mean(E[g,1,1])) for g in range(4)]
say(f"world A: S = {Sv} when B asks 0, 1, 2, 3 ticks after A",Sv==[4]*4)
# B's laboratory: 6 cells with ANY known contents, his half anywhere among them; A far away (own 6 cells)
labs=[]
for pos in range(6):
    for c in itertools.product(range(7),repeat=5): labs.append(c[:pos]+(-1,)+c[pos:])
labs=np.array(labs); T=6; rnd=np.random.default_rng(1).integers(1,2**61,size=(T+1,6,8),dtype=np.uint64)
def history(m,x,tau):
    lab=np.where(labs<0,F(1,m),labs); out=np.zeros(len(lab),np.uint64)
    for t in range(T):
        A=np.zeros((len(lab),3),int); A[:,0]=(Q0+x) if (tau==t and x is not None) else BL; A[:,1]=F(0,m)
        lab=two(lab,A,t)
        vis=np.minimum(lab,7)
        for c in range(6): out+=rnd[t+1,c,vis[:,c]]
    return out
def two(lab,A,t):
    """one tick of B's ring together with A's block (links join them)"""
    new=lab.copy(); asked=(A[0,0] in (Q0,Q1)); x=A[0,0]-Q0
    for b in range(2):
        i,j,k=[(3*b+t+d)%6 for d in range(3)]; u,v,w=lab[:,i],lab[:,j],lab[:,k]
        sw=u==S; new[sw,j]=w[sw]; new[sw,k]=v[sw]
        q=(u==Q0)|(u==Q1); y=u-Q0; f=q&FR[v]; p=q&PR[v]
        r=((v-7)%2)^((x&y) if asked else 0); new[f,i]=(R0+r)[f]; new[f,j]=X
        z=(v-11)%4; r=(z//2)^(z%2&y); new[p,i]=(R0+r)[p]; new[p,j]=X
    if asked:
        h=FR[new]; new[h]=P(1,(new[h]-7)%2,x)
    return new
def dist(x,tau):
    a,b=history(0,x,tau),history(1,x,tau); return np.minimum(a,b),np.maximum(a,b)
ref=dist(None,None); bad=0; n=0
for x in B:
    for tau in range(T):
        d=dist(x,tau); bad+=int((d[0]!=ref[0]).sum()+(d[1]!=ref[1]).sum()); n+=len(labs)
say(f"world A: whole history of every laboratory of 6 known cells is silent about A ({n} cases, all swaps included)",bad==0)
# 2. what the half lets out: tables of contacts (content -> rest, note)
def plans_max(f,n,depth):
    """largest number of contents that one plan can tell apart completely (greedy exact search on small sets)"""
    from functools import lru_cache
    @lru_cache(None)
    def best(C,d):   # can the set C be fully separated? C: tuple of (current content, original)
        if len(C)<=1: return True
        if d==0: return False
        for g in f:
            cl={}
            for h,o in C:
                r,nn=g[h]; cl.setdefault(nn,[]).append((r,o))
            if any(len({h for h,_ in c})<len(c) for c in cl.values()): continue
            if all(best(tuple(sorted(c)),d-1) for c in cl.values()): return True
        return False
    return best(tuple((h,h) for h in range(n)),depth)
def apart(f,size,h,g,depth):
    seen={(h,g)}; fr=[(h,g)]
    for _ in range(depth):
        nx=[]
        for a,b in fr:
            for c in f:
                (r,k),(s,l)=c[a],c[b]
                if k!=l: return True
                if (r,s) not in seen: seen.add((r,s)); nx.append((r,s))
        fr=nx
    return False
# contents 0..3 = (m,x); 4 = spent (world A), or 4,5 = spent with the digit c kept
A1=[tuple([(4,('b',(h>>1)^((h&1)&y))) for h in range(4)]+[(4,'X')]) for y in B]
keep=[tuple([(4+((h&1) if y==0 else (h>>1)),('b',(h>>1)^((h&1)&y))) for h in range(4)]+[(4,'X'),(5,'X')]) for y in B]
show=keep+[tuple([(h,'-') for h in range(4)]+[(4,0),(5,1)])]
inj=lambda f:all(len(set(c))==len(c) for c in f)
r=[(inj([c[:4] for c in f]),all(apart(f,len(f[0]),h,g,6) for h in range(4) for g in range(h)),plans_max(f,4,4)) for f in (A1,keep,show)]
print("     (one-to-one, each two live contents told apart, all read by one plan): lossy",r[0],"| rest kept but dead",r[1],"| rest kept and shown",r[2])
say("lossy half and half with a dead rest can't be read, a half whose rest can be shown can",r==[(False,True,False),(True,True,False),(True,True,True)])
rng=np.random.default_rng(3); cnt=yes=0
while cnt<400:   # random one-to-one contact tables on 5 contents, 2 notes, 2 contacts, no two contents dead to all
    f=[]
    for _ in range(2):
        s=rng.permutation(10)[:5]; f.append(tuple((int(z)//2,int(z)%2) for z in s))
    if all(apart(f,5,h,g,30) for h in range(5) for g in range(h)): cnt+=1; yes+=plans_max(f,5,12)
say("400 random one-to-one tables without dead contents: each is read completely by one plan",yes==400)
# 3. one digit: largest S when some readings are silent (4 contents = the two possible answers of B)
C=list(itertools.product(B,B)); one=[1]*4
def smax(silent):
    # S = 2 + 2(Pr1[c]-Pr0[c]); variables n0, n1
    c=np.array([u^v for u,v in C],float); A=[];b=[]
    A+= [one+[0]*4,[0]*4+one]; b+=[1,1]
    for g in silent: A.append(list(g)+[-z for z in g]); b.append(0)
    z=linprog(np.concatenate([c,-c]),A_eq=np.array(A,float),b_eq=b,bounds=[(0,1)]*8,method="highs"); return 2-2*z.fun
b0=[u for u,v in C]; b1=[v for u,v in C]; cc=[.45+.1*(u^v) for u,v in C]
print("     largest S: both single questions silent",round(smax([b0,b1]),6),"| also a bad reading of 'would the answers differ' (0.45 / 0.55)",round(smax([b0,b1,cc]),6))
say("one digit decides: 4 without, 2 with even a bad reading of it",abs(smax([b0,b1])-4)<1e-9 and abs(smax([b0,b1,cc])-2)<1e-9)
three=max(smax([[b0[i] for i in range(4)],b1]+[[1 if i==j else 0 for i in range(4)]]) for j in range(4))
say("if one of the four contents never occurs in either case, S stays 2: the half needs four live contents",three<2+1e-9)
# 4. World C: one-to-one, nothing dead; the rest goes through the link to A's spent half e. Fair e: silent. Known e: message to A
def ask(m,x,e,y): r=(x if y==0 else m); return (m^(x&y),e,e^r)   # note b, B's rest, A's cell
okc=all(len({ask(m,x,e,y) for m,x,e in itertools.product(B,B,B)})==8 for y in B)
Bv=lambda x,es:sorted(ask(m,x,e,y)[:2] for m in B for e in es)
silB=all(sorted(ask(m,0,e,y)[:2] for m in B for e in B)==sorted(ask(m,1,e,y)[:2] for m in B for e in B) for y in B)
silA=all(sorted(ask(m,x,e,y)[2] for e in B)==[0,1] for m in B for x in B for y in B)
known=[sum(ask(m,x,0,y)[2] for m in B for x in B)/4 for y in B]
say(f"world C: one-to-one {okc}, silent for A and B with a fair cell; with a known cell A sees a change with chance {known} (never without B's question)",okc and silA and silB and known==[.5,.5])
# 5. geometry: each cell between the asks is either noticed beyond its reach, or readable beyond A's reach
def split(norm,dim,b,t,s,R,box):
    pts=[np.array(p) for p in itertools.product(range(-box,box+1),repeat=dim)]; Pp=np.array(pts); b=np.array(b)
    nA=norm(Pp); nB=t+norm(Pp-b); meet=np.maximum(nA,nB); M=[];und=0
    for X in itertools.product(range(-R,R+1),repeat=dim):
        X=np.array(X)
        if not (s+norm(Pp-X)>meet+1e-9).any(): M.append(X)
    late=[X for X in M if norm(X[None])[0]<=s+1e-9]              # neither: rides on A's first news
    keep=[X for X in M if norm(X[None])[0]>s+1e-9]
    arr=np.max([s+norm(Pp-X) for X in keep],axis=0); arr=np.maximum(arr,nB)
    return len(M),len(late),bool((arr<nA-1e-9).any())
l1=lambda v:np.abs(v).sum(-1).astype(float); l2=lambda v:np.sqrt((v**2).sum(-1).astype(float))
res={}
for name,norm,dim,b,t,s,R,box in [("line",l1,1,(8,),4,3,14,40),("line",l1,1,(8,),4,1,14,40),("plane, round news",l2,2,(8,0),4,3,9,40),("plane, round news",l2,2,(8,0),4,1,9,40),
        ("plane, lattice news",l1,2,(8,0),4,3,11,40),("plane, lattice news",l1,2,(5,5),4,3,11,40),("plane, lattice news",l1,2,(5,5),4,1,11,40),("space, round news",l2,3,(6,0,0),3,2,5,12)]:
    g=split(norm,dim,b,t,s,R,box); res[name,b,t,s]=g
    print(f"     {name}: B at {b} asks at {t}, slice {s}: cells to read {g[0]-g[1]}, undecided (on A's first news) {g[1]}, all read notes meet beyond A's news: {g[2]}")
say("round news in plane and space: no undecided cell; notes can be collected",all(v[1]==0 and v[2] for k,v in res.items() if "round" in k))
say("line: one undecided cell (on A's first news); the rest can be collected",all(v[1]==1 and v[2] for k,v in res.items() if k[0]=="line"))
say("diamond-shaped lattice news: one or two undecided cells, and the notes can't all be collected in one place in 2 of 3 cases",[res[k][1:] for k in res if "lattice" in k[0]]==[(1,False),(2,True),(2,False)])
# 6. quantum theory: singlet, B's questions Z,X; A's half thrown away and replaced after her answer
Z=np.diag([1.,-1]);Xm=np.array([[0,1.],[1,0]]);I=np.eye(2); psi=np.array([1,0,0,1])/2**.5; rho=np.outer(psi,psi)
Ax=[(Z+Xm)/2**.5,(Z-Xm)/2**.5]; By=[Z,Xm]; Eq=np.zeros((2,2)); tr=0
red=[]
for x in B:
    tot=np.zeros((2,2))
    for a in B:
        Pa=(I+sg(a)*Ax[x])/2; k=np.kron(Pa,I)@rho @ np.kron(Pa,I); rb=k.reshape(2,2,2,2).trace(axis1=0,axis2=2); tot+=rb
        new=np.kron(np.diag([1.,0]),rb)
        for y in B: Eq[x,y]+=sg(a)*np.trace(new @ np.kron(I,By[y]))
    red.append(tot)
Sq=Eq[0,0]+Eq[0,1]+Eq[1,0]-Eq[1,1]
# best joint note of both questions: four outcomes (I + l(+-Z +-X))/4, allowed up to l = 1/sqrt2
lam=max(l for l in np.linspace(0,1,100001) if 1-l*2**.5>=-1e-9)
say(f"quantum: all but B's half replaced, S = {Sq:.4f}; B's half alone doesn't show x; joint note of both questions has quality {lam:.4f}, so S = {lam*Sq:.4f}",abs(Sq-8**.5)<1e-9 and np.allclose(*red) and abs(lam*Sq-2)<1e-3)
# 7. numbers
h=lambda q:-q*math.log2(q)-(1-q)*math.log2(1-q) if 0<q<1 else 0
for Sx in (2.1,2.5,8**.5,3,4): print(f"     S={Sx:.3f}: digit 'differ' moves by {(Sx-2)/2:.3f}; hidden link to x at least {1-h((4-Sx)/4):.4f} bit per use")
say("hidden link at 2.83 is 0.128 bit",abs(1-h((4-8**.5)/4)-0.128)<5e-4)
print(f"time {time.time()-t0:.0f} s"); print("all as expected" if ok else "NOT AS EXPECTED")
