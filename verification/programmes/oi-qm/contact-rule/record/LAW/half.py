# exact test of the law with halves found by the search (turn keeps y), whole numbers scaled by 2^20
import itertools,time
I='1xpy';N=1<<20
fix='11 11 x1 x1 1x xx xx 1x 1p 1p p1 pp pp p1 xp xp'.split()
M={fix[i]:[(fix[i+1],2)] for i in range(0,len(fix),2)}
def r(k,s): M[k]=[(t[1:],1 if t[0]=='+' else -1) for t in s.split()]
M['1y']=[('xy',-2)];M['xy']=[('1y',-2)]
r('y1','+px +py -y1 -yp');r('px','+y1 -yx -yp -yy');r('py','+y1 +yx -yp +yy');r('yx','-px +py +yx -yy');r('yp','-px -py -y1 -yp');r('yy','-px +py -yx +yy')
assert sorted(M)==sorted(a+b for a in I for b in I)
def gen(n):
    keys=[''.join(t) for t in itertools.product(I,repeat=n)]; pos={k:i for i,k in enumerate(keys)}
    def contact(u,v):
        R=[]
        for k in keys:
            row=[]
            for c,g in M[k[u]+k[v]]:
                l=list(k); l[u],l[v]=c; row.append((pos[''.join(l)],g))
            R.append(row)
        return R
    def turn(u): return [[(pos[k[:u]+{'x':'p','p':'x'}.get(k[u],k[u])+k[u+1:]],2)] for k in keys]
    return keys,pos,contact,turn
def run(n,pairs,cap):
    keys,pos,contact,turn=gen(n); G=[contact(u,v) for u,v in pairs]+[turn(u) for u in range(n)]
    qs=[[(pos[''.join(q[i] if m>>i&1 else '1' for i in range(n))],m) for m in range(1<<n)] for q in itertools.product('xpy',repeat=n)]
    def ok(s): return all(sum(s[c]*(-1)**bin(m&f).count('1') for c,m in q)>=0 for q in qs for f in range(1<<n))
    st=[]
    for q in itertools.product('xpy',repeat=n):
        for f in range(1<<n):
            s=[0]*len(keys)
            for m in range(1<<n): s[pos[''.join(q[i] if m>>i&1 else '1' for i in range(n))]]=N*(-1)**bin(m&f).count('1')
            st.append(tuple(s))
    seen=set(st)
    for s in st:
        for A in G:
            t=[]
            for row in A:
                z=sum(g*s[c] for c,g in row); assert z%2==0; t.append(z//2)
            t=tuple(t)
            if t not in seen:
                if not ok(t): return 'NEGATIVE after %d states'%len(seen)
                seen.add(t); st.append(t)
                if len(seen)>=cap: return 'no negative chance in %d states (not finished)'%cap
    return 'closed, %d states, no negative chance'%len(seen)
print('two cells:',run(2,[(0,1)],6000),flush=True)
print('both directions:',run(2,[(0,1),(1,0)],3000),flush=True)
print('three cells, 12 and 23:',run(3,[(0,1),(1,2)],1500),flush=True)
