"""Independent check (raw rule, full 3-D grids, numpy). Run: python3 check.py   (< 60 s)"""
import numpy as np, itertools, subprocess, os
rng=np.random.default_rng(32); ok=[]
def say(n,b): ok.append(bool(b)); print(('ok   ' if b else 'FAIL ')+n)
def nbsum(c): return sum(np.roll(c,s,ax) for ax in(0,1,2) for s in(1,-1))
def F(c,add,q=2): m=nbsum(c); return m%q if add else ((m+1)//3)%q
def run(p,c,T,add=False,q=2):
    H=[p,c]
    for _ in range(T): H.append((F(H[-1],add,q)-H[-2])%q)
    return H                                   # H[n] = slice of tick n-1
# ---- 1. small rows, every law of type (H), arbitrary decoder, by brute force on real 3-D grids (quiet elsewhere)
def rows(n,S,T,add,q=2):
    nonc=full=0; O=T+1; laws=itertools.product([(a,v) for a in(0,1) for v in range(q)],repeat=n-1)
    for law in laws:
        law=list(law); law.insert(S,None); fr=list(itertools.product(range(q),repeat=n+1))
        P=np.zeros((len(fr),n),int); C=P.copy()
        for k,f in enumerate(fr):
            f=list(f); P[k,S],C[k,S]=f[0],f[1]; j=2
            for i in range(n):
                if i!=S:
                    if law[i][0]: C[k,i]=law[i][1];P[k,i]=f[j]
                    else: P[k,i]=law[i][1];C[k,i]=f[j]
                    j+=1
        # closed row: a cell beside the row has one neighbour in it, so it never toggles (q=2, rounded); additive uses the abstract row
        for t in range(T):
            m=np.zeros_like(C); m[:,1:]+=C[:,:-1]; m[:,:-1]+=C[:,1:]
            P,C=C,((m%q if add else (m+1)//3)-P)%q
            st=[f[0]*2+f[1] for f in fr]
            def det(part):
                d={}
                for k in range(len(fr)): d.setdefault(tuple(P[k,part])+tuple(C[k,part]),set()).add(st[k])
                good=[]
                for nm,g in(('p',lambda s:s>>1),('c',lambda s:s&1),('p+c',lambda s:(s>>1)^(s&1))):
                    if all(len({g(s) for s in v})==1 for v in d.values()): good.append(nm)
                return good
            for r in range(1,2**n-1):
                A=[i for i in range(n) if r>>i&1];B=[i for i in range(n) if not r>>i&1]; a,b=det(A),det(B)
                if any(x!=y for x in a for y in b): nonc+=1
                if len(a)==3 and len(b)==3: full+=1
    return nonc,full
say('row of 3, S at the end, ticks 1..12: rounded 96 non-commuting pairs, additive 0', rows(3,0,12,False)==(96,0) and rows(3,0,12,True)==(0,0))
say('row of 4, S second, ticks 1..12: rounded 112, additive 0', rows(4,1,12,False)==(112,0) and rows(4,1,12,True)==(0,0))
# ---- 2. the smallest one-tick example in full Z^3 under (H) everywhere: one excited known slot
def grid(N): return np.indices((N,)*3)-N//2
def smallest(add,exc=True):
    N=7;x,y,z=grid(N);o=N//2;good=True
    for s in range(4):
        for cy in(0,1):
            p=rng.integers(0,2,(N,)*3);c=np.zeros((N,)*3,int)      # every cell: newer slot known (0), older random
            c[o+2,o,o]=int(exc); p[o+1,o,o]=0;c[o+1,o,o]=cy         # except y: older known, newer random
            p[o,o,o],c[o,o,o]=s>>1,s&1
            H=run(p,c,1,add)
            good&= H[2][o,o,o]==(s>>1) and H[1][o,o,o]==(s&1) and H[2][o+1,o,o]==(s&1)
    return good
say('one tick, one excitation: S holds (c,p), pointer holds c; additive rule and no-excitation both fail', smallest(False) and not smallest(True) and not smallest(False,False))
# ---- 3. six cells in a row, complete state in two disjoint pairs at tick 2, all 2^5 random fillings
def six(add):
    good=True
    for s in range(4):
        for r in itertools.product((0,1),repeat=5):
            N=13;o=5;p=np.zeros((N,)*3,int);c=p.copy();at=lambda k:(o+k,6,6)
            p[at(-2)],c[at(-2)]=1,r[0]; p[at(-1)],c[at(-1)]=r[1],0; p[at(0)],c[at(0)]=s>>1,s&1
            p[at(1)],c[at(1)]=0,r[2]; p[at(2)],c[at(2)]=r[3],1; p[at(3)],c[at(3)]=1,r[4]
            H=run(p,c,2,add); u,v=H[2],H[3]                      # older, newer slice of tick 2
            good&= u[at(1)]==(s&1) and u[at(0)]==s>>1 and v[at(2)]!=(s&1) and v[at(-1)]==s>>1
    return good
say('six cells, tick 2: {0,1} and {-1,2} both hold (p,c); additive fails', six(False) and not six(True))
# ---- 4. the rail law of the Lean theorem, all free slots random, whole grid
def rail(x,y,z): return ((x>=1)&(((x%4==1)&(y==1)&(z==0))|((x%4==2)&(y==0)&(z==1))|((x%4==3)&(y==-1)&(z==0))|((x%4==0)&(y==0)&(z==-1)))).astype(int)
def railrun(add,T=12,cut=None,reps=40):
    N=2*T+7;x,y,z=grid(N);o=N//2;e=(x+y+z)%2==0;R=x>=1;v=np.where(R,rail(x,y,z),rail(-x,y,z))
    if cut: v[x==cut]=0
    for k in range(reps):
        s=k%4;u1,u2=rng.integers(0,2,(2,)+(N,)*3)
        newknown=np.where(R,e,~e); p=np.where(newknown,u1,v);c=np.where(newknown,v,u2);p[o,o,o],c[o,o,o]=s>>1,s&1
        H=run(p,c,T,add)
        for t in range(2,T+1):
            if not(H[t][o+t-1,o,o]==H[t+1][o+t,o,o]==(s&1) and H[t][o-t+2,o,o]==H[t+1][o-t+1,o,o]==s>>1): return False
    return True
say('rail law, ticks 2..12, 40 random fillings: complete state in two disjoint pairs', railrun(False))
say('failing controls: additive rule; one rail layer removed', not railrun(True) and not railrun(False,cut=3))
# ---- 5. fan-out under (H): three-valued simulation (valid for every noise), known half space x>=1, noise x<=0
DEV=[(1,-2,0),(1,1,0),(2,1,-1),(4,-1,-1),(4,-1,0),(5,-2,-2),(5,1,2),(6,-1,0),(6,1,-2),(6,2,-2)]
def tern(T,bit,H=16,X=12):
    lo=[np.zeros((X+2,2*H+1,2*H+1),int) for _ in(0,1)];hi=[a.copy() for a in lo]
    for a in hi: a[0]=1
    for d in DEV: s=0 if sum(d)%2 else 1; lo[s][d[0],d[1]+H,d[2]+H]=hi[s][d[0],d[1]+H,d[2]+H]=1
    lo[1][0,H,H]=hi[1][0,H,H]=bit; out=[]
    for t in range(T):
        L,U=nbsum(lo[1]),nbsum(hi[1]); f1=(L>=2)&(U<=4);k=(U<=1)|(L>=5)|f1;k&=lo[0]==hi[0]; w=lo[0]^f1
        nl=np.where(k,w,0);nh=np.where(k,w,1)
        nl[0]=0;nh[0]=1;nl[-1]=0;nh[-1]=1;nl[:,0]=0;nh[:,0]=1;nl[:,-1]=0;nh[:,-1]=1;nl[:,:,0]=0;nh[:,:,0]=1;nl[:,:,-1]=0;nh[:,:,-1]=1   # walls: unknown
        lo,hi=[lo[1],nl],[hi[1],nh]; out.append((nl,nh))
    return out
a,b=tern(18,0),tern(18,1); n=[0]+[int(((x[0]==x[1])&(y[0]==y[1])&(x[0]!=y[0])).sum()) for x,y in zip(a,b)]
print('     cells holding c (newer slot) by tick:',n)
def both_device(T=11,reps=48):     # the same device mirrored for p, one tick later: raw simulation with random noise
    N=2*T+13;o=N//2;x,y,z=grid(N);e=(x+y+z)%2==0;R=x>=1;d0=np.zeros((N,)*3,int);d1=d0.copy()
    for d in DEV: (d0 if sum(d)%2 else d1)[tuple(o+np.array(d))]=1
    m0,m1=d0[::-1],d1[::-1]                                    # slices of tick 0 (odd cells) and tick 1 (even cells) wanted at x<=-1
    pm=(m1^F(m0,False))                                        # older slot that gives them (plane x=0 quiet)
    Z=[];S=[]
    for k in range(reps):
        s=k%4;u1,u2=rng.integers(0,2,(2,)+(N,)*3);nk=np.where(R,e,~e)
        p=np.where(nk,u1,np.where(R,d0,pm));c=np.where(nk,np.where(R,d1,m0),u2);p[o,o,o],c[o,o,o]=s>>1,s&1
        H=run(p,c,T);Z.append(np.stack(H[-2:]));S.append(s)
    Z=np.array(Z);S=np.array(S);g=lambda f:int((((Z^f[:,None,None,None,None])==(Z^f[:,None,None,None,None])[0]).all(0)).sum())
    return g(S&1),g(S>>1)
r=both_device(); print('     tick 11, both slots: cells with c, cells with p:',r)
say('fan-out: at tick 11 at least %d cells hold c and %d hold p, on different sides'%(n[11]+n[10],n[10]+n[9]), r[0]>=n[11]+n[10] and r[1]>=n[10]+n[9] and n[10]+n[9]>=2)
# ---- 6. noise: random box stays in its box (rounded), leaves it (additive); one parity world random stays random and the other stays known
def leak(add):
    N=25;o=N//2;D=np.zeros((N,)*3,bool)
    for k in range(12):
        p=np.zeros((N,)*3,int);c=p.copy();s=(slice(o-2,o+2),)*3;p[s]=rng.integers(0,2,(4,)*3);c[s]=rng.integers(0,2,(4,)*3)
        for h in run(p,c,30,add): D|=h>0
    D[s]=False;return D.any()
say('random 4^3 box in quiet surroundings: nothing outside in 30 ticks (rounded), leaks (additive)', not leak(False) and leak(True))
# ---- 7. q=3, one tick in Z^3 under (H): S holds everything, a pointer holds [c>=1]
g=True
for s in range(9):
    for cy in range(3):
        N=7;o=3;p=rng.integers(0,3,(N,)*3);c=np.zeros((N,)*3,int);c[o+2,o,o]=1;c[o-1,o,o]=2;p[o+1,o,o]=0;c[o+1,o,o]=cy;p[o,o,o],c[o,o,o]=s//3,s%3
        H=run(p,c,1,False,3);g&= H[2][o,o,o]==(1-s//3)%3 and H[1][o,o,o]==s%3 and H[2][o+1,o,o]==int(s%3>=1)
say('q=3: complete state in S and the bit [c>=1] in a disjoint pointer at tick 1',g)
# ---- 8. q=3 on an abstract path of five cells (not closed in Z^3): two different lines in disjoint parts under (H), tick 3
def path3(add):
    law=[(1,0),(0,1),None,(1,2),(0,0)];d=[{},{}]
    for f in itertools.product(range(3),repeat=6):
        P=[0]*7;C=[0]*7;j=2;P[3],C[3]=f[0],f[1]
        for i in range(5):
            if i!=2:
                (C if law[i][0] else P)[i+1]=law[i][1];(P if law[i][0] else C)[i+1]=f[j];j+=1
        for _ in range(3):
            n=[0]+[((C[i-1]+C[i+1] if add else (C[i-1]+C[i+1]+1)//3)-P[i])%3 for i in range(1,6)]+[0];P,C=C,n
        for k,part in enumerate(((1,2),(3,4,5))): d[k].setdefault(tuple((P[i],C[i]) for i in part),set()).add(f[:2])
    L={'p':(1,0),'c':(0,1),'p+c':(1,1),'p+2c':(1,2)}
    return [[n for n,(a,b) in L.items() if all(len({(a*x+b*y)%3 for x,y in v})==1 for v in e.values())] for e in d]
r,ra=path3(False),path3(True); print('     q=3 path, lines fixed by {0,1} and {2,3,4}: rounded',r,' additive',ra)
nc=lambda r:any(x!=y for x in r[0] for y in r[1])
say('q=3 path of five: non-commuting lines in disjoint parts (rounded), not in the additive rule',nc(r) and not nc(ra))
print('all as expected' if all(ok) else 'NOT AS EXPECTED')
