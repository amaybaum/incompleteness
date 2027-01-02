"""compact reading gate: one resting oscillator cell beside a finite guided wire delays a guided pulse by 8 ticks."""
from g3 import *
def gate(cells,w0=-40,w1=62,K=9,t1=150,lag=2,err=None):
    bx=Box(-K,K,-K,K,w0,w1)
    G=[(-1,1,w0+2,w1-2,1,0),(1,-1,w0+2,w1-2,1,0)]
    osc=G+[(x,y,w,w,s,x+y) for x,y,w,s in cells]
    f=lambda t: bx.field(osc,[(0,0,'R',lag,1)],t)
    t=-70;a,b=f(t-1),f(t); mx=0
    if err: b=b.copy(); b[err[0]-bx.o[0],err[1]-bx.o[1],err[2]-bx.o[2]]+=1
    while t<t1:
        a,b=step3(a,b);t+=1; mx=max(mx,abs(b).max())
        if mx>30: return None,mx
    g0,g1=bx.field(osc,[],t-1),bx.field(osc,[],t)
    r=findlag(bx,a-g0,b-g1,t,0,0); da=a-g0;db=b-g1; da[K,K]=0;db[K,K]=0
    return r,int(mx),bool((da==0).all() and (db==0).all())
if __name__=="__main__":
    print('empty',gate([]))
    for x,y in ((1,1),(-1,-1),(1,0),(2,0),(0,2),(2,-1)):
        for s in (1,-1): print((x,y,1,s),gate([(x,y,1,s)]))
    print('two',gate([(1,1,1,1),(1,1,12,1)]),'both sides',gate([(1,1,1,1),(-1,-1,1,1)]))
    print('wrong phase pulse',gate([],lag=0))
    print('one-level error beside', gate([],err=(1,0,5)), 'on guide',gate([],err=(1,-1,5)),'far',gate([],err=(4,4,5)))
