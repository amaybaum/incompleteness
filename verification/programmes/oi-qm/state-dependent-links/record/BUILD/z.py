# W3 = W2 + touching the supply or a cell puts the mark on it (a link never acts on a marked cell)
from v import *
class Z(V):
    M=10**9
    def cp(s):
        t=object.__new__(Z); t.__dict__.update(V.cp(s).__dict__); return t
    def act(s,c,o):
        V.act(s,c,o)
        if o[0]=='q' :
            s.n[0][0]+=1; s.n[1][0]+=1
        for r in s.n:
            for h in range(s.H): r[h]%=s.M
        return s
class ZQ(Z): pass
if __name__=='__main__':
    # supply contact allowed only as first acts: V.act ignores 'q' once a half is marked, so let several pre-contacts be one op
    sup=[('q',0,0),('q',1,0),('q',0,1),('q',1,1)]; dec=[('d',0,0,1),('d',0,1,0)]
    print('S',bell(Z(2,1,1),(0,1)))
    show('supply touched earlier, marked, A<=2,B<=4',nosig(Z(1,2),2,4,[('a',0,1,0),('a',0,0,0)],ops(1,2)+sup))
    w=Z(1,2,extra=5)
    show('all together: decisions with price + supply + turns, A<=1,B<=4',nosig(w,1,4,A1,ops(1,2)+dec+sup))
    w=Z(1,1); w.p=[[0],[0]]; w.n[1][0]=1
    show('hand-made link onto a prepared (marked) cell',nosig(w,1,2,A1,ops(1,1)))
    w=Z(1,1); w.M=4
    show('mark with room for 4 contacts only, B<=5',nosig(w,1,5,A1,ops(1,1)))
    sep=[('a',0,0,0),('a',0,1,0),('a',1,0,1),('a',1,1,1),('c',0,1),('c',1,0)]
    show('2 pairs, each note serves one half, no turns, B<=6',nosig(Z(2,2),1,6,A1,sep))
    show('2 pairs, each note one half, with turns, B<=6',nosig(Z(2,2),1,6,A1,sep+[('t',0)]))
