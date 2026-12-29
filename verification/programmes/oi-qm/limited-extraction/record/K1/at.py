from ri1 import *
def run(build,T):
    H={};fin={}
    for x,p in product((0,1),repeat=2):
        w,names=build(x,p);h=[w.vis()]
        for t in range(T): w.step();h.append(w.vis())
        assert not getattr(w,'hot',False)
        H[tuple(h)]=1;fin[x,p]={k:(w.x[i] if w.s[i] is None else (w.x[i],w.s[i])) for k,i in names.items()}
    return len(H),fin
# 1. every particle starts at height <=0; catcher C and turner T climb by themselves; two lights
def prep(x,p,catch=True):
    w=W();n={}
    n['carrier']=w.add((-20,0),(1,0),x=x,slot=p)
    w.add((0,-40),(0,2)); w.add((0,-52),(0,2))
    if catch: n['C']=w.add((0,-16),(0,1),x=0); n['T']=w.add((0,0),(0,1),(0,0),x=1) if 0 else w.add((0,0),(0,1),(0,0),x=1)
    assert all(z[1]<=0 for z in w.z); return w,n
print("prepared from behind:",run(prep,30)); print("  control without C,T:",run(lambda x,p:prep(x,p,False),30)[0],"histories")
# 2. carrier = head of a two-chain (bond upwards), its step is 4 although its slot sum is not fast
def comove(x,p,l=(0,2),turner=True):
    w=W();n={}
    h=w.add((0,0),(0,2),l,x=x,slot=p); k=w.add((0,-5+2),(0,0),(0,0),x=1); w.bond(k,h,(0,5)); n['carrier']=h
    n['light1']=w.add((0,0),(0,2)); return w,n
for l in((0,2),(0,0)):
    w,n=comove(0,1,l); print("chain head with lam",l,"flags of carrier per step (F=full):",end=' ')
    for t in range(6): print('F' if w.s[n['carrier']] is not None else 'bare',w.z[n['carrier']],'light',w.z[n['light1']],end=' | '); w.step()
    print()
def two(x,p,second=True): # after re-joining: turner meets the head, then a second light: both digits in the history
    w,n=comove(x,p); return w,n
print("histories seen by step 1:",run(two,1)[0],"; final carrier after 3 steps:",run(two,3)[1])
# 3. own machine, light turned by 90 degrees
def own(x,p):
    w=W();n={'O':w.add((0,0),x=0)};ch=[w.add((10+5*i,0),x=1) for i in range(4)]
    for i in range(3): w.bond(ch[i],ch[i+1])
    n['chain3']=ch[2]; n['carrier']=w.add((-4,0),(1,0),x=x,slot=p); w.add((-20,0),(2,0)); return w,n
print("light along the chain:",run(own,14))
