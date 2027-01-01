"""Raw cubic read at the new station, every earlier answer and every unasked bit."""
from leaner import force
from controls import torus
from drain import D,P
from itertools import product

def pairs():
    ix,tick,base=torus((4,4,128))
    count=0
    for d,e in product(D,repeat=2):
        a,b=base,base.copy()
        for t in range(-4,P+5):
            for w,v in force(d if t<P-4 else e,t if t<P-4 else t-P):
                for j in range(4):
                    u=ix(-j,j,w)
                    b[u]=(b[u]+(-1)**j*v)%8
            if t==P+4:
                for old,h in [(d,1),(e,0)]:
                    s=1-2*old[2]
                    for k in (0,1):
                        w=s*(16*h+6*k)
                        assert b[ix(0,0,w)]==4-old[old[2]^k]
                        count+=1
            a,b=b,tick(a,b)
    print('Two pairs read at tick 52, correct digits',count,'of',len(D)**2*4)
if __name__=='__main__':pairs()
