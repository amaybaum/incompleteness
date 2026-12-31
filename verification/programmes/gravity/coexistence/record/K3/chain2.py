from chain import *
import sys
def hop(c,r,t0,d,e,g,straight):
    m=t0+g;M=add(c,d)
    s=[add(c,d,2),add(M,e)] if straight in(0,1) else [add(M,e),add(M,e,-1)]
    f=[at(x,m,r+m,-1) for x in s]
    return f,(s[0]),r-2,m+2
def period(c,r,t,hops,g,h,e=(1,0),d=(0,-1),gh=4):
    F=[]
    f,c,r,t=cyc(c,r,t,d,e,g,h);F+=f
    for (dd,ee,st) in hops:
        f,c,r,t=hop(c,r,t,dd,ee,gh,st);F+=f
    return F,c,r,t
if __name__=='__main__':
    d=(0,-1)
    ch=[((0,-1),(1,0),0),((0,-1),(-1,0),0),((1,0),(0,1),0),((1,0),(0,-1),0),((0,-1),(1,0),2),((0,-1),(-1,0),2)]
    import itertools,time
    t0=time.time()
    for n in(1,2,3,4):
      for hs in itertools.product(ch,repeat=n):
        for g,h in((4,8),(8,12)):
          for gh in(4,8):
            c,r,t=(0,0),0,0;F=[];ok=0
            for k in range(4):
                f,c,r,t=period(c,r,t,hs,g,h,gh=gh);F+=f
                q=test(F,c,r,t+40)
                if not q: break
                ok=k+1
            if ok>=2: print(ok,hs,(g,h,gh),q,c,r,t,flush=True)
        if time.time()-t0>100: raise SystemExit
