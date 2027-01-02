# stripped-partner + "bare += x of a full cell": one-to-one, and keeps the pairing on the full cell; also with bare counted as a cell with no partner (degenerate pairing)
from itertools import product
f=lambda x,p,b:(x,p,b^x); g=lambda x,p,b:(x^b,p,b) # g: control, breaks it if b is counted as a direction paired with nothing? see output
w=lambda a,b:(a[0]&b[1])^(a[1]&b[0])
S=list(product((0,1),repeat=3))
for n,h in(("bare+=x",f),("control: p,b exchanged",lambda x,p,b:(x,b,p))):
    print(n,"one-to-one",len({h(*s) for s in S})==8,"pairing kept",all(w(h(*s),h(*t))==w(s,t) for s in S for t in S))
# mixed law / stripped law: transcript = all n x-digits; chance to name a random ORIGINAL digit vs a random combination (bits)
from fractions import Fraction as F
for n in(1,2,3):
    U=list(product((0,1),repeat=2*n)); 
    def ch(v):
        c={}
        for u in U: k=u[:n];z=sum(a*b for a,b in zip(u,v))%2;c.setdefault(k,[0,0])[z]+=1
        return F(sum(max(x) for x in c.values()),len(U))
    E=[tuple(int(i==j) for j in range(2*n)) for i in range(2*n)]; A=[v for v in U if any(v)]
    print("n",n,"original digit",sum(map(ch,E))/len(E),"random combination",sum(map(ch,A))/len(A))
