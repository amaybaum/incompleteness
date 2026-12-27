import random,math
from collections import defaultdict
random.seed(1)
# visible energies 0..3, hidden energies 0..5 with multiplicity 2^(E+1); reversal-symmetric energy-conserving bijection = random involution on shells
e=[0,1,2,3]; H=[(E,k) for E in range(6) for k in range(2**(E+1))]
sh=defaultdict(list)
for i in e:
    for h in H: sh[i+h[0]].append((i,h))
phi={}
for s in sh.values():
    random.shuffle(s)
    for a in range(0,len(s)-1,2): phi[s[a]]=s[a+1]; phi[s[a+1]]=s[a]
    if len(s)%2: phi[s[-1]]=s[-1]
def T(mu):
    Z=sum(mu(h) for h in H); M=[[0]*4 for _ in e]
    for i in e:
        for h in H: M[i][phi[(i,h)][0]]+=mu(h)/Z
    return M
U=T(lambda h:1); b=math.log(2); G=T(lambda h:math.exp(-b*h[0]))
print("uniform: max|Tij-Tji|",max(abs(U[i][j]-U[j][i]) for i in e for j in e),"col sums",[round(sum(U[i][j] for i in e),12) for j in e])
print("Gibbs prior: ln(Tij/Tji)+b(ej-ei) max",max(abs(math.log(G[i][j]/G[j][i])+b*(j-i)) for i in e for j in e if G[i][j]>0 and i!=j))
for q in (2,3,4,6): print(q,"eps/lp",round(2*math.sqrt(math.log(q)),3),"eps_lat/lp",round(math.sqrt(6*math.log(q)),3))
