from base import *
import sys
H=420; z=np.arange(-H,H+1); r=np.array([1,0,-1,0])
def field(osc,pul,t):
    v=np.zeros(len(z),int)
    for w,s in osc: v[w+H]+=s*r[(t-w)%4]
    for d,c,s in pul: v=v+pulse(z if d=='R' else -z,t,c,s)
    return v
def device(D): return [(0,1),(D,1),(D+1,-1),(D+5,1)]
def show(D,C,G,t1,extra=(),W=()):
    osc=device(D); p=[('R',C,1),('R',C+G,1)]+[('R',C+g,1) for g in extra]
    t=-30; a,b=field(osc,p,t-1),field(osc,p,t); hist=[]
    cur=None
    while t<t1:
        a,b=step(a,b); t+=1
        # O position: cells -12..2 pure oscillator?
        reg=slice(H-14,H+4)
        nz=[i-14 for i in np.flatnonzero((a[reg]!=0)|(b[reg]!=0))]
        st=tuple(nz) if len(nz)==1 else None
        if st and st!=cur: hist.append((t,st[0])); cur=st
    return hist,parse(z,a,b,t)
if __name__=="__main__":
    D=int(sys.argv[1]); G0=int(sys.argv[2])
    for C in (0,2):
        for G in (G0,G0+6):
            h,o=show(D,C,G,900)
            print('b1','-+'[C//2],'opp' if G%4 else 'equal',h,o)
