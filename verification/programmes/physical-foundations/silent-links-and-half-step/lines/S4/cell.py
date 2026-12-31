"""World W as a law on cells (x,y). One tick = F, a fixed map of configurations; nothing is drawn while it runs.
Alphabets (finite, the same everywhere):
 content[x]: 0 none, 1..30 direction, 31..54 'linked with relation r'      record[x]: 8 values
 plan[x,z] (z>=0): one of 30 questions, 6 comparisons with the right neighbour, move R/L, wait, 'pair of these, chosen by record[x]'
 bit[x,y] in {0,1,blank}: the partner's place, written in binary down the hidden column of x     digit[x,y] in 0..99
Tick: (1) plan and digit columns shift by one; (2) the commands now at z=0 are carried out from left to right.
A linked half reads its partner's place from its column and acts there in the same tick, at any distance.
Only (2) lets a hidden digit act, once, when it reaches y=0; no command shows or copies a digit, a relation or an address."""
from law import *
QS=L
CODE={('d',d):1+i for i,d in enumerate(L)}|{('l',r):31+i for i,r in enumerate(REL)}; DEC={v:k for k,v in CODE.items()}
class Cells:
    def __init__(s,width,plans,digits,contents,depth=12):
        s.X=width; s.c=[0]*width; s.rec=[0]*width; s.bit=[[None]*depth for _ in range(width)]
        s.plan=[list(p) for p in plans]; s.dig=[list(d) for d in digits]; s.log=[[] for _ in range(width)]
        for x,v in contents.items(): s.c[x]=CODE[v]
    def addr(s,x):
        a=0
        for y,b in enumerate(s.bit[x]):
            if b is None: break
            a|=b<<y
        return a
    def setaddr(s,x,a):
        D=len(s.bit[x]); s.bit[x]=[(a>>y)&1 if (a>>y) else None for y in range(D)]
        if a==0: s.bit[x][0]=0
    def view(s,xs):          # contents as law.py wants them
        w={}
        for x in xs:
            k=DEC[s.c[x]]; w[x]=k if k[0]=='d' else ('l',k[1],s.addr(x))
        return w
    def put(s,w):
        for x,c in w.items():
            s.c[x]=CODE[c[:2]]
            if c[0]=='l': s.setaddr(x,c[2])
            else: s.bit[x]=[None]*len(s.bit[x])
    def closed(s,xs):        # the places read by one command: own cells and at most two far ones
        out=list(xs)
        for x in xs:
            if s.c[x]>30 and s.addr(x) not in out: out.append(s.addr(x))
        return out
    def tick(s):
        cmd=[p.pop(0) if p else None for p in s.plan]; u=[d.pop(0) if d else 0 for d in s.dig]
        done=set()
        for x in range(s.X):
            c=cmd[x]
            if c and c[0]=='if': c=c[1+(s.rec[x]%2)]
            if not c or x in done: continue
            if c[0]=='q' and s.c[x]:
                w=s.view(s.closed([x])); assert len(w)<=2; r=single(w,x,QS[c[1]],u[x]); s.put(w); s.rec[x]=2 if r>0 else 1; s.log[x].append(s.rec[x])
            elif c[0]=='c' and x+1<s.X and s.c[x] and s.c[x+1]:
                w=s.view(s.closed([x,x+1])); assert len(w)<=4; r=compare(w,x,x+1,c[1],u[x]); s.put(w); s.rec[x]=3+r; s.log[x].append(s.rec[x])
            elif c[0] in 'RL':
                t=x+(1 if c[0]=='R' else -1)
                if 0<=t<s.X and s.c[x] and not s.c[t]:
                    if s.c[x]>30: s.setaddr(s.addr(x),t)          # far column rewritten
                    s.c[t],s.c[x]=s.c[x],0; s.bit[t],s.bit[x]=s.bit[x],[None]*len(s.bit[x]); s.rec[t],s.rec[x]=s.rec[x],0; done.add(t)
