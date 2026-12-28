# independent check of CX with integers/fractions: own contraction form of g, body membership, faces
from fractions import Fraction as F
import random
random.seed(9)
def u():
    p,q=F(random.randint(-6,6),random.randint(1,5)),F(random.randint(-6,6),random.randint(1,5));s=1+p*p+q*q
    return (F(1),2*p/s,2*q/s,(1-p*p-q*q)/s)
img={(0,0):[((0,0),1),((3,3),1)],(3,0):[((3,0),1),((0,3),1)],(1,1):[((1,1),1)],(1,2):[((1,2),1)],(2,1):[((2,1),1)],(2,2):[((2,2),1)],(1,3):[((2,1),1)],(2,3):[((1,1),-1)]}
def g(T):
    G={(i,j):F(0) for i in range(4) for j in range(4)}
    for k,l in img.items():
        for m,c in l:G[m]+=c*T[k]
    return G
ok=True;mn=9
for _ in range(400):
    x,y,a,b=u(),u(),u(),u(); G=g({(i,j):x[i]*y[j] for i in range(4) for j in range(4)})
    ok&=G[3,3]==1 and G[3,0]==G[0,3]==x[3] and G[3,0]**2+sum(G[i,j]**2 for i in(1,2) for j in(1,2))==1 and g(G)==G
    p=sum(G[i,j]*a[i]*b[j] for i in range(4) for j in range(4)); mn=min(mn,p)
print('CX: products -> frontier of A, g*g=g, b:',ok,' smallest joint chance*4:',float(mn))
