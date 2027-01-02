"""A and C in ONE evolution. Direct 3D update independent of stripe reductions."""
import json
from pathlib import Path
from itertools import product
from collections import defaultdict
import numpy as np

DRIVES=json.loads(Path(__file__).with_name('additions.json').read_text())
R=86
cases=[(k,a,b) for k,a,b in product(range(3),range(2),range(2))]
def query(k,a,b):
    return (a,b,a^b)[k]
def code(a,b):
    return [2,4,3,1][2*a+b]
def step(x,y):
    return ((1+sum(np.roll(y,d,axis=j) for j in (1,2,3) for d in (-1,1)))//3-x)%8
def series(a,b,mode=None,sign=1,launch=0):
    d=[(-4,-4,1),(-4,-2,1),(-4,2,1),(-4,4,1),
       (-3,-3,1-a),(-3,3,1-b),(0,-4,1),(0,-2,-1),(0,2,1),(0,4,-1)]
    if mode is not None:
        d+=DRIVES[mode]
    return [(t+launch,w*sign,z) for t,w,z in d if z]
def extra(s,dirn=-1):
    return [(-6,16*s,dirn),(-6,20*s,-2*dirn)]
def raw(progs,end,retain,alter=None):
    e=defaultdict(list)
    for i,prog in enumerate(progs):
        for t,w,z in prog:
            assert -6<=t<=end and abs(w)<R-1
            for j in range(4):
                e[t].append(((i,(-j)%4,j,R+w),(-1)**j*z))
    blank=np.full((len(progs),4,4,2*R+1),3,dtype=np.int16)
    x=y=blank
    rows={}
    for t in range(-6,end+1):
        v=step(x,y) if t>-5 else blank.copy()
        for index,z in e[t]:
            v[index]=(int(v[index])+z)%8
        if alter:
            alter(v,t)
        # The outer raw layers remain exactly 3. Induction gives the infinite
        # axial extension on this finite time interval.
        assert (v[:,:,:,[0,1,-2,-1]]==3).all(),t
        if t in retain:
            rows[t]=v.copy()
        x,y=y,v
    return rows
def trace(rows,t,w):
    return rows[t][:,0,0,R+w].tolist()
def match(rows,t,w,target):
    assert trace(rows,t,w)==target,(t,w,trace(rows,t,w),target)
def main():
    assert len(DRIVES)==3 and list(map(len,DRIVES))==[99,108,104]
    assert all(all(d!=0 and t<=66 and (t+w)%2==0 for t,w,d in r) for r in DRIVES)
    assert all([u for u in script if u[0]<11]==[u for u in DRIVES[0] if u[0]<11]
               for script in DRIVES)
    q=[3+query(*c) for c in cases]
    signs=(1,-1)
    N=0
    for s in signs:
        prog=[series(a,b,k,s)+extra(s) for k,a,b in cases]
        keep=[8,9,21,22,28,35,64,65,66,138,158,159,178,179,198,199]
        r=raw(prog,199,keep)
        match(r,9,s,[3-a for k,a,b in cases])
        match(r,9,3*s,[4-b for k,a,b in cases])
        for t,w in ((21,1),(22,2),(35,3)):
            match(r,t,w*s,q)
        # Complete middle system state, no access to inputs or chosen commands.
        for t in (8,9):
            for i in range(4):
                assert np.array_equal(r[t][i::4],np.stack([r[t][i]]*3))
        ref=raw([series(1-a,1-b,None,s)+extra(s,1) for k,a,b in cases],6,[4,5,6])
        assert not np.array_equal(r[64],np.roll(ref[4],(1,-1),axis=(1,2)))
        for t in (65,66):
            assert np.array_equal(r[t],np.roll(ref[t-60],(1,-1),axis=(1,2)))
        for t in (158,178,198):
            match(r,t,16*s,[code(a,b) for k,a,b in cases])
            match(r,t+1,17*s,[3+(a^b) for k,a,b in cases])
        N+=len(cases)
        print('orientation',s,'prior at 138',trace(r,138,16*s)[:4],
              'record at 158',trace(r,158,16*s)[:4],'effect',trace(r,159,17*s)[:4])
    print('full two-slice matches, answered then archived',N)
    # Causal substitutions with all probes set on the positive orientation.
    pair=list(product([0,1],repeat=2))
    sub=[(k,a,b,u,v) for k,a,b in cases for u,v in pair]
    prog=[series(a,b,k)+extra(1) for k,a,b,u,v in sub]
    def write(row,t):
        if t==9:
            for i,(k,a,b,u,v) in enumerate(sub):
                row[i,0,0,R+1]=3-u
                row[i,0,0,R+3]=4-v
    target=[3+query(k,u,v) for k,a,b,u,v in sub]
    rr=raw(
        [[e for e in p if e[0]<=35] for p in prog],35,[21,22,35],write)
    for t,j in ((21,1),(22,2),(35,3)):
        match(rr,t,j,target)
    print('record exchanges, selected answer delivered at 21,22,35',len(sub))
    # Set the whole two-slice cut AFTER 9 has been computed. Four
    # independent pair assignments: primary / other copies, on each slice.
    # Independent here means factorial substitution, not a source hypothesis.
    tests=list(product(range(3),range(4),range(4),range(4),range(4)))
    broad=[series(0,0,k)+extra(1) for k,*_ in tests]
    taken=[]
    def overwrite(batch,t):
        if t==8:
            taken.append(batch)
        if t!=9:
            return
        for i,(k,now,other,prior,rest) in enumerate(tests):
            for j in range(4):
                sg=(-1)**j
                a,b=divmod(other if j else now,2)
                x,y=divmod(rest if j else prior,2)
                batch[i,-j%4,j,R+1]=3-sg*a
                batch[i,-j%4,j,R+3]=3+sg*(1-b)
                taken[0][i,-j%4,j,R-2]=3-sg*x
                taken[0][i,-j%4,j,R+6]=3-sg*y
    read=raw(broad,158,[21,22,35,158],overwrite)
    ans=[3+query(k,*divmod(now,2)) for k,now,*_ in tests]
    for t,w in ((21,1),(22,2),(35,3)):
        match(read,t,w,ans)
    late=trace(read,158,16)
    actual=[code(*divmod(now,2)) for k,now,*_ in tests]
    ordinary=[i for i,(_,u,v,a,b) in enumerate(tests) if u==v==a==b]
    assert len(ordinary)==12 and all(late[i]==actual[i] for i in ordinary)
    print('independent cut edits, short passes',len(ans),'late matches',
          sum(i==j for i,j in zip(late,actual)),'of',len(late))
    # Intervene at 158 and check next contact locally after the full run.
    old=raw(prog[:16],158,[157,158])
    for i,(k,a,b,u,v) in enumerate(sub[:16]):
        old[158][i,0,0,R+16]=code(u,v)
    assert step(old[157],old[158])[:,0,0,R+17].tolist()==[3+(u^v) for k,a,b,u,v in sub[:16]]
    print('record exchanges at 158, action 159',16)
    # The selectable bit can be held for 4 extra ticks relative to the original
    # script. Here test a costly wrong phase: omit those ticks.
    early=[]
    for k,a,b in cases:
        d=series(a,b,None)+extra(1)
        later=DRIVES[k]
        assert not any(24<=t<28 for t,w,x in later)
        early.append(d+[(t-4*(t>=28),w,x) for t,w,x in later])
    raw0=raw(early,155,[154,155])
    check=trace(raw0,154,16)
    assert all(len(set(check[i:i+4]))<4 for i in (0,4,8))
    print('wrong-phase joint responses at 154',check[:4],trace(raw0,155,17)[:4])

if __name__=='__main__':
    main()
