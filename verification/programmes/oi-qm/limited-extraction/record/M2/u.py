import sys,itertools
sys.setrecursionlimit(10000)
def body(L,d,r,t):          # free moving pair; d = x1-x0
    if t==2: return (d,r+1,2) if r<L else (d,r,1)
    return (d+1,r-1,1) if r>1 else (d+1,r,2)
def succ(L,dm,s):           # allowed one-step changes near the contact
    d,r,t=s; out=[]
    for u in itertools.product((0,1),repeat=3):
        for t2 in (t-1,t,t+1):
            if t2 not in(0,1,2): continue
            D=d+u[1]-u[0]; R=r+u[2]-u[1]
            if D>=dm and 1<=R<=L: out.append((D,R,t2))
    return out
def match(L,dm,Dn,drop=None,loose_rest=False):
    # far rule fixed for d>Dn; near states free
    M=Dn+3
    legal=[(d,r,t) for d in range(dm,M+1) for r in range(1,L+1) for t in (0,1,2)]
    fixed={}
    for s in legal+[(M+1,r,0) for r in range(1,L+1)]:
        if s[0]>Dn: fixed[s]=(s[0]-1,s[1],0) if s[2]==0 else body(L,*s)
    used=set(fixed.values()); near=[s for s in legal if s[0]<=Dn and s!=drop]
    # all legal target states with d<=M that must be reached
    tg=[s for s in legal if s not in used and s[0]<=Dn+1]
    adj={s:[x for x in succ(L,dm,s) if x in set(tg) and (not loose_rest or s[2]==0 or (x[2]!=0))] for s in near}
    # order: prefer free motion
    for s in near:
        nat=(s[0]-1,s[1],0) if s[2]==0 else body(L,*s)
        adj[s].sort(key=lambda x:x!=nat)
    mt={}
    def aug(s,seen):
        for x in adj[s]:
            if x in seen: continue
            seen.add(x)
            if x not in mt or aug(mt[x],seen): mt[x]=s; return True
        return False
    ok=sum(aug(s,set()) for s in near)
    return ok==len(near)==len(tg), len(near),len(tg),ok,{s:x for x,s in mt.items()}
for L in (2,3,4):
    for dm in (L+1,):
        for Dn in range(dm,dm+4):
            r=match(L,dm,Dn); print("T4 L",L,"dmin",dm,"near d<=",Dn,r[:4])
            if r[0]: break
        c=match(L,dm,Dn,drop=(dm,1,0)); print("   control, one state deleted:",c[:4])
        if not r[0]: continue
        near=r[4]
        def step(s): 
            if s in near: return near[s]
            return (s[0]-1,s[1],0) if s[2]==0 else body(L,*s)
        nat=lambda s:(s[0]-1,s[1],0) if s[2]==0 else body(L,*s)
        ch={s:x for s,x in near.items() if x!=nat(s)}
        print("   changed entries:",ch)
        # one-to-one on a box
        box=[(d,a,t) for d in range(dm,60) for a in range(1,L+1) for t in (0,1,2)]
        im=[step(s) for s in box]; print("   one-to-one on box:",len(set(im))==len(im), "all d<=50 reached:",all(s in set(im) for s in box if s[0]<=50))
        k=next(iter(near)); bad=[im[1] if s==box[0] else step(s) for s in box]; print("   control one entry changed:",len(set(bad))==len(bad))
        worst=0;tak=0;n=0
        for d0 in range(dm+5,dm+5+2*L):
            for a in range(1,L+1):
                s=(d0,a,0);x=[-d0,0,a];n+=1;hit=None;X=None
                for T in range(10000):
                    q=step(s)
                    # recover moves: total displacement from d,r and direction constraints
                    dd=q[0]-s[0];dr=q[1]-s[1]
                    if s[2]==0 and s not in near: u=(1,0,0)
                    elif s not in near: u=(0,dd,dr+dd)
                    else:
                        c=[v for v in itertools.product((0,1),repeat=3) if v[1]-v[0]==dd and v[2]-v[1]==dr]
                        u=min(c,key=lambda v:(abs(sum(v)-1)))
                    x=[x[i]+u[i] for i in range(3)]; s=q
                    if hit is None and s[2]!=0: hit=T;X=x[1]+x[2]
                    if hit is not None: worst=max(worst,abs(x[1]+x[2]-X-(T-hit)))
                tak+= s[2]!=0 and s[0]>1000
        print("   pushes taken up",tak,"of",n,"; worst |2*centre - momentum*time| after hit",worst)
# T5
import functools
L=2
for L in (2,3):
    S=[(a,b,t) for a in range(1,L+1) for b in range(1,L+1) for t in (1,2,3)]
    def suc(s):
        a,b,t=s;o=[]
        for u in itertools.product((0,1),repeat=3):
            A=a+u[1]-u[0];B=b+u[2]-u[1]
            if 1<=A<=L and 1<=B<=L:
                for t2 in (t-1,t,t+1):
                    if 1<=t2<=3: o.append(((A,B,t2),sum(u)-1))
        o.sort(key=lambda z:abs(z[1])); return o
    left=set(S); sol=[]; cnt=[0]
    def go():
        if not left: return True
        s0=min(left)
        def ext(s,w,path):
            cnt[0]+=1
            if cnt[0]>400000: return False
            for x,dw in suc(s):
                if x==s0 and w+dw==0:
                    sol.append(path+[(s,x,dw)])
                    if go(): return True
                    sol.pop()
                if x in left and abs(w+dw)<=3:
                    left.discard(x)
                    if ext(x,w+dw,path+[(s,x,dw)]): return True
                    left.add(x)
            return False
        left.discard(s0)
        if ext(s0,0,[]): return True
        left.add(s0); return False
    print("T5 chain of 3, L",L,"found",go(),"nodes",cnt[0],"cycle lengths",[len(c) for c in sol])
    if L==2: print(sol)
