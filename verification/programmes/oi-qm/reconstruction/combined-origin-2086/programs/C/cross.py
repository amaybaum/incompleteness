"""Cross rule on the square lattice, 5 bits per site: movers E,W,N,S and a resting bit s.
One tick at every site:  f=(E^W)&(N^S);  if f: s flips, movers go straight on;
                         if not f and s: E<->W, N<->S (bounce);  then every mover takes one step."""
from itertools import product
DIR={'E':(1,0),'W':(-1,0),'N':(0,1),'S':(0,-1)}; REV={'E':'W','W':'E','N':'S','S':'N'}
def collide(c):
    E,W,N,S,s=c; f=(E^W)&(N^S)
    if f: return (E,W,N,S,s^1)
    return (W,E,S,N,s) if s else c
def step(mv,st,col=collide,size=None):
    at={}
    for (x,y,d) in mv: at.setdefault((x,y),[0,0,0,0])['EWNS'.index(d)]=1
    st=set(st); out=set()
    for p,m in at.items():
        r=col((*m,int(p in st)))
        (st.add if r[4] else st.discard)(p)
        for i,d in enumerate('EWNS'):
            if r[i]:
                q=(p[0]+DIR[d][0],p[1]+DIR[d][1])
                if size: q=(q[0]%size,q[1]%size)
                out.add((*q,d))
    return out,st
def back(mv,st,col=collide,size=None):
    """exact inverse: reverse, step, reverse (the rule is symmetric under time reversal)"""
    pre=set()
    for x,y,d in mv:
        q=(x-DIR[d][0],y-DIR[d][1]); 
        if size: q=(q[0]%size,q[1]%size)
        pre.add((*q,REV[d]))
    # undo the collision: V C V
    at={}
    for (x,y,d) in pre: at.setdefault((x,y),[0,0,0,0])['EWNS'.index(d)]=1
    st=set(st); out=set()
    for p,m in at.items():
        r=col((*m,int(p in st))); (st.add if r[4] else st.discard)(p)
        for i,d in enumerate('EWNS'):
            if r[i]: out.add((*p,REV[d]))
    return out,st
D=3
def sites(D): return dict(m=(0,0),v=(0,-1),a=(0,-2),b=(D,-2),d=(D,0))
def schedule(j,h,r,D=D):
    """(name, value, direction, site, tick at that site) for one run starting at tick 0"""
    return [('j',j,'E','a',0),('clock_a',1,'N','a',0),
     ('read_a1',1,'W','a',1),('set_b',1,'N','b',D+1),
     ('read_b1',1,'N','b',D+2),('set_d',1,'E','d',D+4),
     ('h',h,'E','d',D+5),('r',r,'W','d',D+5),
     ('read_b2',1,'N','b',D+4),('unset_d',1,'E','d',D+6),
     ('read_a2',1,'W','a',5),('unset_b',1,'N','b',D+5),
     ('clock_m',1,'S','m',2*D+5),
     ('reset_a',1,'E','a',2*D+8),('reset_m',1,'E','m',2*D+9)]
def build(runs,P,D=D,tf=-9,t0=-30,drop=(),shift={}):
    q=sites(D); mv=set()
    def put(d,site,t):
        x,y=q[site]; k=t-t0; p=(x-DIR[d][0]*k,y-DIR[d][1]*k,d); assert p not in mv,(d,site,t); mv.add(p)
    put('E','v',tf); put('N','v',tf)           # two pulses that form the standing mirror v
    for i,(j,h,r) in enumerate(runs):
        for n,val,d,s,t in schedule(j,h,r,D):
            if val and n not in drop: put(d,s,t+i*P+shift.get(n,0))
    return mv,set(),t0
def play(runs,P,T,D=D,col=collide,**k):
    mv,st,t=build(runs,P,D,**k); H={t:(mv,st)}
    while t<T: mv,st=step(mv,st,col); t+=1; H[t]=(mv,st)
    return H   # H[t] = state before the collision of tick t
def good(runs,P,D=D,col=collide,**k):
    q=sites(D); T=len(runs)*P+4*D+12; H=play(runs,P,T,D,col,**k)
    for i,(j,h,r) in enumerate(runs):
        y=r if j else h; b=i*P
        if int(q['a'] in H[b+2*D+7][1])!=j: return False      # answer still kept when y arrives
        for u in range(2*D+6,2*D+10):
            if int(q['m'] in H[b+u][1])!=y: return False
    return H[T][1]=={q['v']}
