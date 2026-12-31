"""MAW-type search on general lattices (a,0,0),(b,c,0),(d,e,f): lattice must be even"""
import itertools,subprocess,sys
from sat1 import CAD,N
def mk(lat):
    a,b,c,d,e,f=lat
    def key(p):
        x,y,z=p;k=z//f;z-=k*f;x-=k*d;y-=k*e;k=y//c;y-=k*c;x-=k*b;return (x%a,y,z)
    return key
def build(lat,rules,origin_line=True,extra=None):
    key=mk(lat);a,b,c_,d,e,f=lat
    cells=[(x,y,z) for z in range(f) for y in range(c_) for x in range(a)]
    v={};cl=[]
    def V(*k): return v.setdefault(k,len(v)+1)
    for c in cells: V('s',c)
    for c in cells: rules(c,[key([p+q for p,q in zip(c,n)]) for n in N],V,cl)
    if origin_line: cl.append([V('l',(0,0,0))])
    if extra: extra(cells,key,V,cl)
    return cells,v,cl
def solve(lat,rules,tl=10,seed=0,origin_line=True,extra=None):
    cells,v,cl=build(lat,rules,origin_line,extra)
    s='p cnf %d %d\n'%(len(v),len(cl))+''.join(' '.join(map(str,c))+' 0\n' for c in cl)
    o=subprocess.run([CAD,'-q','-t',str(tl),'--seed=%d'%seed]+(['--sat'] if tl>20 else []),input=s,capture_output=True,text=True).stdout
    if 's SAT' in o:
        tr={int(a) for l in o.splitlines() if l[0]=='v' for a in l[1:].split()}
        return {k:int(i in tr) for k,i in v.items()}
    return 'UNSAT' if 's UNSAT' in o else 'UNKNOWN'
def ruleL(mode):
    """l = line cell: active, inputs = z neighbours only, sides not lines. mode 'inert': all other cells S=3; 'closed': others never flipped by line errors"""
    def f(c,n,V,cl):
        l=V('l',c)
        cl+=[[-l,V('l',n[4])],[-l,V('l',n[5])]]+[[-l,-V('l',n[i])] for i in range(4)]
        for bits in itertools.product((0,1),repeat=6):
            S=sum(bits);an=[-V('s',u) if b else V('s',u) for u,b in zip(n,bits)]
            if S<2 or S>4 : cl.append(an);continue
            if not(bits in((0,0,0,0,1,1),(1,1,1,1,0,0))): cl.append(an+[-l])
            if mode=='inert' and S!=3: cl.append(an+[l])
            if mode=='closed':
                one=[i for i in range(6) if bits[i]];zer=[i for i in range(6) if not bits[i]]
                za=4-S; ob=S-2  # allowed number of zero-valued / one-valued line neighbours
                for T in itertools.combinations(zer,za+1): cl.append(an+[l]+[-V('l',n[i]) for i in T])
                for T in itertools.combinations(one,ob+1): cl.append(an+[l]+[-V('l',n[i]) for i in T])
            if mode=='inert' and S==3:
                for P in ([i for i in range(6) if bits[i]],[i for i in range(6) if not bits[i]]):
                    for T in itertools.combinations(P,2): cl.append(an+[-V('l',n[i]) for i in T])
    return f
def lats(V,f=None):
    for a in range(2,V+1,2):
        if V%a: continue
        for c in range(1,V//a+1):
            if V//a%c: continue
            ff=V//a//c
            if f and ff not in f: continue
            for b in range(a):
                if (b+c)%2: continue
                for d in range(a):
                    for e in range(c):
                        if (d+e+ff)%2==0: yield (a,b,c,d,e,ff)
