"""Final candidate schedules and full-field cross-menu interventions."""
from tests import *

warm={
29:((26,(0,1,-3),1),),
33:((30,(1,2,-1),-3),(31,(1,3,-1),1),(32,(0,3,-3),-1)),
41:((39,(0,3,-2),-1),(39,(1,2,-2),3),(40,(0,3,-3),3),
    (40,(1,0,-3),-3),(40,(1,2,-3),-3),(40,(1,3,-4),-2),
    (40,(2,3,-3),3),(40,(1,3,-2),-1))}
controls={29:((4,0,0,0,0,0),4,(0,4,4,0,4)),
          33:((4,0,0,0,0,0),4,(0,5,6,0,7)),
          41:((4,7,0,0,2,0),3,(0,0,0,3,6))}
from blank import prepare


def audit(base,t):
    h=prepare(base,t,warm[t])
    a,s,b=controls[t]
    x=np.stack([h[t]]*2)
    x[(...,)+K]=np.array([3,4])[:,None]
    add(x,ports,a)
    y=step(h[t-1],x)
    add(y,[N]+side,[s]+list(b))
    c=(1+sum(val(x,p) for p in ports[1:])-3*val(h[t-1],N))%24
    H=(1+sum(val(y,p) for p in side)-3*val(x,L))%24
    assert (c[0]==c[1]).all() and (H[0]==H[1]).all()
    m=val(y,N)
    assert set(m[0])<={0,1} and set(m[1])<={6,7}
    z=step(x,y)
    current=val(z,L)[val(h[t],K)-3,np.arange(4)]
    assert np.array_equal(current<4,val(base[t],K)==(4 if t==29 else 3))
    print(t,'contacts',len(warm[t])+sum(w!=0 for w in a+b)+1,
          'C',list(map(int,c[0])),'H',list(map(int,H[0])),
          'memory',*map(word,m),'action',*map(word,val(z,L)),
          'natural',word(current))
    for valM in (0,1,6,7):
        z1,z2=x.copy(),y.copy()
        z1[(...,)+K]=3
        z2[(...,)+K]=3
        z2[(...,)+N]=valM
        w=step(z1,z2)
        guard(w)
        assert (val(w,L)<4).tolist()==[[((valM>=6)==(t==29))]*4]*2
        print(' M',valM,*map(word,val(w,L)))


if __name__=='__main__':
    h=stationary()
    for t in expected:
        audit(h,t)
