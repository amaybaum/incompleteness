# own check: whole-number flux |h|<=1 on LxL box, open sides, net outflow of a cell = e(cell). number of fillings
import itertools,math
def M(L,ch):
    V=list(itertools.product((-1,0,1),repeat=L)); st={v:1 for v in V}
    for r in range(L):
        # per-column automaton keeps it cheap: process cells with (partial out, h)
        cur={(v,h):0 for v in V for h in (-1,0,1)}
        for v,n in st.items():
            for h in (-1,0,1): cur[(v,h)]+=n
        for c in range(L):
            e=ch.get((r,c),0); nx={}
            for (v,h),n in cur.items():
                for o in (-1,0,1):
                    h2=h+v[c]+e-o      # inflow left h + inflow top v + source e = out right h2 + out bottom o
                    if -1<=h2<=1:
                        k=(v[:c]+(o,)+v[c+1:],h2); nx[k]=nx.get(k,0)+n
            cur=nx
        st={}
        for (v,h),n in cur.items(): st[v]=st.get(v,0)+n
    return sum(st.values())
# controls: 1x1: solutions of a+b+e=c+d, brute force
bf=lambda e:sum(1 for a,b,c,d in itertools.product((-1,0,1),repeat=4) if a+b+e==c+d)
assert [M(1,{(0,0):e}) for e in (0,1,2)]==[bf(0),bf(1),bf(2)]
for L in (3,5):
    m=L//2; a=M(L,{}); b=M(L,{(m,m):1}); c=M(L,{(m,m):2}); print(L,a,'one',round(math.log(b/a),3),'two',round(math.log(c/a),3))
