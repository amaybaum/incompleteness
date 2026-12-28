from math import comb
from fractions import Fraction as F
from itertools import product
import numpy as np
from verify import inputs
def run():
    assert __debug__
    # Visible history after alternation, random phase, fair successive captures.
    from collections import Counter
    hist=Counter()
    for q,x,y in product((0,1),repeat=3):
        hist[(x,0,y) if q==0 else (0,x,0)]+=1
    def nextprob(a,b):
        return F(hist[a,b,1],hist[a,b,0]+hist[a,b,1])
    assert nextprob(1,0)==F(1,2) and nextprob(0,0)==F(1,4)
    print('Output history P(1|10),P(1|00):',nextprob(1,0),nextprob(0,0))
    # majority trap
    a=np.zeros((10,)*3,np.uint8)
    a[4:6,4:6,4:6]=1
    def maj(y):return (y+inputs(y).sum(axis=0)>=4).astype(np.uint8)
    assert np.array_equal(maj(a),a)
    a[4,4,4]=0
    assert int(maj(a).sum())==4
    print('2x2x2 majority cube stable, 1 lost corner -> 4 missing')
    # All 7 votes receive independent flips of one packet bit.
    for p in [F(1,100),F(1,10)]:
        prob=sum(comb(7,j)*p**j*(1-p)**(7-j) for j in range(4,8))
        assert prob==sum(p**sum(w)*(1-p)**(7-sum(w)) for w in product(range(2),repeat=7) if sum(w)>=4)
        print("single bit failure at p",p,":",prob,float(prob))
if __name__=='__main__':run()
