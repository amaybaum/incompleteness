# independent replay (unbounded dictionaries, 3 periods) and identity under 48 symmetries, sign, phase, with and without time reversal
import sys,itertools
from split import step,split
def rd(fn):
    out=[]
    for l in open(fn):
        h,c=l.split('|');h=h.split();c=list(map(int,c.split()));a={};b={}
        for g in range(0,len(c),5):(b if c[g] else a)[tuple(c[g+1:g+4])]=c[g+4]
        out.append((int(h[0]),tuple(map(int,h[11:14])),a,b))
    return out
SY=[(p,s) for p in itertools.permutations(range(3)) for s in itertools.product((1,-1),repeat=3)]
def can(a,b):
    best=None;c=[(0,p,v) for p,v in a.items()]+[(1,p,v) for p,v in b.items()]
    for P,s in SY:
        e=[(t,p[P[0]]*s[0],p[P[1]]*s[1],p[P[2]]*s[2],v) for t,p,v in c];m=[min(x[i] for x in e) for i in (1,2,3)]
        for g in (1,-1):
            k=tuple(sorted((t,x-m[0],y-m[1],z-m[2],g*v) for t,x,y,z,v in e))
            if best is None or k<best:best=k
    return best
def ident(a,b,T,rev):
    ks=[]
    for t in range(T):
        ks.append(can(a,b));
        if rev:ks.append(can(b,a))
        a,b=step(a,b)
    return min(ks)
if __name__!="__main__": sys.argv=sys.argv[:1]
F={};Fr={}
for fn in sys.argv[1:]:
    ok=n=new=0
    for i,(T,d,a,b) in enumerate(rd(fn)):
        if len(split(a,b,T))>1: continue
        n+=1;x,y=a,b;good=True
        for r in range(1,4):
            for _ in range(T):x,y=step(x,y)
            g=lambda u:{tuple(p[q]+r*d[q] for q in range(3)):v for p,v in u.items()}
            good&=(x==g(a) and y==g(b))
        ok+=good;k=ident(a,b,T,0)
        if k not in F:F[k]=(fn,i);new+=1;print('new in',fn,i,'cells at start',len(a)+len(b),'d',d,'T',T) if fn!=sys.argv[1] else 0
        Fr[ident(a,b,T,1)]=1
    print(fn,'single movers',n,'replay ok',ok,'new',new,'| total distinct',len(F),', if time reversal counts as same',len(Fr))
