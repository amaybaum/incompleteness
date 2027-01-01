"""One original deadline. Enumerate axial pilots on the five possible even sites of the cone."""
from itertools import product
from collide import D,branch

def trial(x,y,s,stop=4):
    v={0:list(zip(range(-4,5,2),s))}
    # Remove the inward default.
    v[0].extend([(-4,-1),(-2,1),(2,1),(4,-1)])
    return dict(branch(x,y,extra=v,stop=stop))
def test(s):
    obs=[]
    for d in D:
        out=trial(*d,s)
        if 4 not in out:return None
        obs.append(out[4].get(0,0))
    return tuple(obs)
def rank(s):
    return sum(map(abs,s)),s
if __name__=='__main__':
    options=list(range(-2,4))
    hits={}
    for s in product(options,options,range(-3,4),options,options):
        v=test(s)
        if v and v in [(1,0,0,0),(0,0,0,1),(1,1,1,0),(0,1,1,1),(0,1,0,0),(0,0,1,0),(1,0,1,1),(1,1,0,1)]:
            hits.setdefault(v,[]).append(s)
    for v,a in sorted(hits.items()):
        print(v,len(a),'min',min(a,key=rank))
