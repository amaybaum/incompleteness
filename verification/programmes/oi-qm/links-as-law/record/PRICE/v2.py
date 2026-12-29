# own route: linear algebra over two values, unknown = one sign per line
import itertools
def run(n):
    pts=[p for p in itertools.product(range(4),repeat=n) if any(p)]
    mul=lambda a,b:tuple(x^y for x,y in zip(a,b))
    ac=lambda a,b:sum(1 for x,y in zip(a,b) if x and y and x!=y)%2
    lines={}
    for a,b in itertools.combinations(pts,2):
        if not ac(a,b): lines.setdefault(frozenset((a,b,mul(a,b))),len(lines))
    rows=[]
    for l,i in lines.items():
        t=sorted(l)
        if any(all(not(x and y) for x,y in zip(a,b)) for a,b in itertools.combinations(t,2)): rows.append(1<<i)
    L=lambda a,b:1<<lines[frozenset((a,b,mul(a,b)))]
    def add(basis,v):
        while v:
            h=v.bit_length()-1
            if h in basis: v^=basis[h]
            else: basis[h]=v;return True
        return False
    B={}; 
    for v in rows: add(B,v)
    planes=0
    if n>2:
        for a in pts:
            for b in pts:
                if b<=a or ac(a,b): continue
                ab=mul(a,b)
                for c in pts:
                    if c<=b or c==ab or ac(a,c) or ac(b,c): continue
                    planes+=1; add(B,L(a,b)^L(ab,c)^L(b,c)^L(a,mul(b,c)))
    dim=len(lines)-len(B)
    G={}
    for cell in range(n):
        for q in (1,2,3):
            g=lambda p:p[cell]==q
            v=0
            for l,i in lines.items():
                if sum(g(p) for p in l)%2: v|=1<<i
            add(G,v)
    print(n,"cells: lines",len(lines),"zero by separateness",len(rows),"solutions 2^",dim,"renamings 2^",len(G),"patterns",2**(dim-len(G)))
    if n==3:
        def e(i,j,p,q): r=[0]*3;r[i]=p;r[j]=q;return tuple(r)
        a=lambda i,j:L(e(i,j,1,1),e(i,j,2,2)); r=lambda i,j:L(e(i,j,1,2),e(i,j,2,1))
        inn=lambda v:not add(dict(B),v)
        print("a+a+a = reversal forced:",all(inn(a(0,1)^a(0,2)^a(1,2)^a(i,j)^r(i,j)) for i,j in ((0,1),(0,2),(1,2))),"; same reversal for all pairs:",inn(a(0,1)^r(0,1)^a(0,2)^r(0,2)),"; control (reversal itself forced to be 0?):",inn(a(0,1)^r(0,1)),"; control a+a+a=0:",inn(a(0,1)^a(0,2)^a(1,2)))
run(2);run(3)
