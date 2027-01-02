# case (ii): G(s)=s for even s, 0 for odd s. All values even, so parities return after two ticks.
# candidate: sum of p^2+y^2 over cells whose neighbour sum is odd now AND before (there x''=-x for ever)
import numpy as np
r=np.random.default_rng(3);nb=lambda y:sum(np.roll(y,s,a) for a in(0,1) for s in(1,-1))
def E(p,y,ctl):
    m=(nb(y)%2==1) if ctl else (nb(y)%2==1)&(nb(p)%2==1)
    return int((m*(p*p+y*y)).sum())
def twin(p,y,a): return int((y*nb(p)-2*a*(y+p)).sum())
for nm,G,ctl in(("both odd",lambda s:np.where(s%2==0,s,0),0),("control: only now odd",lambda s:np.where(s%2==0,s,0),1),("control: G=s for all s",lambda s:s,0)):
    bad=0;vals=set()
    for t in range(400):
        p,y=r.integers(-4,5,(2,8,8));e=E(p,y,ctl);vals.add(e);ok=1
        for _ in range(6):p,y=y,G(nb(y))-p;ok&=E(p,y,ctl)==e
        bad+=1-ok
    print(nm,"violations",bad,"of 400; values",len(vals))
for a in(0,1):
  for off in(0,1):
    bad=0;d=set()
    for t in range(300):
        p,y=r.integers(-2,3,(2,6,6));e=twin(p,y,a);p,y=y,a+(nb(y)==2*a+off)-p;d.add(twin(p,y,a)+e)
    print("twin: E'+E takes",len(d),"values; alpha",a,"place shifted",off)
