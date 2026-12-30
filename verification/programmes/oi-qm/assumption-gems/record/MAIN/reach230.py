# shared cause not visible to the comparison: explicit world with S = 2.3. The second note is a weakened repeat of the first (g = 5/8).
from fractions import Fraction as F
from itertools import product
g=F(5,8); sg=lambda b:-1 if b else 1
# law of the shared cause: for x: with 9/10 "x always right"; 1/20 each "right for question 0, wrong for 1" and the reverse
X=[(F(9,10),(1,1)),(F(1,20),(1,-1)),(F(1,20),(-1,1))]              # mean of a*x for question 0, 1
P=[(F(1,2),(F(1),F(1,2))),(F(1,2),(F(-1,2),F(-1)))]                 # mean of a*p for question 0, 1
S=sum(w*(m[0]+m[1]) for w,m in X)+sum(w*(m[0]-m[1]) for w,m in P); print("S =",S)
ref=None
for s,t in product((0,1),repeat=2):
    keepP=trueP=F(0); tab={}
    for (w,mx),(v,mp) in product(X,P):
        for X1,X2,P1,P2,a,b in product((0,1),repeat=6):
            c=w*v*F(1,4)*(1+sg(X1)*mx[s])/2*(1+sg(X2)*mx[t])/2*(1+sg(P1)*mp[s])/2*(1+sg(P2)*mp[t])/2
            if c==0: continue
            x1,x2,p1,p2=a^X1,b^X2,a^P1,b^P2
            for f in (1,-1):                                        # fresh chance
                n1=sg(x1^x2); n2=n1*f; W=c*(1+f*g)/2
                keepP+=W*n2*sg(a^b); tab[n1,n2]=tab.get((n1,n2),0)+W
            trueP+=c*sg(p1^p2)*sg(a^b)
    ref=ref or tab; print("A asks",s,t,"keeps:",keepP==trueP,"silent:",tab==ref)
print("limit max_t 2/(1+t^2)+2t/(1+t) =",max(2/(1+(k/1e5)**2)+2*(k/1e5)/(1+k/1e5) for k in range(1,100001)))
