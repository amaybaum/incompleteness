"""IC (AI participant). Worlds with a note, exact numbers a+b*sqrt3. Own program: lists of averages (words of letters), no amplitudes.
Frame of the contact: Z = along 60 (way), X = at right angles; body yes along 0: Z 1/2, X r; along 120: Z 1/2, X -r."""
from fractions import Fraction as F
from itertools import product
class K:
    def __init__(s,a,b=0): s.a,s.b=F(a),F(b)
    def __add__(s,o): o=k(o); return K(s.a+o.a,s.b+o.b)
    def __mul__(s,o): o=k(o); return K(s.a*o.a+3*s.b*o.b,s.a*o.b+s.b*o.a)
    __radd__=__add__; __rmul__=__mul__
    def __neg__(s): return K(-s.a,-s.b)
    def __sub__(s,o): return s+(-k(o))
    def __repr__(s): return str(s.a) if s.b==0 else f"{s.a}+{s.b}r3"
k=lambda x:x if isinstance(x,K) else K(x)
h=F(1,2); r=K(0,h)
# letters by bits: I=00 X=10 Z=01 Y=11 (x,z). real Y means iY-type pair, sign from XZ = -ZX; only even numbers of Y occur
MUL={}
def mul(p,q):  # product of two letters -> letter, power of i
    T={('X','Y'):('Z',1),('Y','Z'):('X',1),('Z','X'):('Y',1),('Y','X'):('Z',3),('Z','Y'):('X',3),('X','Z'):('Y',3)}
    if p=='I': return q,0
    if q=='I': return p,0
    return ('I',0) if p==q else T[p,q]
def image(a,b):  # contact: body letter a, device letter b. X1->X1X2, Z1->Z1, X2->X2, Z2->Z1Z2
    A={'I':('I','I',0),'X':('X','X',0),'Z':('Z','I',0),'Y':None}; B={'I':('I','I',0),'X':('I','X',0),'Z':('Z','Z',0),'Y':None}
    def m(u,v): x,i=mul(u[0],v[0]); y,j=mul(u[1],v[1]); return (x,y,(u[2]+v[2]+i+j)%4)
    ya=m(A['X'],A['Z']); A['Y']=(ya[0],ya[1],(ya[2]+1)%4)      # Y = i X Z
    yb=m(B['X'],B['Z']); B['Y']=(yb[0],yb[1],(yb[2]+1)%4)
    x,y,p=m(A[a],B[b]); assert p%2==0; return x,y,1-p
CT={(a,b):image(a,b) for a in 'IXYZ' for b in 'IXYZ'}
def put(w,i,l): return w[:i]+l+w[i+1:]
class St:
    """kind: None quantum; 'last' DX; 'mutual' needs both sides' memory; 'third' half turn at the third meeting in a row; 'turned' D1"""
    def __init__(s,kind,*b):
        s.kind=kind; n=len(b); s.n=n; s.d={}
        for w in product(*[list(x) for x in b]):
            c=k(1)
            for l,x in zip(w,b): c=c*x[l]
            s.d[''.join(w)]=c
        s.T=[None]*n; s.L=[[0]*n for _ in range(n)]; s.M=[[0]*n for _ in range(n)]; s.row=(None,0); s.w=k(1)
    def half(s,i): s.d={w:(-c if w[i] in 'XY' else c) for w,c in s.d.items()}
    def con(s,i,j):
        o={}
        for w,c in s.d.items():
            a,b,e=CT[w[i],w[j]]; o[put(put(w,i,a),j,b)]=c*e
        s.d=o
        if s.kind=='last':
            if s.T[i]==j: s.half(i)
            s.T[j]=None; s.T[i]=j
        if s.kind=='mutual':
            if s.T[i]==j and s.T[j]==i: s.half(i)
            s.T[i]=j; s.T[j]=i
        if s.kind=='third':
            s.row=((i,j),s.row[1]+1 if s.row[0]==(i,j) else 1)
            if s.row[1]==3: s.half(i)
        if s.kind=='turned':
            if s.M[i][j]: s.half(i)
            s.L[j]=[0]*s.n; s.M[j]=[0]*s.n; s.L[i][j]^=1
        return s
    def turn(s,i):                       # by 60 degrees
        o={}
        for w,c in s.d.items():
            for l,f in {'Z':[('Z',h),('X',r)],'X':[('X',h),('Z',-r)]}.get(w[i],[(w[i],1)]): u=put(w,i,l); o[u]=o.get(u,k(0))+c*f
        s.d=o; s.T[i]=None; s.row=(None,0); s.L[i]=[0]*s.n; s.M[i]=[0]*s.n
        for a in range(s.n): s.M[a][i]^=s.L[a][i]
        return s
    def av(s,**q):                       # q: b0={'Z':..}
        t=k(0)
        for w in product(*[list(q.get(f'b{i}',{'I':1})) for i in range(s.n)]):
            c=s.d.get(''.join(w),k(0))
            for i,l in enumerate(w): c=c*q.get(f'b{i}',{'I':1})[l]
            t=t+c
        return t
    def look(s,i,l,e,q=None):            # ideal look at letter l of body i, answer e; weight kept in s.d
        o={}
        for w,c in s.d.items():
            if w[i] in ('I',l):
                for m in ('I',l): u=put(w,i,m); o[u]=o.get(u,k(0))+c*h*(1 if m==w[i] else e)
        s.d=o; return s
