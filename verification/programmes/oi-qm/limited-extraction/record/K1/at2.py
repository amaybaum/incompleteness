from at import *
print('---')
# own machine, light along the chain, then one more light upward through the place where the old question particle stopped
w,n=own(0,1)
for t in range(12): w.step()
X=w.z[n['O']]; print("old question particle at",X,"after 12 steps, holds p turned to the front:",w.x[n['O']],w.s[n['O']])
def own2(x,p):
    w,n=own(x,p); w.add((X[0],-4*12),(0,2)); return w,n
print("own parts + one more light:",run(own2,20))
# chain head: complete double reading with everybody else strictly behind
best=None
def two2(x,p,ty=None,tv=1,ly=None):
    w,n=comove(x,p); w.add((0,ty),(0,tv) if tv==2 else (0,1),(0,0) if tv==1 else (0,1),x=1); w.add((0,ly),(0,2)); return w,n
def behind(ty,tv,ly,T):
    w,n=two2(0,0,ty,tv,ly); g=[q is None for q in w.s]; ok=True
    for t in range(T):
        z=list(w.z);w.step();h=[q is None for q in w.s]
        for f in(n['light1'],3+1):
            if f<len(h) and h[f]!=g[f] and not h[f]:
                ok&=all(z[i][1]<z[f][1] for i in range(len(z)) if i not in(f,n['carrier'],n['light1']))
        g=h
    return ok
for ty in range(-1,-30,-1):
    for ly in range(-4,-60,-4):
        try: k,f=run(lambda x,p:two2(x,p,ty,1,ly),30)
        except AssertionError: continue
        if k==4 and behind(ty,1,ly,30): best=(ty,ly,k,f);break
    if best:break
print("chain head, turner starts",best and best[0],"second light starts",best and best[1],"histories",best and best[2],best and best[3])
if best:
    w,n=two2(1,0,best[0],1,best[1])
    for t in range(24):
        a=w.vis()[3];w.step()
        if w.vis()[3]!=a: print("  t",t+1,"digits seen (chain head, tail, light1, turner, light2):",w.vis()[3],"heights",[z[1] for z in w.z])
