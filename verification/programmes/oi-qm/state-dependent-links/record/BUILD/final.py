# W4: a link acts only when BOTH ends are unmarked (first contact of the pair); marks are never taken back
from z2 import pre,sup,dec
from z import *
class F(Z):
    def cp(s):
        t=object.__new__(F); t.__dict__.update(Z.cp(s).__dict__); return t
    def act(s,c,o):
        if o[0] in 'ad':
            g=o[1]^s.u; own=s.n[c][o[1]]; far=s.n[1-c][g]
            if own and not far:
                s.n[1-c][g]=1; Z.act(s,c,o); s.n[1-c][g]=0; return s
        return Z.act(s,c,o)
if __name__=='__main__':
    print('--- final law'); print('S',[bell(F(2,1,u),o) for u in (0,1) for o in ((0,1),(1,0))])
    w=F(1,2,extra=5); a=ops(1,2,False,False)
    show('decisions with price, both sides, A<=2,B<=3',nosig(w,2,3,a+dec,ops(1,2)+dec))
    show('decisions with price, A<=3,B<=2',nosig(w,3,2,a+dec,ops(1,2)+dec))
    show('no decisions, A<=1,B<=4',nosig(F(1,2),1,4,a,ops(1,2)))
    w=F(1,2);w.kick=False
    show('decisions without price, A<=1,B<=4',nosig(w,1,4,A1,ops(1,2)+dec))
    tot=b=0
    for L in (1,2):
        for seq in itertools.product(sup,repeat=L):
            r=nosig(pre(F(1,2,extra=4),seq),2,2,[a[0],a[2]]+dec,ops(1,2)+dec); tot+=r['histories'];b+=r['signalling']
    print('supply touched before laying, then decisions: histories',tot,'signalling',b)
    show('2 pairs',nosig(F(2,1),1,4,A1,ops(2,1,False,False)))
