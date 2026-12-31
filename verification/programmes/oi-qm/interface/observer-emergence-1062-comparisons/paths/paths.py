"""All-time certificate for one site flip in a through line and the open-end speed."""
from wave import W, bits, cat, product, tick, opened, closed, opposite, flip

def aligned(s,ref):
    # s and its reference begin on the same moving block boundary.
    for i in range(0,len(s)-3,4):
        w=s[i:i+4]
        assert w not in W or w==ref[i:i+4]

def left_state(s,r):
    # Retain up to, but not including, the first permanent blank.
    # The discarded aligned prefix is allowed to be any ideal continuation.
    s=s[:s.index(0)]
    while len(s)>=4 and s[:4]==r[:4]:
        s=s[4:]
        r=r[4:]
    return s,r[:4*((len(s)+3)//4)]

islands=set()
def split(s):
    i=0
    while i<len(s):
        if not s[i]:
            i+=1
            continue
        j=i+1
        while j<len(s) and s[j]:
            j+=1
        islands.add(s[i:j])
        i=j

def seeds():
    # Moving coordinate r=x-t, damaged word starts at 12. By t=5 the
    # disturbed interval is inside [2,15]. The reliable part includes [0,17].
    left=set()
    right=set()
    healed=0
    for seq in product(bits,repeat=7):
        for j in range(64):
            r=cat(seq)
            v=flip(r,12+j//16,j%16)
            for t in range(6):
                aligned(v,r)
                if t==5:break
                v=tick(v)
                r=opposite(r)
            if v==r[:len(v)]:
                healed+=1
                continue
            assert 0 in v
            lo=v.index(0)
            hi=len(v)-1-v[::-1].index(0)
            assert 2<=lo<=hi<16
            left.add(left_state(v,r))
            split(v[lo:hi])
            if hi<15:
                right.add((v[hi+1:16],r[hi+1:16]))
    assert healed==2304
    print('Five ticks: 8192 cases,',healed,'healed,',8192-healed,'cut.')
    return left,right

def graph(left):
    # Include all clean truncations at any phase. Every two ticks need
    # just one earlier input word. The first blank x cannot move right.
    for b in bits:
        for j in range(4):
            left.add((W[b][:j],W[b] if j else ()))
    Q=sorted(left)
    edges=[]
    for s,r in Q:
        for b in bits:
            v,y=W[b]+s,W[b]+r
            for _ in range(2):
                v=opened(v)
                y=opposite(y)
                aligned(v,y)
            stop=(v+(0,)).index(0)
            retreat=len(s)+2-stop
            assert retreat>=0
            split(v[stop:])
            u=left_state(v+(0,),y)
            edges.append(((s,r),u,retreat))
            if u not in left:
                left.add(u)
                Q.append(u)
    assert len(Q)==137 and len(edges)==274 and max(len(s) for s,r in Q)==9
    print('Left: states, edges, max residual length',len(Q),len(edges),max(len(s) for s,r in Q))
    # A potential verified edge-by-edge is sufficient. No optimality of
    # the finite intercept is assumed.
    h=dict.fromkeys(Q,0)
    for _ in Q:
        for s,u,d in edges:
            h[u]=min(h[u],h[s]+9*d-14)
    assert all(9*d>=14+h[u]-h[s] for s,u,d in edges)
    span=max(h.values())-min(h.values())
    print('Potential span',span)
    assert span==43

def right_check(right):
    # x ends immediately before moving position 16. At its right is
    # the first intact word. At its left is the last permanent blank.
    # An empty residual stays empty because face(A,B)=0.
    for a in W:assert tick((0,)+a[:2])==(0,)
    Q=sorted(right)
    for x,y in Q:
        # Prepend one possible expected slice. The reference ends with D.
        k=len(x)%4
        for b,c in product(bits,repeat=2):
            w=(W[0][3],W[0][2],W[b][1],W[int(y[0]==W[1][1])][0])[k]
            # Fresh choices of c overestimate the intact right continuation.
            v=tick((0,)+x+W[c][:2])
            z=tuple(a^(65535 if (len(v)-i-1)%4>=2 else 0)
                    for i,a in enumerate((w,)+y))
            aligned(v[len(v)%4:],z[len(v)%4:])
            j=len(v)-v[::-1].index(0) if 0 in v else 0
            split(v[:j])
            u=(v[j:],z[j:])
            if u[0] and u not in right:
                right.add(u)
                Q.append(u)
    assert len(Q)==56 and max(len(s) for s,r in Q)==6
    print('Right: states, max residual length',len(Q),max(len(s) for s,r in Q))

def debris():
    for v in islands:
        for _ in range(5):
            # Check all offsets, including those misaligned with the clock.
            assert not any(v[i:i+4] in W for i in range(len(v)-3))
            if v==closed(v):break
            v=closed(v)
        else:raise AssertionError('Island did not settle')
    assert len(islands)==53
    print('Isolated fragments',len(islands),'max length',max(map(len,islands)))

if __name__=='__main__':
    L,R=seeds()
    graph(L)
    right_check(R)
    debris()
    print('PASS')
