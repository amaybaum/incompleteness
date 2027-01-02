"""Laws used by joint.py and pattern.py."""
from fractions import Fraction as F
yes=lambda m,t:(m-t+1)%6<=2
st=lambda t:{t%6:F(1,2),(t+1)%6:F(1,4),(t-1)%6:F(1,4)}
def R(t,i,j,c=None,t1=None,keep=False):
    def f(s):
        s=list(s); u=t
        if c is not None:
            a=yes(s[c],0); u=t if a else t1
            if not keep: s[c]=0 if a else 3
        a=yes(s[i],u); s[i]=(s[j]+(0 if a else 3))%6; s[j]=u if a else (u+3)%6; return s
    return f
def Ag(t,i,j):
    def f(s):
        s=list(s); (m,n),(k,l)=s[i],s[j]
        if n==0==l: a=0 if yes(m,t) else 1; s[i]=((k+3*a)%6,0); s[j]=(m,1,a)[:2]; f.ans=a
        else: s[j]=(k,l+1); f.ans=2
        return s
    return f
