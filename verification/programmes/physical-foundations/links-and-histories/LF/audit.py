# CX/Starts: is "checkable" needed? Eight places = answers (q, m, k) to the three directions. Exact fractions.
from fractions import Fraction as F
from itertools import product
P=list(product((1,0),repeat=3))
def sp(d): return [F(d.get(p,0),8) for p in P]
flip=lambda d:{tuple(1-a for a in p):v for p,v in d.items()}
q={(1,1,1):1,(1,1,0):2,(1,0,0):1}; m={(1,1,1):2,(1,1,0):1,(0,1,1):1}   # yes-halves; weights over 8
qy,qn,my,mn=sp(q),sp(flip(q)),sp(m),sp(flip(m))
def ch(y,n,i): return sum(y[j]*(1-p[i])+n[j]*p[i] for j,p in enumerate(P))
L=[[F(1)]*8]+[[F(p[i]) for p in P] for i in range(3)]
mix=lambda a,b:[x+y for x,y in zip(a,b)]
print("changes q->m, m->k, q->k:",*[str(c) for c in (ch(qy,qn,1),ch(my,mn,2),ch(qy,qn,2))],"; m sure after a start along m:",ch(my,mn,1)==0)
print("the two even mixtures agree in every look:",all(sum(a*t for a,t in zip(mix(qy,qn),l))==sum(a*t for a,t in zip(mix(my,mn),l)) for l in L),"; are the same spread:",mix(qy,qn)==mix(my,mn))
def rank(M):
    M=[r[:] for r in M]; r=0
    for c in range(len(M[0])):
        k=next((i for i in range(r,len(M)) if M[i][c]),None)
        if k is None: continue
        M[r],M[k]=M[k],M[r]
        for i in range(r+1,len(M)):
            t=M[i][c]/M[r][c]; M[i]=[a-t*b for a,b in zip(M[i],M[r])]
        r+=1
    return r
d=[a-b for a,b in zip(mix(qy,qn),mix(my,mn))]
print("their difference is a combination of looks:",rank(L+[d])==rank(L))
