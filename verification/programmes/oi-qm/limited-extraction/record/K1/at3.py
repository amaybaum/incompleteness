from at import *
print('---')
def srch():
    for X in range(5,45):
        for t2 in range(9,40):
            def b(x,p):
                w,n=own(x,p); w.add((X,-4*t2),(0,2)); return w,n
            try: k,f=run(b,t2+3)
            except AssertionError: continue
            if k==4: return X,t2,f
print("own machine parts, light along the chain + one more light up column X at step t:",srch())
def b2(x,p,y0,r,l,l0,tr=True):
    w,n=comove(x,p)
    if tr: w.add((0,y0),r,l,x=1)
    w.add((0,l0),(0,2)); return w,n
def behindok(*a): # at every slot exchange that leaves a light full, everybody else (not the carrier) is strictly lower; the light then flies free
    w,n=b2(0,1,*a)
    lights=(n['light1'],len(w.z)-1); T=30
    for t in range(T):
        full=[q is not None for q in w.s]; z=list(w.z); w.step()
        for f in lights:
            if w.s[f] is not None and not full[f] and any(z[i][1]>=z[f][1] for i in range(len(z)) if i not in(f,n['carrier'])and not(i in lights and z[i][1]>z[f][1])): return False
    return True
hit=None
for r,l in(((0,1),(0,2)),((0,2),(0,1)),((0,1),(0,1)),((0,1),(0,0)),((0,0),(0,1))):
    for y0 in range(-1,-40,-1):
        for l0 in range(-4,-100,-1):
            a=(y0,r,l,l0)
            try: k,f=run(lambda x,p:b2(x,p,*a),30)
            except AssertionError: continue
            if k==4 and behindok(*a): hit=(a,k,f);break
        if hit:break
    if hit:break
print("chain head:",hit)
if hit:
    print("   control, no turner:",run(lambda x,p:b2(x,p,*hit[0],False),30)[0],"histories")
    w,n=b2(1,0,*hit[0]);
    for t in range(30):
        a=w.vis()[3];w.step()
        if w.vis()[3]!=a: print("  t",t+1,"(head, tail, light1, turner, light2):",w.vis()[3],"heights",[z[1] for z in w.z])
