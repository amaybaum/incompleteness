from z import *
sup=[(c,('q',q,j)) for c in (0,1) for q in (0,1) for j in (0,1)]; dec=[('d',0,0,1),('d',0,1,0)]
def pre(w,seq):
    for c,o in seq:      # before the laying: contacts of either side with the supply; mark set afterwards
        w.n=[[0],[0]]; w.act(c,o)
    w.n=[[len(seq)],[len(seq)]]; return w
if __name__=="__main__":
    tot=0;b=0
    for L in (1,2):
        for seq in itertools.product(sup,repeat=L):
            w=pre(Z(1,2),seq); r=nosig(w,1,3,[('a',0,1,0),('a',0,1,1)],ops(1,2)); tot+=r['histories'];b+=r['signalling']
    print('supply touched before laying (1 or 2 contacts, either side), marked: histories',tot,'signalling',b)
    w=pre(Z(1,2),[(1,('q',1,1))]); w.n=[[0],[0]]
    show('same without the mark',nosig(w,1,1,A1,ops(1,2)))
    w=Z(1,2);w.M=2
    show('mark that returns after 2 contacts',nosig(w,1,3,A1,ops(1,2)))
    w=Z(1,2,extra=5)
    show('decisions with price, both sides, A<=2,B<=3',nosig(w,2,3,ops(1,2,False,False)+dec,ops(1,2)+dec))
    # far reader: A asks s, then names both answers of B's untouched half
    for s in (0,1):
        w=Z(1,1).act(0,('a',0,s,0)); m=w.m[0][0]; f=w.full
        ok=(~(m^w.x[1][0]))&(~(m^w.p[1][0]^(f if s else 0)))&f
        print('A asked',s,': chance that note and own setting name BOTH far answers',ok.bit_count()/f.bit_count())
