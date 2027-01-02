# search: hop sequences for which ONE wrong copy in EVERY period (any of the three, any mixture) is corrected
from refresh import *
import sys,time,itertools
def build2(n,hs,g,h,gh):
    c,r,t=(0,0),0,0;F=[];st=[(c,r,t)]
    for k in range(n):
        f,c,r,t=period(c,r,t,hs,g,h,gh=gh);F+=f;st.append((c,r,t))
    return F,st
def fault2(kinds,st,g,h):
    new,old={},{}
    for k,(c,r,t) in zip(kinds,st):
        if k=='-':continue
        tv=t+g+h+2;z=r+t+g+h;co={'p':(c[0]+1,c[1]-1),'q':(c[0]-1,c[1]-1),'l':c}
        new.setdefault(tv,[]).append((*co[k],z))
        if k in'pq':old.setdefault(tv,[]).append((*co[k],z-1))
    return new,old
def good(msg,F,st,kinds,g,h,every=False):
    f=fault2(kinds,st,g,h)
    for s in (st[1:] if every else st[-1:]):
        if has(*run(msg,F,s[2],*f),s[2],*s[:2])!=bool(msg): return False
    return True
if __name__=='__main__':
    ch=[((0,-1),(1,0),0),((0,-1),(-1,0),0),((1,0),(0,1),0),((1,0),(0,-1),0),((-1,0),(0,-1),0),((0,-1),(1,0),2),((0,-1),(-1,0),2)]
    T0=time.time();tried=0;clean=0
    lo,hi=int(sys.argv[1]),int(sys.argv[2])
    for n in range(lo,hi+1):
      for hs in itertools.product(ch,repeat=n):
        for g,h,gh in((4,8,4),(8,16,8)):
            tried+=1
            F,st=build2(3,hs,g,h,gh)
            if not good(1,F,st,'---',g,h) or not good(0,F,st,'---',g,h): continue
            clean+=1
            if not all(good(m,F[:len(F)//3*2],st[:3],k+'-',g,h) for k in'pql' for m in(1,0)): continue
            if all(good(m,F,st,ks,g,h,True) for ks in('ppp','qqq','lll','pql','lqp') for m in(1,0)): print('FOUND',hs,(g,h,gh),flush=True)
        if time.time()-T0>85: print('stopped at',n,hs);break
    print('tried',tried,'clean',clean,'%.0f s'%(time.time()-T0))
