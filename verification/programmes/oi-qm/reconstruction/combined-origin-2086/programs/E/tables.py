# Exact check of the pair fact used in TABLES.md, on visible numbers only: words of record contacts on (cell, recorder).
from fractions import Fraction as F
from itertools import product, combinations_with_replacement
ax='xyz'
def eps(i,j,k): return (j-i)*(k-j)*(k-i)//2 if len({i,j,k})==3 else 0
def contact(a,hand):
    """signed permutation of the 16 products (cell,recorder), 0='1', 1..3 = x,y,z; blank axis x of the recorder, question axis a"""
    m={}
    for i,j in product(range(4),repeat=2):
        same=(i in(0,a)); keep=(j in(0,1))
        if same and keep: m[i,j]=(1,i,j)
        elif same: m[i,j]=(1,a-i,j)                    # 1*r <-> a*r
        elif keep: m[i,j]=(1,i,1-j)                    # n*1 <-> n*w
        else:
            p=6-a-i; q=6-1-j                            # third axes
            m[i,j]=(hand*eps(a-1,i-1,p-1)*eps(0,j-1,q-1),p,q)
    return m
def word(l,hand):
    r={k:(1,*k) for k in product(range(4),repeat=2)}
    for a in l:
        c=contact(a,hand); r={k:(s*c[p,q][0],c[p,q][1],c[p,q][2]) for k,(s,p,q) in r.items()}
    return r
nm='1xyz'
for h in(1,-1):
    w=word((1,2,3),h)
    print("hand",h,"cell never changes, recorder turns:",all(v[1]==k[0] for k,v in w.items()),{nm[j]:('-' if w[0,j][0]<0 else '+')+nm[w[0,j][2]] for j in range(4)}, "same for every cell part:",all(w[i,j][0::2]==w[0,j][0::2] for i,j in w))
# check the table against a real CNOT-type matrix for hand fixed by quantum theory
I=[[1,0],[0,1]];X=[[0,1],[1,0]];Y=[[0,-1j],[1j,0]];Z=[[1,0],[0,-1]];P=[I,X,Y,Z]
kr=lambda a,b:[[a[i//2][j//2]*b[i%2][j%2] for j in range(4)] for i in range(4)]
mu=lambda a,b:[[sum(a[i][l]*b[l][j] for l in range(4)) for j in range(4)] for i in range(4)]
ok={1:True,-1:True}
for a in(1,2,3):
    g=[[(kr(I,I)[i][j]+kr(P[a],I)[i][j]+kr(I,X)[i][j]-kr(P[a],X)[i][j])/2 for j in range(4)] for i in range(4)]
    for h in(1,-1):
        for k,(s,p,q) in contact(a,h).items():
            if mu(mu(g,kr(P[k[0]],P[k[1]])),g)!=[[s*x for x in r] for r in kr(P[p],P[q])]: ok[h]=False
print("matches quantum contacts:",ok)
# control: two numbers (questions x,z only): no word with an odd number of contacts leaves the cell alone
bad=[l for n in(1,3,5) for l in product((1,3),repeat=n) if all(v[1]==k[0] and v[0]*1==word(l,1)[0,k[1]][0] for k,v in word(l,1).items() if k[0]!=2)]
print("two-number control, odd words that leave the cell alone:",bad)
