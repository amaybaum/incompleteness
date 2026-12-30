"""Independent exact check (shares no code with design2/simp). Unlimited lattice; world = ones except zeros; outside the cube |x|,|y|,|z|<=3 each
coordinate is reduced by period 2 into -3..3. T=1 (resting). usage: verify.py simp.json"""
import sys,json
d=json.load(open(sys.argv[1]));K={k for k in range(7) if d['mask']>>k&1};Z=set(map(tuple,d['zeros']));Q=[tuple(q) for q in d['Q']]
def red(v):
    if v>3: return 2+(v&1)
    if v<-3: return -2-(v&1)
    return v
A=lambda x,y,z:0 if (red(x),red(y),red(z)) in Z else 1
def nb(c):
    x,y,z=c;yield x+1,y,z;yield x-1,y,z;yield x,y+1,z;yield x,y-1,z;yield x,y,z+1;yield x,y,z-1
Qs=set(Q);B=lambda x,y,z:A(x,y,z)^((x,y,z) in Qs)
R=range(-5,6)
for nm,V in (('A',A),('B',B)):
    bad=[(x,y,z) for x in R for y in R for z in R if sum(V(*c) for c in nb((x,y,z))) in K];print(nm,'rests:',not bad)   # -5..5 contains every type of surroundings
print('store values A',[A(*q) for q in Q],'B',[B(*q) for q in Q])
def run(V,dmg,par,T):  # par: parity of cells just about to be READ; damage set over all cells; the other half is updated
    D=set(dmg);H=[frozenset(D)]
    for t in range(T):
        c=set()
        for p in D:
            if (sum(p)+t)%2==par: c.update(nb(p))
        ch=[p for p in c if (sum(V(*q)^(q in D) for q in nb(p)) in K)!=(sum(V(*q) for q in nb(p)) in K)]
        D^=set(ch);H.append(frozenset(D))
    return H
def fate(H,t0=24):
    """leaves for ever: at t0 and t0+2 the damage is the union of groups each shifted by a period-2 step outward, all beyond coordinate 5"""
    X,Y=H[t0],H[t0+4]
    return X,Y
for nm,V in (('A',A),('B',B)):
    for q in Q:
        H=run(V,[q],sum(q)%2,40)
        last=max(t for t,h in enumerate(H) if h&Qs)
        near=max(t for t,h in enumerate(H) if any(max(map(abs,c))<=5 for c in h))
        # each far damaged cell pair: shift by 2 along its line per 2 ticks
        ok=True
        for t in range(near+1,38):
            sh=set()
            for c in H[t]:
                i=max(range(3),key=lambda i:abs(c[i]));e=list(c);e[i]+=2 if c[i]>0 else -2;sh.add(tuple(e))
            ok&=sh==H[t+2]
        print(nm,'flip',q,'store right from tick',last+1,'| nothing within 5 from tick',near+1,'| then exact shift by 2 per 2 ticks:',ok,'| damage at',near+1,sorted(H[near+1]))
# late flip (after own update, before being read) = same case in resting medium. Now flips of every other cell near the store
from collections import Counter
cn=Counter();ex={}
for nm,V in (('A',A),('B',B)):
    for x in range(-3,4):
        for y in range(-3,4):
            for z in range(-3,4):
                if (x,y,z) in Qs: continue
                H=run(V,[(x,y,z)],(x+y+z)%2,40)
                w=any(H[t]&Qs for t in range(30,41));n=[c for c in H[40] if max(map(abs,c))<=5];k=('value wrong late' if w else 'value right late')+(', nothing left near' if not n else ', other cells stay changed')
                cn[k]+=1;ex.setdefault(k,[]).append((nm,x,y,z))
for k in cn: print(cn[k],k,ex[k][:8] if 'wrong' in k else '')