B={'I':1,'X':0,'Y':0,'Z':1}; A0={'I':1,'X':r,'Y':0,'Z':h}; q0={'X':r,'Z':h}; q2={'X':-r,'Z':h}; Z={'Z':1}
def uncopied(kd):
    m=lambda:St(kd,A0,B,A0).con(0,1); g=m().con(2,1); a=m()
    return a.av(b0=q0,b1=Z)+a.av(b0=q2,b1=Z)+g.av(b0=q0,b2=q0)-g.av(b0=q2,b2=q0)
yes=lambda s,i,q:(s.av()+s.av(**{f'b{i}':q}))*h
print("world    S; p; p' (look at X beside the couple, groups yes/no); p' built: helper meets device, says 'no' (share), body back 'yes' (share); contact,device turned 60,contact; four contacts in a row")
for kd in (None,'last','mutual','third','turned'):
    p=yes(St(kd,A0,B).con(0,1).con(0,1),0,q0)
    gr=[]
    for e in (1,-1):
        s=St(kd,A0,B).con(0,1).look(1,'X',e)
        if kd=='mutual': s.T[1]=None     # the look is an act on the device
        gr.append(yes(s.con(0,1),0,q0))
    s=St(kd,A0,B,A0).con(0,1).con(2,1)   # helper 2 (yes along 0) as body, device 1; helper asked along 0: no
    no=(s.av()-s.av(b2=q0))*h
    s.con(0,1); both=(s.av()+s.av(b0=q0)-s.av(b2=q0)-s.av(b0=q0,b2=q0))*F(1,4)
    t=yes(St(kd,A0,B).con(0,1).turn(1).con(0,1),0,q0); X0={'I':1,'X':1,'Y':0,'Z':0}
    t2=yes(St(kd,X0,B).con(0,1).turn(1).con(0,1),0,{'X':1})
    f=St(kd,A0,B)
    for _ in range(4): f.con(0,1)
    print(f"{str(kd):8} {uncopied(kd)}; {p}; {gr} ; {no}, {both}; from 0: {t}, from crosswise: {t2}; four: {yes(f,0,q0)}")
print("blank device replaced by a fair mixture (quantum theory, no record): S, p, p':")
M={'I':1,'X':0,'Y':0,'Z':0}
a=St(None,A0,M,A0).con(0,1); g=St(None,A0,M,A0).con(0,1).con(2,1)
print("  ",a.av(b0=q0,b1=Z)+a.av(b0=q2,b1=Z)+g.av(b0=q0,b2=q0)-g.av(b0=q2,b2=q0), yes(St(None,A0,M).con(0,1).con(0,1),0,q0), [yes(St(None,A0,M).con(0,1).look(1,'X',e).con(0,1),0,q0) for e in(1,-1)])
# JT's list: which worlds does "p = 1 and no unseen note" exclude beyond "p = 1" and "S > 2"? (entries copied from the table of JT/REPORT.md, sections 1 and 4)
p1=set("ages lossy positive seal reciprocal key control 16x16 names W_t".split())   # p not 1, or the calibrated contact is missing
U=set("logs2 hand locks ages lossy reciprocal balls positive waves key dial10".split())
everything=p1|U|{"loop"}
print("JT list:",len(everything),"; p = 1 or U fails:",len((p1|U)-{"W_t"}),"; left:",sorted(everything-((p1|U)-{"W_t"})))
