import sys
sys.path.insert(0,'..')
from coll import *
from deep import gliderdir,even,run
D=((1,0),(-1,0),(0,1),(0,-1));op=lambda c:c^1
def links(u,v):
    a={}
    pts=set(u)|{(p[0]+d[0],p[1]+d[1]) for p in v for d in D}
    for n in pts:
        L=[0]*4
        for c in range(4): L[op(c)]=v.get((n[0]+D[c][0],n[1]+D[c][1]),0)-u.get(n,0)
        if any(L):a[n]=L
    return a
def xstep(a,theta,stat=None):
    o={}
    for n,L in a.items():
        S=sum(L);e=sum(x*x for x in L)
        if S%2==0: out=[S//2-L[op(c)] for c in range(4)]
        elif e<=theta: out=[-L[op(c)] for c in range(4)]
        else: out=L
        if stat is not None and S%2: stat[e]=stat.get(e,0)+1
        for c in range(4):
            if out[c]: o.setdefault((n[0]+D[c][0],n[1]+D[c][1]),[0]*4)[c]=out[c]
    return o
if __name__=="__main__":
    BIG=10**9
    st={};u,v=G0;a=links(u,v);ok=True
    for t in range(16):
        a=xstep(a,BIG,st);u,v=v,step(u,v,2);ok&=(a==links(u,v))
    print("glider: X=W",ok,"odd-S local energies",dict(sorted(st.items())),"E in links",sum(x*x for L in a.values() for x in L))
    for name in('single','bar'):
        tu,tv=targets[name];st={};n=0;bad=0
        for sgx in(1,-1):
          for sgy in(1,-1):
            for off in range(-5,6):
              for ph in range(8):
                for m in(1,-1):
                    Dd=12 if off%2==0 else 13;a0=(Dd+off)//2
                    g=gliderdir(-sgx*a0,-sgy*(Dd-a0),sgx,sgy,m,ph)
                    if not even(g):continue
                    u=add(tu,g[0]);v=add(tv,g[1]);a=links(u,v);n+=1
                    for t in range(130): a=xstep(a,BIG,st);u,v=v,step(u,v,2)
                    bad+=(a!=links(u,v))
        print(name,"collisions",n,"X!=W",bad,"odd-S local energies",dict(sorted(st.items())))
