"""Which operations can be had together? Body is sure along A; it is read along B (a question that excludes A) by device j; k is a second device or note. Exact."""
from fractions import Fraction as F
from itertools import product
import sys; sys.path.insert(0,'../NR')
import locks
from joint_laws import yes,st,R,Ag
ROWS=["undo an uncopied reading: body sure along A again","copy, keep the copy, undo: body sure along A again","   ... and the kept copy is right","copy, take the copy back, undo: sure along A",
 "two devices read B, the FIRST is undone: it is blank again","   ... then the second too: sure along A","B read, A read, B-reading undone: B-device blank again"]
def table(rb,rk,cp,ra,endA,blank,right):
    """rb: B read by j; rk: B read by k; cp: j copied to k; ra: A read by k; each list of acts; returns the seven chances"""
    return [endA(rb+rb),endA(rb+cp+rb),right(rb+cp+rb,rb),endA(rb+cp+cp+rb),blank(rb+rk+rb),endA(rb+rk+rb+rk),blank(rb+ra+rb)]
def classical(start,law,A,Blank,note):
    def run(pl):
        out=[]
        for s,w in start:
            for a in pl: s=law(a,s)
            out.append((s,w))
        return out
    s1=lambda f:lambda pl:sum(w for s,w in run(pl) if f(s))
    def right(pl,first): return sum(w for (s,w),(r,_) in zip(run(pl),run(first)) if note(s,2)==note(r,1))
    return s1(A),s1(Blank),right
def reciprocal(kick):               # contents (q,p) each; bits: no kick
    start=[(((q,0),(0,a),(0,b)),F(1,8)) for q,a,b in product((0,1),repeat=3)]
    def law(a,s):
        k,i,j=a; s=[list(x) for x in s]
        if k=='A': s[i].reverse()
        s[j][0]^=s[i][0]; s[i][1]^=s[j][1]*kick
        if k=='A': s[i].reverse()
        return tuple(map(tuple,s))
    e,b,r=classical(start,law,lambda s:s[0][1]==0,lambda s:s[1][0]==0,lambda s,n:s[n][0])
    return table([('B',0,1)],[('B',0,2)],[('B',1,2)],[('A',0,2)],e,b,r)
balls=[((x,y,z),w*v*u) for (x,w),(y,v),(z,u) in product(st(0).items(),st(1).items(),st(1).items())]
ballA=[((x,y,z),w*v*u) for (x,w),(y,v),(z,u) in product(st(0).items(),st(1).items(),st(0).items())]
def ballworld(mk,acts,A,blank,note):
    res=[]
    for start in(balls,ballA):
        t=[]
        for no in(0,3):             # body sure yes, or sure no, along A; each half of the runs
            S=[(mk(((s[0]+no)%6,)+s[1:]),w/2) for s,w in start]
            e,b,r=classical(S,lambda a,s:a(s),(lambda s,A=A,no=no:A(s)==(no==0)),blank,note); t.append(table(*acts,e,b,r))
        res.append([x+y for x,y in zip(*t)])
    return res[0][:6]+[res[1][6]]
fresh=lambda s:tuple((m,)+(0,)*7 for m in s)
lk=ballworld(fresh,([locks.reading(0,1,1)],[locks.reading(0,2,1)],[locks.copying(1,2)],[locks.reading(0,2,0)]),lambda s:yes(s[0][0],0),lambda s:s[1][2]==0,lambda s,n:s[n][3])
def age(i,j,t): return lambda s:Ag3(t,i,j)(s)
def Ag3(t,i,j):                     # (mark, count, pointer); copying pointers is a clean glance
    def f(s):
        s=list(s); m,n,_=s[i]; k,l,p=s[j]
        if n==0==l: a=0 if yes(m,t) else 1; s[i]=((k+3*a)%6,0,0); s[j]=(m,1,a)
        else: s[j]=(k,l+1,p)
        return s
    return f
def glance(s): s=list(s); s[2]=(s[2][0],s[2][1],s[2][2]^s[1][2]); return s
ag=ballworld(lambda s:[(m,0,0) for m in s],([Ag3(1,0,1)],[Ag3(1,0,2)],[glance],[Ag3(0,0,2)]),lambda s:yes(s[0][0],0),lambda s:s[1][1]==0,lambda s,n:s[n][2])
m6=ballworld(lambda s:list(s),([R(1,0,1)],[R(1,0,2)],[R(1,1,2)],[R(0,0,2)]),lambda s:yes(s[0],0),lambda s:False,lambda s,n:yes(s[n],1))
def quantum():
    ix=list(product((0,1),repeat=3)); I=[[1,0],[0,1]]; h=F(1,2); PA=[[h,h],[h,h]]; NA=[[h,-h],[-h,h]]; PB=[[1,0],[0,0]]; NB=[[0,0],[0,1]]; X=[[0,1],[1,0]]
    def on(v,M,q): return {s:sum(M[s[q]][x]*v[s[:q]+(x,)+s[q+1:]] for x in(0,1)) for s in ix}
    def law(a,v):
        k,i,j=a; P,N=(PA,NA) if k=='A' else (PB,NB); u=on(v,P,i); w=on(on(v,N,i),X,j); return {s:u[s]+w[s] for s in ix}
    v0={s:F(1) if s[1]==s[2]==0 else F(0) for s in ix}
    def run(pl):
        v=v0
        for a in pl: v=law(a,v)
        return v
    n=lambda v:sum(x*x for x in v.values()); ch=lambda M,q:lambda pl:n(on(run(pl),M,q))/n(run(pl))
    def right(pl,first): v=run(pl); return 1-n({s:(x if s[0]!=s[2] else 0) for s,x in v.items()})/n(v)   # copy agrees with B of the body
    return table([('B',0,1)],[('B',0,2)],[('B',1,2)],[('A',0,2)],ch(PA,0),ch(PB,1),right)
print("columns: ordinary bits | reciprocal matter (= plain contacts of the tape world) | locks | ageing law | lossy marks M6 | quantum theory")
cols=[reciprocal(0),reciprocal(1),lk,ag,m6,quantum()]
for i,r in enumerate(ROWS): print(r.ljust(62),' | '.join(str(c[i]) for c in cols))
