import json,itertools,sys
d=json.load(open(sys.argv[1]));L=8;C=set(map(tuple,d['CELL']));box=[(x,y,0) for x in(0,1) for y in(0,1)]
def st(s,t):
    n={}
    for x,y,z in s:
        for q in((x+1)%L,y,z),((x-1)%L,y,z),(x,(y+1)%L,z),(x,(y-1)%L,z),(x,y,(z+1)%L),(x,y,(z-1)%L): n[q]=n.get(q,0)+1
    return s^{c for c,k in n.items() if 2<=k<=4 and (sum(c)+t+d['o'])%2}
for k in range(5):
    for w in itertools.combinations(box,k):
        s0=(C-set(box))|set(w);s=s0
        for t in range(4): s=st(s,t)
        print(''.join(str(int(b in w)) for b in box),len(s^s0),end='; ')
print()
print('CELL against its C2 opposite, cells wrong:',sum(((c in C)==(((1-c[0])%L,(1-c[1])%L,c[2]) in C)) for c in itertools.product(range(L),repeat=3)))
