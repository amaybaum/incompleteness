# q-ary second-order laws on the cubic lattice and the 6-regular tree; exact counting
import itertools, sys
from fractions import Fraction as F
from collections import defaultdict
E3=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
add=lambda a,b:tuple(i+j for i,j in zip(a,b))
cube=lambda s:[add(s,e) for e in E3]
def tree(s):  # word without backtracking; first step 0..5, later 0..4
    if s==():return [(i,) for i in range(6)]
    return [s[:-1]]+[s+(i,) for i in range(5)]
G={'add':lambda s:s,'round':lambda s:(s+1)//3}
def ev(law,q,nb,now,bef,s,t,memo):
    if t==0:return now[s]
    if t==-1:return bef[s]
    k=(s,t)
    if k not in memo:
        memo[k]=(G[law](sum(ev(law,q,nb,now,bef,r,t-1,memo) for r in nb(s)))-ev(law,q,nb,now,bef,s,t-2,memo))%q
    return memo[k]
def ball(nb,o,r):
    S={o};
    for _ in range(r): S|={k for s in S for k in nb(s)}
    return S
def cells(law,q,nb,now,bef,R,T):
    m={};return tuple((ev(law,q,nb,now,bef,s,T,m),ev(law,q,nb,now,bef,s,T-1,m)) for s in R)
def chance(tab,what):
    # best chance of naming what(x,p), x,p uniform
    tot=0;w=0
    for d in tab.values():
        c=defaultdict(int)
        for r,k in d.items(): c[what(r)]+=k
        tot+=sum(d.values()); w+=max(c.values())
    return F(w,tot)
W={'x':lambda r:r[0],'p':lambda r:r[1],'both':lambda r:r}
# 1. everything within distance 3 known
import random
random.seed(1)
def part1():
    o=(0,0,0)
    for q in (2,3,5,8):
        for law in ('add','round'):
            ok=0
            for trial in range(5):
                B=ball(cube,o,3)
                now={s:random.randrange(q) for s in B};bef={s:random.randrange(q) for s in B}
                regs=[[e] for e in E3[:2]] if law=='add' else [E3[0::2],E3[1::2]]
                if law=='round':
                    # offsets: digit sums of the five other neighbours, plus 1, get residues 0,1,2 in each triple
                    for i,m in enumerate(E3):
                        c=i//2; far=add(m,m)
                        ks=[k for k in cube(m) if k!=o]
                        for k in ks: now[k]=0
                    for i,m in enumerate(E3):
                        c=(i//2)  # residue of sum
                        far=add(m,m)
                        if q>2: now[far]=c
                        else:   now[far]=1   # q=2: sum 1 already separates 0 and 1
                    for i,m in enumerate(E3):
                        for k in cube(m):
                            if k==o: continue
                            want=0
                            if k==add(m,m): want=(i//2) if q>2 else 1
                            g=G[law](sum(now[j] for j in cube(k)))
                            bef[k]=(g-want)%q
                good=True
                for R in regs:
                    seen={}
                    for x in range(q):
                        for p in range(q):
                            now[o]=x;bef[o]=p
                            c=cells(law,q,cube,now,bef,R,2)
                            good&= c not in seen; seen[c]=(x,p)
                ok+=good
            print('full knowledge T=2',law,'q',q,'both readable in two disjoint regions:',ok,'of 5')
    
# 2. no outside cell known in both; q=2
def run(nb,o,Mx,Mp,law,Rs,Reads,name):
    B=ball(nb,o,4 if nb is cube and law=="add" else 3); now={s:0 for s in B};bef={s:0 for s in B}
    A=set(Mx)
    for m in Mx: A|={k for k in nb(m) if k!=o}
    # A cells: the digit of family A known, the other uniform. all others: the B digit known, the A digit uniform.
    col={s:0 for s in B}
    fr=[o];seen={o}
    while fr:
        s=fr.pop(0)
        for k in nb(s):
            if k in B and k not in seen: seen.add(k);col[k]=1-col[s];fr.append(k)
    for m in Mx:     # exactly one 1 among the five other neighbours
        far=[k for k in nb(m) if k!=o and all(k not in nb(z) for z in list(Mx)+list(Mp) if z!=m)][0]
        now[far]=1
    now[Mp[0]]=1; now[Mp[2]]=1    # two ones: blocks the two unknown digits
    # choose the digit before of the B-known second neighbours so that they carry the wanted value at time 1
    for m in Mp:
        ks=[k for k in nb(m) if k!=o]
        free=[k for k in ks if k not in A]
        for k in free:
            want=0
            if len(free)==5 and k==free[-1]: want=1   # all five known: one 1
            bef[k]=(G['round'](sum(now[j] for j in nb(k) if j not in A))-want)%2
    unk=[]
    for s in B:
        # family A digit: even site 'now', odd site 'before'
        dA=(now if col[s]==0 else bef); dB=(bef if col[s]==0 else now)
        if s==o: continue
        unk.append((dB,s) if s in A else (dA,s))
    if law=='add':   # whole content of each region, exact linear algebra mod 2
        T=2;base={}
        for d,s in unk: d[s]=0
        allR=[s for R in Rs for s in R]
        def vec():
            c=cells(law,2,nb,now,bef,allR,T);return [v for z in c for v in z]
        now[o]=bef[o]=0;b0=vec()
        def resp(d,s): d[s]^=1;v=vec();d[s]^=1;return [a^b for a,b in zip(v,b0)]
        rx=resp(now,o);rp=resp(bef,o);U=[resp(d,s) for d,s in unk]
        out=[];pos=0
        for R in Rs:
            idx=range(pos,pos+2*len(R));pos+=2*len(R)
            # each content digit as a row: unknown part, then (x,p) part; eliminate the unknowns
            rows=[(sum(U[a][t]<<a for a in range(len(U))),rx[t]|rp[t]<<1) for t in idx]
            piv=[];left=set()
            for u,r in rows:
                for pu,pr in piv:
                    if u^pu<u: u^=pu;r^=pr
                if u: piv.append((u,r));piv.sort(reverse=True)
                elif r: left.add(r)
            out.append(sorted({1:'x',2:'p',3:'x+p'}[r] for r in left))
        print(name,law,'whole region content fixes:',out);return
    m0={}
    def look(Rd):
        m={};return tuple(ev(law,2,nb,now,bef,s,t,m) for s,t in Rd)
    allRd=[z for Rd in Reads for z in Rd]
    felt=[]
    for d,s in unk:
        for _ in range(40):
            for dd,ss in unk: dd[ss]=random.randrange(2)
            now[o]=random.randrange(2);bef[o]=random.randrange(2)
            a=look(allRd);d[s]^=1;b=look(allRd);d[s]^=1
            if a!=b: felt.append((d,s));break
    assert len(felt)<=13,len(felt)
    tabs=[defaultdict(lambda:defaultdict(int)) for _ in Rs]
    both=0
    for i in range(2**len(felt)):
        for j,(d,s) in enumerate(felt): d[s]=(i>>j)&1
        for x in (0,1):
            for p in (0,1):
                now[o]=x;bef[o]=p
                for t,Rd in zip(tabs,Reads): t[look(Rd)][(x,p)]+=1
    print(name,law,'felt unknown digits',len(felt),'all cases',[{w:str(chance(t,W[w])) for w in W} for t in tabs])
if __name__=='__main__':
    part1()
    Rs=[[(0,),(2,)],[(1,),(3,)]]; Reads=[[((0,),1),((2,),2)],[((1,),1),((3,),2)]]
    for law in('round','add'): run(tree,(),[(0,),(1,)],[(2,),(3,),(4,),(5,)],law,Rs,Reads,'tree')
    neg=lambda s:tuple(-i for i in s)
    a,b,c=E3[0],E3[2],E3[4]
    R=[a,b,c]+[add(u,v) for u in(b,c) for v in(a,neg(a))]
    rd=[(a,1),(b,2),(c,2)]+[(k,1) for k in R[3:]]
    Rs=[R,[neg(s) for s in R]];Reads=[rd,[(neg(s),t) for s,t in rd]]
    assert not set(Rs[0])&set(Rs[1])
    for law in("add",): run(cube,(0,0,0),[a,neg(a)],[b,neg(b),c,neg(c)],law,Rs,Reads,'cubic')
