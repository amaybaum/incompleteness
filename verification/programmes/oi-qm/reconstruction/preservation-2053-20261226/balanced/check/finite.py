"""Exact finite comparison bounds, excluding any source or independence inference."""
from fractions import Fraction as Q
def audit(name,K,limit,cut,r,total):
    assert (cut*total).denominator==1
    slope=(r**K-1)/K
    assert all(r**i<=1+i*slope for i in range(K+1))
    one=1+limit*slope
    # per denominator-sized block find a short upward-rounded rational
    block=one**cut.denominator/r**cut.numerator
    upper=Q(-((-10**7*block.numerator)//block.denominator),10**7)
    blocks=total//cut.denominator
    assert block <= upper < 1
    tail=upper**blocks
    print(name,'increment range',K,'r',r,'mean cap',limit,'threshold',cut,'total',total,'cut total',cut*total,'block <=',upper,'blocks',blocks,'tail ppm <=',-((-10**6*tail.numerator)//tail.denominator),flush=True)
    assert tail*100<=1
for name,K,q,t,c,d,r,n in [('five',6,Q(1),Q(11,10),Q(21,20),Q(1,100),Q(201,200),60000),('eight',2,Q(3,8),Q(1,2),Q(7,16),Q(1,80),Q(21,20),4096)]:
    audit(name+'/null',K,q+d+K//2,c+K//2,r,n)
    audit(name+'/miss',K,-t+d+K//2,-c+K//2,r,n)
