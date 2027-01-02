import sys;sys.path.insert(0,'SEC');import tubelib as L,json,glob;from tubelib import *
L.Q={(a,b):0 for a in(False,True) for b in(False,True)}
f=json.load(open(glob.glob('SEC/long*_m3.json')[0]))
M=M2()
def wall(c,t):
    s=M2.val
    return M.val(c,t)
for name,ones in (('med',None),('A',f['contents'][0]),('B',f['contents'][1])):
    S={(x,y,z):(M.I[0][x,y,z%4]) for x in range(wx) for y in range(wy) for z in range(-8,28)}
    if ones: 
        o1=set(map(tuple,ones))
        for z in range(f['h']):
            for x in range(wx):
                for y in range(wy): S[x,y,z]=int((x,y,z) in o1)
    S0=dict(S);need={}
    for t in range(4):
        g=lambda c:S[c] if ins(c) else M.val(c,t)
        for (x,y) in ph:
            out=(x+(x==wx)-(x==-1),y+(y==wy)-(y==-1))
            for z in range(-6,26):
                if (x+y+z+t)%2:
                    n=sum(g(add((x,y,z),e)) for e in N6 if add((x,y,z),e)[:2]!=out)
                    # outer neighbour value now if phase p
                    for p in (0,1):
                        v=M.val((*out,z),t)^phase(*out)^p
                        if not 2<=n+v<=4: need.setdefault((x,y),set()).add(('outer phase bad',p))
        N=dict(S)
        for c in S:
            if -7<=c[2]<27 and (sum(c)+t)%2: N[c]^=F[sum(g(add(c,e)) for e in N6)]
        S=N
    print(name,'returns with walls held as given columns',all(S[c]==S0[c] for c in S if -3<=c[2]<22),{k:sorted(p for _,p in v) for k,v in sorted(need.items())}, 'phases',{k:ph[k] for k in need})
