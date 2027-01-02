"""Own check of the critic's points. Usage: python3 recheck.py DA2_FOLDER"""
import itertools,collections,sys,os,io,contextlib
here=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[sys.argv[1],here]
B=(0,1); P=itertools.product
# 1. the one-bit condition on contact tables, against the survivors of the first family
C=list(P(B,B)); par=[bin(x).count('1')&1 for x in range(16)]
def good(k):
    R=[k>>4*b&15 for b in range(4)]
    f=lambda c,d:tuple(par[r&(c[0]|c[1]<<1|d[0]<<2|d[1]<<3)] for r in R)
    for role in (0,1):
        g=(lambda c,m:f(c,m)) if role==0 else (lambda c,m:f(m,c))
        for m in C:
            o={c:g(c,m) for c in C}
            one=all(o[u,0]==o[u,1] for u in B) or all(o[0,v]==o[1,v] for v in B)
            whole=any(len({o[c][2-2*t:4-2*t] for c in C})==1 and any(all((o[c][2*t]^x,o[c][2*t+1]^y)==(c if not w else c[::-1]) for c in C) for w,x,y in P(B,B,B)) for t in B)
            if not(one or whole): return False
    return True
G={k for k in range(65536) if good(k)}
for n in ('10','11'): print('condition = survivors with H, file',n,':',G=={int(l.split()[0]) for l in open(os.path.join(here,'surv_%s.txt'%n))},len(G))
k=(1|4)|(2|8)<<4; print('contact (q1+q2, p1+p2) on one carrier, 0 on the other: allowed',k in G)
# 2. L* without the mark "spent"
from law import *
def lists(x,act,mark):
    c=collections.Counter()
    for d1,d2,d3 in P(range(4),repeat=3):
        w=Coarse([(0,2,(1,0)),(1,3,(0,0)),(4,5,(0,0)),(6,7,(0,0))]); val={6:d1,7:d2,8:d3}; used=set(); out=[]
        def J(i,j,m):
            if mark and m in used: return None
            v=table(x,w.g[i],val[m]) if w.p[i]==j else val[m]; w.put(i,j,v); val[m]=v; used.add(m); return v
        out.append(J(4,7,6))             # two strangers of B's, carrier 6 decides
        if act: J(0,1,8)                 # A's contact
        out.append(J(2,3,6))             # B's two halves, carrier 6 again
        c[tuple(out)]+=1
    return c
for x in (3,4):
    for mark in (True,False):
        a,b=lists(x,0,mark),lists(x,1,mark); print('L*, x =',x,', mark "spent" kept:',mark,'; difference of B\'s lists:',sum(abs(a[z]-b[z]) for z in set(a)|set(b))/2/64)
# 3. export into a cell of noise
kk=lambda s,t,e:((s[0],e),(t[0]^s[0],t[1]),s[1])
print('noise cell: one-to-one',len({kk(s,t,e) for s in C for t in C for e in B})==32)
S=0;rep=True;caught=True
for x,y in P(B,B):
    for r,ua,ub,e1,e2,e3,uc in P(B,repeat=7):
        a=(r,r);b=(r,r^x); a=a[::-1] if x else a; b=b[::-1] if y else b
        a,na,_=kk(a,(0,ua),e1); b,nb,cell=kk(b,(0,ub),e2); b2,nc,_=kk(b,(0,uc),e3)
        S+=(-1 if x&y else 1)*(-1)**(na[0]^nb[0]); rep&= nc[0]==nb[0]==b2[0]
        caught&= (nb[0]^cell)==x            # note and cell together
print('noise cell: S =',S/128,', copies repeatable',rep,', note and cell together show A\'s setting',caught)
# 4. the one history with all hidden bits free
src=open(os.path.join(here,'stage2','stage2.py')).read()
with contextlib.redirect_stdout(io.StringIO()): from zworld import W
ns={'W':W,'P':P,'B':B}; a=src.index('class Z(W)'); b=src.index('S=0\nfor x,y'); body=src[a:b]
body=body.replace('def history(x,y,r,u,r2,show=False):','def history(x,y,r,r2,h):').replace("[(r,r),(r,r),(x,u),(y,u),(0,u),(0,1-u),(1,u),(0,0),(0,1),(0,0),(0,u),(r2,r2),(r2,r2),(0,u),(0,u),(0,1),(0,u)]",
 "[(r,r),(r,r),(x,h[0]),(y,h[1]),(0,h[2]),(0,h[3]),(1,h[4]),(0,h[5]),(0,h[6]),(0,h[7]),(0,h[8]),(r2,r2),(r2,r2),(0,h[9]),(0,h[10]),(0,h[11]),(0,h[12])]")
assert 'h[12]' in body; exec(body,ns); S=n=0
for x,y in P(B,B):
    for z in P(B,repeat=15):
        a_,b_=ns['history'](x,y,z[0],z[1],z[2:]); n+=1; S+=(-1 if x&y else 1)*(-1)**(a_^b_)
print('history: runs',n,', S =',S/32768,', all side conditions right')
