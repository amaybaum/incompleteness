from probe import *
from model import *
from testuse import *

def candidates():
    src=Z,X,Z,Y,Z
    dst=tuple(neg(u) for u in src)
    fore=reach(1,11,1,src)
    back=reach(20,11,-1,dst)
    for g in X,Y,P:
        for r in fore[-1]:
            if r[1]!=g or r[2]!=Z or r[3]!=Z:
                continue
            for u in advance(r,0):
                if u[2]!=g or u not in back[-1]:
                    continue
                path=[r]
                for d in reversed(fore[1:]):
                    path.insert(0,d[path[0]])
                path.append(u)
                for d in reversed(back[1:]):
                    path.append(d[path[-1]])
                yield [X,Y,P].index(g),path


def alternates():
    import probe
    saved=probe.modes
    for j,(k,path) in enumerate(candidates()):
        probe.modes=[prepare(path)]
        print(j,k)
        for clamp in (False,True):
            print(clamp,decode(traces(0,clamp)))
    probe.modes=saved
