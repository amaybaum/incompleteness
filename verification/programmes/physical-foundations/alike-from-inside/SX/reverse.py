# World of ages against the quantum rules: one contact done twice, with and without a copy between. Exact. Marks 0..5, side facing 60t.
from fractions import Fraction as F
from itertools import product
yes=lambda x,t:(x-t)%6 in (0,1,5)
def cls(t): return {t%6:F(1,2),(t+1)%6:F(1,4),(t-1)%6:F(1,4)}
def con(s,i,j,t):
    l=[list(b) for b in s]; x,d=l[i],l[j]
    if x[1]==0==d[1]: n=0 if yes(x[0],t) else 1; x[0],d[0],d[2]=(d[0]+3*n)%6,x[0],d[2]^n
    d[1]+=1; return l
def age(rep,neg=0):
    r=F(0)
    for a,b,c in product(range(6),repeat=3):
        w=cls(0).get(a,0)*cls(1).get(b,0)*cls(0).get(c,0)
        if w:
            s=[[a,0,0],[b,0,0],[c,0,0]]
            for _ in range(rep): s=con(s,0,1,1)
            s=con(s,0,2,0); r+=w*(s[2][2]==0)
    return r
print("ages: yes along 0; contact along 60 done 0, 1, 2, 3 times; then yes along 0 again:",[str(age(k)) for k in range(4)])
c=F(3,4); print("quantum rules: once, or twice with a copy of the pointer between:",c*c+(1-c)*(1-c),"; twice, nothing copied: 1")
# forget the marks of served balls: does each contact still have a definite result? and is it one-to-one?
S=list(product(range(6),range(3),(0,1))); forget=lambda s:tuple((b[0] if b[1]<=0 else None,b[1],b[2]) for b in s)
img={}; ok=True
for a,b in product(S,repeat=2):
    f=forget((a,b)); g=forget(con((a,b),0,1,1)); ok&=img.setdefault(f,g)==g
print("marks of served balls forgotten: contact still definite",ok,"; one-to-one",len(set(img.values()))==len(img))
