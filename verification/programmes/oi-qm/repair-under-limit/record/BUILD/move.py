import numpy as np, random, collections, itertools
import law as Lw
q=3; G=Lw.G
TJ=np.full(81,-1); TA=np.zeros(81,int); TB=np.zeros(81,int)
for s,(j,a,b) in Lw.TAB.items():
    i=s[0]+3*s[1]+9*s[2]+27*s[3]; TJ[i],TA[i],TB[i]=j,a,b
# species: 0 pair (role 0-4 cell; 10-17 probe kind k, round e; 20 questioner; 21 adder) digits c,x,p | 1 token digit d, count | 2 carrier digits r0..r7, count | 3 disturber digits a,b
class World:
    def __init__(s,parts,B,T=None,ringy=None,lin=False,ringx=None):
        s.sp=np.array([a[0] for a in parts]); s.ro=np.array([a[1] for a in parts]); s.pos=np.array([a[2] for a in parts],np.int64); s.v=np.array([a[3] for a in parts],np.int64)
        s.n=np.array([a[4] for a in parts],np.int64); s.F=np.zeros((len(parts),8,B),np.int8); s.T=T; s.ringy=ringy; s.ringx=ringx; s.lin=lin; s.facts=[]; s.t=0; s.badback=False
        for i,a in enumerate(parts):
            for f,d in enumerate(a[5]): s.F[i,f]=d
    def count(s,i,sg):
        s.n[i]+=sg
        if s.T and s.sp[i]==1: s.n[i]%=s.T
    def add(s,i,f,w,m=1):  s.F[i,f]=(s.F[i,f]+m*w)%q
    def val(s,a): return a[:1] if s.lin else a
    def cadd(s,i,f,w):     # add facts-dependent amount: in linear mode only the value changes
        if s.lin: s.F[i,f,0]=(s.F[i,f,0]+w[0])%q
        else: s.F[i,f]=(s.F[i,f]+w)%q
    def turn(s,i,c,back):
        x,p=s.F[i,1].copy(),s.F[i,2].copy(); c=int(c[0]) if s.lin else c
        if not back: X=np.where(c==1,p,np.where(c==2,x+p,x)); P=np.where(c==1,-x,p)
        else: X=np.where(c==1,-p,np.where(c==2,x-p,x)); P=np.where(c==1,x,p)
        s.F[i,1],s.F[i,2]=X%q,P%q
    def act(s,k,a,b,back):
        F=s.F; sg=-1 if back else 1; ro=s.ro
        if k==1: s.add(b,1,F[a,0],sg); s.add(b,2,F[a,1],sg)                                   # disturber a, cell b
        elif k==2:                                                                              # probe a, cell b
            g=G[(ro[a]-10)%4][ro[b]]; al,be=-g[1],g[0]
            s.F[a,1]=(F[a,1]+sg*(al*F[b,1]+be*F[b,2]))%q; w=F[a,2].copy(); s.add(b,1,w,sg*be); s.add(b,2,w,-sg*al)
        elif k==3: s.turn(b,s.val(F[a,0]),back)                                                 # questioner a, cell b
        elif k==4: s.add(a,0,F[b,0],sg)                                                         # adder a, cell b
        elif k==5:                                                                              # token a, pair b
            if back: s.count(a,-1)
            if s.n[a]==0:
                w=F[a,0].copy(); F[a,0]=F[b,2]; F[b,2]=w; s.add(b,0,F[b,1],sg)
                if not back: s.facts.append((s.t,b,F[b,0].copy()))
            if not back: s.count(a,1)
        elif k==6:                                                                              # carrier a, probe b
            if s.n[a]==0:
                f=ro[b]-10
                if back: F[a,f],F[b,0]=F[b,0].copy(),F[a,f].copy(); s.add(b,1,F[b,0],1)
                else: s.add(b,1,F[b,0],-1); F[a,f],F[b,0]=F[b,0].copy(),F[a,f].copy()
        elif k==7:                                                                              # carrier a, cell b
            r=s.val(F[a].T).T.astype(int) if not s.lin else F[a,:,:1].astype(int)
            i0=r[0]+3*r[1]+9*r[2]+27*r[3]; i1=r[4]+3*r[5]+9*r[6]+27*r[7]; ok=(i0==i1)&(TJ[i0]==ro[b])
            s.cadd(b,1,(-sg*TA[i0]*ok)); s.cadd(b,2,(-sg*TB[i0]*ok)); s.count(a,sg)
    def cls(s,k,L):
        A={1:lambda i:s.sp[i]==3,2:lambda i:s.sp[i]==0 and 10<=s.ro[i]<18,3:lambda i:s.sp[i]==0 and s.ro[i]==20,4:lambda i:s.sp[i]==0 and s.ro[i]==21,5:lambda i:s.sp[i]==1,6:lambda i:s.sp[i]==2,7:lambda i:s.sp[i]==2}[k]
        Bf={5:lambda i:s.sp[i]==0,6:lambda i:s.sp[i]==0 and 10<=s.ro[i]<18}.get(k,lambda i:s.sp[i]==0 and s.ro[i]<5)
        a=[i for i in L if A(i)]; b=[i for i in L if Bf(i)]
        return (a[0],b[0]) if len(a)==1 and len(b)==1 else None
    def contact(s,back=False):
        code=(s.pos[:,0]+10**6)*10**7+s.pos[:,1]+10**6; o=np.argsort(code,kind='stable'); c=code[o]; e=np.nonzero(c[1:]==c[:-1])[0]
        if not len(e): return
        sites=collections.defaultdict(set)
        for i in e: sites[int(c[i])]|={int(o[i]),int(o[i+1])}
        ks=range(1,8) if not back or s.badback else range(7,0,-1)
        for L in sites.values():
            for k in ks:
                m=s.cls(k,sorted(L))
                if m: s.act(k,*m,back)
    def wrap(s):      # only the columns named in ringx are closed into rings of length ringy
        if s.ringy:
            m=np.isin(s.pos[:,0],s.ringx)&(s.sp==1); s.pos[m,1]=(s.pos[m,1]+s.ringy//2)%s.ringy-s.ringy//2
    def step(s):
        s.contact(); s.pos+=s.v; s.t+=1
        s.wrap()
    def back(s):
        s.pos-=s.v; s.t-=1
        s.wrap()
        s.contact(True)
P0=32
def build(M,rnd,contents,dist=(),fresh=None,question=True,tokring=None,shiftdig=None):
    """M cycles; dist = list of (time,cell,a,b); rnd() gives an unknown digit (array); fresh = number of cycles with token supply"""
    W=[(0,j,(j,0),(0,0),0,[0,contents[2*j],contents[2*j+1]]) for j in range(5)]
    for m in range(M):
        a=[P0*m+10+2*i for i in range(8)]
        for i in range(8):
            W.append((0,10+i,(-a[i],0),(1,0),0,[0,0,rnd()]))
            if (fresh is None or m<fresh) and tokring is None: W.append((1,0,(6,a[i]+6),(0,-1),0,[rnd()]))
        W.append((2,0,(a[7]+14,0),(-1,0),0,[0]*8))
    if tokring:
        for i in range(8): W.append((1,0,(6,10+2*i+6),(0,-1),0,[rnd()]))
    for (t,j,a,b) in dist: W.append((3,0,(j,t),(0,-1),0,[a,b]))
    if question:
        T=P0*M+10
        W.append((0,20,(-T,0),(1,0),0,[0,rnd(),rnd()])); W.append((1,0,(-3,T-3),(0,-1),0,[rnd()]))
        for j in range(5): W.append((1,0,(j,T+8),(0,-1),0,[rnd()]))
        W.append((0,21,(-(T+12),0),(1,0),0,[0,0,rnd()]))
    return W
END=lambda M:P0*M+10+12+6
def late_ok(w,contents):
    iq=int(np.nonzero((w.sp==0)&(w.ro==20))[0][0]); ia=int(np.nonzero((w.sp==0)&(w.ro==21))[0][0]); c=next(f[2] for f in w.facts if f[1]==iq).astype(int)      # the digit when it was read (a ring token may touch the questioner later)
    X=sum(np.asarray(contents[2*j]).astype(int) for j in range(5))%3; P=sum(np.asarray(contents[2*j+1]).astype(int) for j in range(5))%3
    return w.F[ia,0]==np.where(c==0,X,np.where(c==1,P,(X+P)%3)),c
