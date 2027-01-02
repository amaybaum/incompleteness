# An explicit law.  Only PLACES switch contacts.  Everything two-valued; exact counts.
#  M(move):  x += q_c, p_c += y                      a record moves an arm (x place, y its partner)
#  G(gate):  q_r += x q_s, p_s += x p_r, y += q_s p_r   "r reads s if the arm is near", reciprocal
#  The same G makes the arm visible: a passing carrier e reads a mark m (q_m = 1) if the arm is near.
from fractions import Fraction as F
from itertools import product
from switch_core import *
def run(N,lean,undo=True,junk=False,memory=False):
    """spread of (z, k_u, k_v, k_w, partners of the carriers, legible copies); k_u is read on c alone if undone, else jointly with the arm"""
    d={}
    for u,v,w,y0,pm,pd in product((0,1),repeat=6):
        if pd and not memory: continue
        for pe in product((0,1),repeat=N):
            for qe0 in product((0,1) if junk else (0,),repeat=N):
                wt=F(1)
                for s in pe: wt*=(1+lean*(-1)**s)/2
                pc=pa=qb=x=0; qc,qa,pb=u,v,w; y=y0; qe=list(qe0); qd=0; qm=1; p_m=pm
                if memory: qd^=qc; pc^=pd
                x^=qc; pc^=y                                   # M
                for i in range(N): qe[i]^=x&qm; p_m^=x&pe[i]; y^=qm&pe[i]      # carriers pass
                qb^=x&qa; pa^=x&pb; y^=qa&pb                     # G: the decision
                if undo: x^=qc; pc^=y; ku=pc; assert x==0
                else: ku=pc^y
                key=(u|v<<1|w<<2, ku|pa<<1|qb<<2, pe, tuple(qe), pd); d[key]=d.get(key,0)+wt
    t=sum(d.values()); return {k:x/t for k,x in d.items()}
def law(d,got,know_d=False):                 # law of the miss when the partners p_e of the carriers in 'got' are read and told
    P=[F(0)]*8
    for (z,k,pe,qe,pd),x in d.items():
        for i in got: k^=pe[i]
        if know_d: k^=pd
        P[k^g(z)]+=x
    return P
def T(P): return sum(P[e]*(-1)**par[a&e] for a in range(1,8) for e in range(8))
print("1  seven short experiments: T = sum of the seven averages.  Protected matter: T <= 3.  Nothing lost: 7.")
for N in range(4):
    for lean in (F(0),F(1,2)):
        d=run(N,lean); d2=run(N,lean,undo=False)
        row=[]
        for m in range(N+1):
            P=law(d,range(m)); assert P==law(d2,range(m)); V=lean**(N-m); assert P==noise((V,F(1),F(1))) and T(P)==3+4*V; row.append(str(T(P)))
        print(f"   {N} carriers, lean {lean}: T for 0..{N} carriers fetched back =",row)
print("   always 3+4V, V = product of the leans of the partners NOT fetched; the same if the arm isn't put back but read jointly: True")
d=run(0,F(0),memory=True); print("2  nothing lost, but c's holder keeps a note of q_c: T =",T(law(d,())),"; he reads the note's p instead and tells it: T =",T(law(d,(),True))); assert T(law(d,()))==3
d=run(1,F(0),junk=True)
leg=sum(x for (z,k,pe,qe,pd),x in d.items() if qe[0]==z&1)
print("3  one carrier that is junk (q and p both unknown): T =",T(law(d,())),"; it then shows the fact in",leg,"of runs (a blank: 1)"); assert T(law(d,()))==3
print("4  after the lossless switch: sort by k_u=1 (then v=w=1), read k_w: how often are q and p of body a both named rightly?")
for V in (F(0),F(1,4),F(1,2),F(1)):
    P=noise((V,F(1),F(1))); tab={}
    for z in range(8):
        for e in range(8):
            if P[e]:
                k=g(z)^e; s=(k&1,k>>2&1); t=tab.setdefault(s,{}); c=(z>>1&1,k>>1&1); t[c]=t.get(c,0)+P[e]/8
    tot=sum(max(t.values()) for t in tab.values()); fl=max((max(t.values())/sum(t.values()),str(sum(t.values()))) for s,t in tab.items() if s[0]==1)
    one=sum(sum(t.values()) for s,t in tab.items() if s[0]==1)
    print(f"   V={V}: with record k_u=1 (chance {one}): at best {max(max(t.values())/sum(t.values()) for s,t in tab.items() if s[0]==1)}; all runs: {tot}")
d=F(0)
for u,v,w,y0 in product((0,1),repeat=4):
    x=u; y=y0; y^=v&w; x^=u; assert x==0; d+=F(y!=y0,16)
print("   copy, switch, copy back, no carriers: place of the arm back in all runs; its partner y changed in",d,"of runs")
print("5  what being seen does: a fact f is read by something that never comes back")
iso={frozenset([0])}; al=set(iso)
for _ in range(3): iso={K|frozenset(x^v for x in K) for K in iso for v in range(64) if v not in K and all(br(v,x)==0 for x in K)}; al|=iso
dual=lambda f:(f>>3)|(f&7)<<3
n=same=0
for K in al:
    S=[x for x in range(64) if all(par[x&f]==0 for f in K)]
    for f in range(1,64):
        S2=set(S)|{x^dual(f) for x in S}; left={h for h in K if all(par[x&h]==0 for x in S2)}; n+=1
        assert left=={h for h in K if br(h,f)==0}; same+=(S2==set(S))==(left==K); 
print(f"   {len(al)} sets of known facts of three bodies x 63 questions = {n} cases: exactly the facts that fit f survive, and nothing at all changes exactly if all fit: {same==n}")
