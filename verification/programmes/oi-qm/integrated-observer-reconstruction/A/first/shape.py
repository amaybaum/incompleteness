"""Single bit. BFS over bounded intervals of difference profiles allowed by a controllable residue."""
from itertools import product
from scatter import pulse
def succ(a,b):
    ranges=[range((l+r)//3,(l+r+2)//3+1) for l,r in zip((0,)+b,b+(0,))]
    for v in product(*ranges):
        c=tuple(x-p for x,p in zip(v,(0,)+a+(0,)))
        if max(c)<=2 and min(c)>=-2: yield c

def extend(a,b,nxt):
    for c in succ(a,b):
        # profile lives on one parity, e.g. b at -k, -k+2, ..., k
        prev,cur=b,c
        while len(cur)>=2 and cur[0]==prev[0]==0:prev,cur=prev[1:],cur[1:]
        while len(cur)>=2 and cur[-1]==prev[-1]==0:prev,cur=prev[:-1],cur[:-1]
        if len(cur)<=5:nxt.setdefault((prev,cur),(a,b))
def search():
    seen={((),(1,)):None}
    layer=set(seen)
    for i in range(14):
        nxt={}
        for a,b in sorted(layer):extend(a,b,nxt)
        layer=set(nxt)-set(seen)
        print('step',i+1,len(layer))
        for k in sorted(layer):seen[k]=nxt[k]
        # current two sites, previous one or vice versa
        for head in sorted(layer):
            a,b=head
            for t in range(12):
                if all(ini==pulse(w,t-j) for j,row in enumerate([b,a])
                       for w,ini in zip(range(-8+j,8,2),row)):
                    pass
            for start in range(-8,9):
                for sg in [-1,1]:
                    for t in [0,1]:
                        if (start-t)%2:continue
                        def match(w,t):return sg*pulse(w,t)
                        if all(match(w,t-j)==dict(zip(range(start+j,18,2),row)).get(w,0)
                               for j,row in enumerate([b,a]) for w in range(-9,15)):
                            stop=head
                            while stop is not None:print(stop);stop=seen[stop]
                            return
        if not layer:return
if __name__=='__main__':search()
