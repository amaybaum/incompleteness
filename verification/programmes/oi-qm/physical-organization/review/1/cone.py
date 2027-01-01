"""Backward, raw-value point evaluator. Only the ancestors of inspected sites are needed."""
from itertools import product
from collections import Counter
from functools import cache
O=(0,0,0)
X=(1,0,0)
Y=(-1,0,0)
Z=(0,1,0)
S=(0,2,0)
U=(0,3,0)
V=(0,2,-1)
H=(0,1,1)
F,G,L=(7,5,5),(7,5,4),(7,5,3)
choice=list(product((0,1),repeat=3))

@cache
def neighbours(n,p):
    return tuple(tuple(((v+d)%n if ax==i else v) for ax,v in enumerate(p))
                 for i,d in product(range(3),[-1,1]))

def state(n,start,init,drive,override):
    def addr(p): return tuple(x%n for x in p)
    raw={(t,addr(z)):d for t,z,d in init+drive}
    forced={(t,addr(z)):d for t,z,d in override}
    @cache
    def value(t,z):
        if (t,z) in forced:
            return forced[t,z]
        v=3
        if t>=start+2:
            s=sum(value(t-1,j) for j in neighbours(n,z))
            v=(1+s)//3-value(t-2,z)
        return (v+raw.get((t,z),0))%8
    return lambda t,z:value(t,addr(z))

def initial(kind,e,b,res):
    h=H
    if kind=='sensor':
        drivers=(U,V,L)
    elif kind=='relocate':
        drivers=(U,F,L)
    else:
        h=(-2,0,0)
        drivers=((0,1,-2),(1,1,-1),(1,2,0))
    return [(-4,h,-1),(-4,Z,res),(-4,(G if kind=='sensor' else S),-b),(-3,Z,-e)] + [(-3,i,1) for i in drivers]

def ask(word):
    for i,(x,y,r) in enumerate(word):
        yield (-1+i*5,X,-x)
        yield (-1+i*5,Y,-y)
        yield (1+i*5,(X,Y)[r],4)
def hit(f,slot,d):
    return f(2+5*slot,O)==(4,2)[d[d[2]]]

def runs():
    for kind,res in product(['sensor','relocate','alternative'],range(2)):
        rows=[]
        for e,b in product(range(2),repeat=2):
            init=initial(kind,e,b,res)
            base=state(16,-4,init,[],[])
            rec,z=base(-2,S),base(-1,Z)
            asserts=(4-e if kind=='sensor' else 3+b, 3+e+b if kind=='relocate' else 4)
            assert (rec,z)==asserts
            hits=[0]*4
            for u,v in product(choice,repeat=2):
                f=state(16,-4,init,list(ask([u,v])),[])
                hits[u[2]]+=hit(f,0,u)
                hits[2+v[2]]+=hit(f,1,v)
            assert hits[:2]==[8*((2,4,3)[e+b] if kind=='relocate' else 4)]*2
            assert hits[2:]==[16*(1+res)]*2
            rows.append([e,b,rec,z,*hits])
        print(kind,'reserve',res,'[E,b,S,Z,hit counts /32]',rows)
    f=state(16,-4,initial('alternative',0,0,0),[],[])
    g=state(16,-4,initial('alternative',1,0,0),[],[])
    print('alternative nontrivial one-step E-sensitive sites',[(p,f(-2,p),g(-2,p)) for p in product(range(-2,3),repeat=3) if f(-2,p)!=g(-2,p)])
    for clamp in [3,4]:
        hits=[0,0]
        for e,d in product(range(2),choice):
            f=state(16,-4,initial('sensor',e,0,0),list(ask([d])),[(-2,S,clamp)])
            hits[d[2]]+=hit(f,0,d)
        assert hits==[7,7]
        print('fixed sensor',clamp,hits)
    hits=[0]*6
    for word in product(choice,repeat=3):
        f=state(8,-2,[(-2,Z,-1),(-1,Z,1)],list(ask(word)),[])
        for i,d in enumerate(word):
            hits[2*i+d[2]]+=hit(f,i,d)
    print('three shots out of 256',hits)
    assert hits==[256]*4+[40]*2

def front():
    c=(0,0,-1)
    p=(0,0,-2)
    for variant,clamps in [('nominal',[None,*range(8)]),('no brake',[None]),('relocate',[None])]:
        for clamp in clamps:
            hits=[0]*2
            for h,(x,y,r) in product(range(2),choice):
                init=[(-2,(0,0,-4),2*int(variant!='no brake')),(-1,c,h),(-1,(1,0,-2),-1),
                     (-1,(0,-6,0) if variant=='relocate' else (-1,0,-2),-1)]
                drive=[(0,(-2,0,0),-x),(0,(0,-2,0),-y),(2,[( -1,0,-1),(0,-1,-1)][r],1)]
                f=state(16,-2,init,drive,[] if clamp is None else [(0,p,clamp)])
                hits[r]+=f(4,O)==3+(x,y)[r]
                if variant=='nominal' and clamp is None:
                    assert (f(0,p),f(1,c),f(2,p))==(2+h,3-h,4-h)
            print(variant,'clamp',clamp,'front hits /8',hits)
            if clamp is not None:
                assert sum(hits)<=12
            elif variant=='nominal':
                assert hits==[8]*2
            elif variant=='relocate':
                assert hits==[6]*2

if __name__=='__main__':
    runs()
    front()
