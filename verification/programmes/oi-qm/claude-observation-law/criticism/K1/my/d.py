import itertools
def sim(bits,movers,L,T,src=1):
    # movers list (x,dir) before step 0; movers enter cells; bits dict; tagged signal = index 0
    b=dict(bits); mv=[list(m) for m in movers]
    if src is not None: b[0]=src
    for t in range(1,T):
        occ={}
        for i,(x,d) in enumerate(mv): occ.setdefault(x,[]).append(i)
        for x,l in occ.items():
            if len(l)==1:
                i=l[0]; o=b.get(x,0); b[x]=1-o
                if o: mv[i][1]*=-1
        if any(m[0]==L and m[1]==1 for m in mv): return t
        for m in mv: m[0]+=m[1]
    return None
L=5
for src in (1,0):
    n=f=0
    for w in itertools.product((0,1),repeat=L):
        n+=1; f+= sim({i+1:v for i,v in enumerate(w)},[(1,1)],L,300,src)!=L+2*sum(w)
    print('source cell',src,'surroundings',n,'late or lost',f)
n=late=lost=0
for x0 in range(2,9):
  for w in itertools.product((0,1),repeat=8):
    n+=1; r=sim({i+1:v for i,v in enumerate(w)},[(1,1),(x0,-1)],L,400,1)
    lost+=r is None; late+= r is not None and r!=L+2*sum(w[:L])
print('one opposing mover: cases',n,'formula wrong',late,'never arrives',lost)
