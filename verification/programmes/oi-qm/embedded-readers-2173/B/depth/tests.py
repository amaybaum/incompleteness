"""Full forward controlled interventions, including independent memory and bypass."""
from material import expected, stationary, step, val, K, dirs, word, guard
from packet import nbr
import numpy as np

N=(1,3,-2)
L=(1,3,-1)
ports=[K]+[nbr(N,e) for e in dirs if nbr(N,e)!=K]
side=[nbr(L,e) for e in dirs if nbr(L,e)!=N]
program={
    29:((4,0,0,0,0,0),-3,(0,1,4,4,3)),
    33:((4,0,0,0,0,4),3,(3,0,4,3,4)),
    41:((4,0,0,0,5,1),-3,(1,4,7,0,0))
}


def add(b,ps,v):
    for p,k in zip(ps,v):
        b[(...,)+p]=(b[(...,)+p]+k)%8


def action(base,t,verbose=True):
    a,s,b=program[t]
    x=np.stack([base[t]]*2)
    x[(...,)+K]=np.array([3,4])[:,None]
    add(x,ports,a)
    y=step(base[t-1],x)
    add(y,[N]+side,[s]+list(b))
    memories=val(y,N)
    sets=[set(map(int,q)) for q in memories]
    assert not (sets[0]&sets[1])
    yes,no=sets if t!=29 else sets[::-1]
    z=step(x,y)
    assert (val(z,L)<4).tolist()==[[t!=29]*4,[t==29]*4]
    target=val(base[t],K)==(4 if t==29 else 3)
    current=val(z,L)[val(base[t],K)-3,np.arange(4)]
    assert np.array_equal(current<4,target)
    if verbose:
        print('t',t,'charges',sum(k!=0 for k in a+b)+1,
              'memory raw for 3 then 4',*map(word,memories),
              'action',*map(word,val(z,L)),'natural',word(current))
    h=1+sum(val(y,p) for p in side)-3*val(x,L)
    assert (h[0]==h[1]).all()
    responses=[]
    for m in sorted(yes|no):
        # Blank the old and present source, then overwrite current memory.
        z1,z2=x.copy(),y.copy()
        z1[(...,)+K]=3
        z2[(...,)+K]=3
        z2[(...,)+N]=m
        w=step(z1,z2)
        guard(w)
        assert (val(w,L)<4).tolist()==[[m in yes]*4]*2
        responses.append(word(val(w,L)[0]))
    if verbose:
        print('yes',word(sorted(yes)),'no',word(sorted(no)),'residues',
              list(map(int,h[0]%24)),'ordered interventions',responses)
    return yes,no,h[0]%24


if __name__=='__main__':
    base=stationary()
    for t in expected:
        action(base,t)
