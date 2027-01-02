from itertools import product
from fractions import Fraction as F
U=list(product((0,1),repeat=2))
def close(start,moves,ins,name):
    seen={start};q=[start];best=0
    while q:
        s=q.pop();c={}
        for i,z in zip(ins,s): d=c.setdefault(z,{});d[i[0]]=d.get(i[0],0)+1
        best=max(best,F(sum(max(v.values()) for v in c.values()),len(ins)))
        for m in moves:
            y=tuple(m(i,z) for i,z in zip(ins,s))
            if y not in seen: seen.add(y);q.append(y)
    print(name,"best chance to name both bits, all words:",best,"| tables",len(seen))
# equal copies k, one clean + two unknown cells; every contact gentle
def eq(k,clean):
    n=3;ins=[(u,(0,)*clean+d) for u in U for d in product((0,1),repeat=n-clean)];rec=lambda u:[u]*k
    set_=lambda z,j,v:z[:j]+(v,)+z[j+1:]
    mv=[lambda i,z,c=c,s=s,j=j:set_(z,j,z[j]^rec(i[0])[c][s]) for c in range(k) for s in(0,1) for j in range(n)]+[lambda i,z,a=a,b=b:set_(z,b,z[b]^z[a]) for a in range(n) for b in range(n) if a!=b]
    close(tuple(i[1] for i in ins),mv,ins,"%d equal copies, %d clean cells of 3:"%(k,clean))
eq(1,1);eq(50,1);eq(1,2)
# asks work only while every other result cell in reach is blank; results copyable. cell: None or (s,v)
def bl(n,block):
    ins=[(u,) for u in U]
    def ask(s,j):
        def f(i,z):
            if block and any(z[k] is not None for k in range(n) if k!=j): return z
            r=(s,i[0][s]);w=list(z)
            if z[j] is None:w[j]=r
            elif z[j]==r:w[j]=None
            return tuple(w)
        return f
    def cp(a,b):
        def f(i,z):
            if z[a] is None:return z
            w=list(z)
            if z[b] is None:w[b]=z[a]
            elif z[b]==z[a]:w[b]=None
            return tuple(w)
        return f
    close(((None,)*n,)*4,[ask(s,j) for s in(0,1) for j in range(n)]+[cp(a,b) for a in range(n) for b in range(n) if a!=b],ins,("blocking " if block else "control, no blocking ")+"n=%d clean cells:"%n)
bl(3,True);bl(4,True);bl(3,False)
