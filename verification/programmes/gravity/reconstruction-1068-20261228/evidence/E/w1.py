import itertools, numpy as np
from math import comb
M=9;p=(5,7);pl=(0,4)
def step(s):
    k,b=list(s[0]),list(s[1]); b=b[-1:]+b[:-1]
    for i in (0,1):
        if k[i]>=0:k[i]=(k[i]+1)%p[i]
        j=pl[i]
        if k[i]==-1 and b[j]==1:k[i]=0;b[j]=0
        elif k[i]==0 and b[j]==0:k[i]=-1;b[j]=1
    return (tuple(k),tuple(b))
S=[((a,b),c) for a in range(-1,5) for b in range(-1,7) for c in itertools.product((0,1),repeat=M)]
I=[step(s) for s in S]
E=lambda s:sum(s[1])+(s[0][0]>=0)+(s[0][1]>=0)
print("states",len(S),"bijection",len(set(I))==len(S),"E kept",all(E(a)==E(b) for a,b in zip(S,I)))
# additive conserved functions: f1(k1)+f2(k2)+sum_j g_j(b_j)
def vec(s):
    v=np.zeros(6+8+2*M,dtype=int); v[s[0][0]+1]=1; v[6+s[0][1]+1]=1
    for j,x in enumerate(s[1]): v[14+2*j+x]=1
    return v
D=np.unique(np.array([vec(b)-vec(a) for a,b in zip(S,I)]),axis=0)
r=np.linalg.matrix_rank(D.astype(float)); n=D.shape[1]
print("additive kept functions dim",n-r,"of which trivial (sum of site constants)",(2+M)-1+1,"=> nontrivial",n-r-(2+M))
for En in (3,4,5):
    sh=[s for s in S if E(s)==En]
    for i in (0,1):
        g=sum(s[0][i]==-1 and s[0][1-i]==-1 for s in sh); e=[sum(s[0][i]==f and s[0][1-i]==-1 for s in sh) for f in range(p[i])]
        print("shell",En,"kind",i+1,"weight per phase/ground",{x/g for x in e},"counting",comb(M,En-1)/comb(M,En))
# orbits: does a kind trade, does energy pass from kind1 to kind2 in one orbit
idx={s:i for i,s in enumerate(S)}; nxt=[idx[t] for t in I]; seen=[0]*len(S); L=[];both=0
for i in range(len(S)):
    if seen[i]:continue
    j=i;l=0;a=set()
    while not seen[j]:
        seen[j]=1;l+=1;k=S[j][0];a.add((k[0]>=0,k[1]>=0));j=nxt[j]
    L.append(l);both+=l*((True,False) in a and (False,True) in a)
print("orbits",len(L),"longest",max(L),"fraction of states on orbits where kind1-only and kind2-only excitation both occur",both/len(S))
