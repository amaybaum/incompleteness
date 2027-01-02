from fan4 import *
def nbQ(Q,c,k): return ((c[0]+D[k][0])%Q,(c[1]+D[k][1])%Q,c[2]+D[k][2])
def minor(Q,g,c):
    a=[nbQ(Q,c,k) for k in range(6)];L=[m for m in a if g[m]==g[c]];U=[m for m in a if g[m]!=g[c]]
    return L if len(L)==2 else U if len(U)==2 else None
def trace(Q,H0,F,o,core=None):
    g,l=o;Z=H0+2*F;res={'ring':0,'uu':0,'dd':0,'ud':0,'bad':0};lens=[];seen=set()
    for c in g:
        if not(0<=c[2]<Z) or not l[c] or c in seen: continue
        ends=[];cells={c};ring=False;mm=minor(Q,g,c)
        if mm is None: res['bad']+=1;continue
        for st in mm:
            p,q=c,st
            while True:
                if q==c: ring=True;break
                if q[2]<0: ends.append('d');break
                if q[2]>=Z: ends.append('u');break
                cells.add(q);m2=minor(Q,g,q)
                if m2 is None or p not in m2: ends.append('x');break
                p,q=q,(m2[0] if m2[1]==p else m2[1])
            if ring: break
        seen|=cells;lens.append(len(cells))
        if ring: res['ring']+=1
        elif 'x' in ends: res['bad']+=1
        else: res[{'uu':'uu','dd':'dd'}.get(''.join(ends),'ud')]+=1
    res['maxlen']=max(lens);return res
if __name__=='__main__':
    import collections
    for Q,F,free in ((4,3,2),(4,3,1),(4,2,1),(8,4,3)):
        for sd in range(6):
            r,dt,o=fan(Q,Q,{(x,y) for x in range(Q) for y in range(Q)},2,F,free,tmo=25,turn=2,seed=sd)
            if o:
                l=o[1];print(Q,F,free,sd,trace(Q,2,F,o),'lanes top',sum(l[x,y,2+2*F] for x in range(Q) for y in range(Q)),'bot',sum(l[x,y,-1] for x in range(Q) for y in range(Q)),flush=True)
            else: print(Q,F,free,sd,r)
