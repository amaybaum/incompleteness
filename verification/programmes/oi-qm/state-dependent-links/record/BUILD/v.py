# world W2: as W, but the mark "opened" is never taken back (mark +1 per contact). Decisions, pre-touched supply, biased shift, both-answers scores
import itertools,sys
from w import W,ops,nosig,bell
class V(W):
    R=None; fresh=0; used=0; kick=True; pre=True
    def cp(s):
        t=object.__new__(V); t.__dict__.update(W.cp(s).__dict__); return t
    def act(s,c,o):
        F=s.full
        if o[0] in 'ad':
            if o[0]=='a': _,h,q,j=o; Q=F if q else 0
            else:                                   # decision: question = digit of note i, answer to note j
                _,h,i,j=o; Q=s.m[c][i]
                if s.kick: s.k[c][i]^=s.v[s.b-1-s.used]; s.used+=1
            s.m[c][j]^=(s.x[c][h]&~Q)|(s.p[c][h]&Q)
            kk=s.k[c][j]; s.p[c][h]^=kk&~Q&F; s.x[c][h]^=kk&Q
            s.n[c][h]+=1; g=h^s.u
            if s.n[1-c][g]==0: s.p[1-c][g]^= Q if s.R is None else Q&s.R[g]
        elif o[0]=='q':                             # contact with the supply cell before the pair is laid: both copies carry the change
            _,q,j=o
            if s.n[0][0]==s.n[1][0]==0:
                if q==0:
                    s.m[c][j]^=s.x[c][0]
                    for d in (0,1): s.p[d][0]^=s.k[c][j]
                else:
                    s.m[c][j]^=s.p[c][0]
                    for d in (0,1): s.x[d][0]^=s.k[c][j]
        else: W.act(s,c,o)
        return s
def show(t,r): print(t,r,flush=True)
A1=[('a',0,1,0)]
def scores(N,L,opl,extra=0,kick=True,withk=False):
    # lone half with independent x0,p0: best chance of naming both, and of each, from the notes of one plan
    w=V(1,N,0,extra=1+extra); w.kick=kick; y=w.v[1+2*N]; w.p[1][0]=y; x0,p0=w.x[1][0],y; w.n[0][0]=9
    best=[0,0,0];ex=None;st=[(w,())];T=1<<w.b;c=0
    while st:
        w,pl=st.pop();c+=1
        D=w.m[1]+(w.k[1] if withk else []); b=a1=a2=0
        for bits in itertools.product((0,1),repeat=len(D)):
            z=w.full
            for t,e in zip(D,bits): z&=t if e else ~t
            z&=w.full
            r=[(z&(x0 if i else ~x0)&(p0 if j else ~p0)).bit_count() for i in (0,1) for j in (0,1)]
            b+=max(r);a1+=max(r[0]+r[1],r[2]+r[3]);a2+=max(r[0]+r[2],r[1]+r[3])
        if b/T>best[0]: ex=pl
        best=[max(best[0],b/T),max(best[1],(2*a1+2*a2)/T-2),0]
        if len(pl)<L:
            for o in opl:
                if o[0]=='d' and kick and sum(q[0]=='d' for q in pl)>=extra: continue
                st.append((w.cp().act(1,o),pl+(o,)))
    return dict(plans=c,name_both=best[0],alpha_plus_beta=best[1],plan=ex)
if __name__=='__main__':
    print('S',[bell(V(2,1,u),o) for u in (0,1) for o in ((0,1),(1,0))])
    show('1 pair,1 note,A<=2,B<=6',nosig(V(1,1),2,6,ops(1,1),ops(1,1)))
    show('1 pair,2 notes,A<=1,B<=4',nosig(V(1,2),1,4,ops(1,2,False,False),ops(1,2)))
    sup=[('q',0,0),('q',1,0),('q',0,1),('q',1,1)]
    show('supply touched earlier by B, 2 notes, A<=1,B<=4',nosig(V(1,2),1,4,A1,ops(1,2)+sup))
    dec=[('d',0,0,1),('d',0,1,0)]
    w=V(1,2);w.kick=False
    show('decisions by a note digit, no price, A<=1,B<=4',nosig(w,1,4,A1,ops(1,2)+dec))
    w=V(1,2,extra=5)
    show('decisions, partner of deciding digit scrambled by fresh digit, A<=1,B<=4',nosig(w,1,4,A1,ops(1,2)+dec))
    show('2 pairs,1 note',nosig(V(2,1),1,4,A1,ops(2,1,False,False)))
    # weaker shift: acts with chance 3/4 (two extra unknown digits per pair, or)
    w=V(2,1,extra=4); w.R=[w.v[4]|w.v[5],0]; i=2+2; w.R=[w.v[i]|w.v[i+1],w.v[i+2]|w.v[i+3]]
    print('weaker shift 3/4: S',bell(w,(0,1)))
    show('  2 pairs, both A halves asked',nosig(w,2,4,[('a',0,1,0),('a',1,1,0)],[('a',h,q,0) for h in (0,1) for q in (0,1)]))
    # self-laid link: B's cell prepared with p known, x unknown; A's address points at it
    w=V(1,1); w.p=[[0],[0]]
    show('link prepared by hand onto a half-known cell',nosig(w,1,1,A1,ops(1,1,False,False)))
    show('both answers, lone half, notes only, 2 notes',scores(2,4,ops(1,2)))
    show('  + partners of notes looked at',scores(2,3,ops(1,2),withk=True))
    show('  decisions without price',scores(2,5,ops(1,2)+dec,kick=False))
    show('  decisions with price',scores(2,5,ops(1,2)+dec,extra=3))
