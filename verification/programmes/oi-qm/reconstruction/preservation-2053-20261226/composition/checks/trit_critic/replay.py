"""Independent exact arithmetic for the split claim. No imports from the author."""
from fractions import Fraction
from itertools import product, combinations, permutations
from math import prod
import sys
if hasattr(sys, 'set_int_max_str_digits'):
    sys.set_int_max_str_digits(0)

R = range(3)
Z = list(product(R, repeat=2))
tables = {
    'point': ((1,0,0),(0,0,0),(0,0,0)),
    'line': ((1,1,1),(0,0,0),(0,0,0)),
    'Vs': ((-2,1,1),(1,1,1),(1,1,1)),
    'W50': ((16,-2,-2),(-3,8,14),(-3,14,8)),
    'W12': ((2,1,1),(-1,2,3),(-1,3,2)),
    'edge3': ((-1460,2917,2917),(1458,)*3,(1458,)*3),
    'axes': ((17,8,8),(8,-1,-1),(8,-1,-1)),
    'boundary': ((119,112,112),(5,-2,-2),(5,-2,-2)),
    'complex': ((5,0,0),(1,1,-1),(1,-1,1)),
    'two-negative': ((1730,-742,-742),(1215,-21,-21),(2039,1421,1421)),
}

def add(x,y):
    return tuple((a+b)%3 for a,b in zip(x,y))

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))%3

def total(w):
    return sum(map(sum,w))

def at(w,z):
    return w[z[0]][z[1]]

def coords(n):
    return tuple(product(R, repeat=n))

def cosets(space,within):
    todo = set(within)
    out=[]
    while todo:
        z = min(todo)
        f = sorted(add(z,u) for u in space)
        assert len(f) == len(space) and todo.issuperset(f)
        out.append(f)
        todo.difference_update(f)
    return out

def split(n):
    """Grow all possible x kernels by adding vectors. y kernels follow by duality."""
    whole = coords(n)
    seen = {frozenset([(0,)*n])}
    todo = list(seen)
    while todo:
        current = todo.pop()
        for v in whole:
            if v in current:
                continue
            new = current | {add(u,v) for u in current} | {add(u,add(v,v)) for u in current}
            if new not in seen:
                seen.add(new)
                todo.append(new)
    for kernel in seen:
        dual = [y for y in whole if all(dot(x,y)==0 for x in kernel)]
        assert len(kernel)*len(dual)==3**n
        yield [
            [tuple(zip(x,y)) for x,y in product(cx,cy)]
            for cx,cy in product(cosets(kernel,whole),cosets(dual,whole))
        ]

def records(group,ws):
    return [sum(prod(at(w,z) for w,z in zip(ws,p)) for p in f) for f in group]

def minima(groups,ws):
    mn=None
    for group in groups:
        vals = records(group,ws)
        assert sum(vals)==prod(total(w) for w in ws)
        m=min(vals)
        if mn is None or m < mn:
            mn=m
    return mn

def convolution(row,other):
    a,b,c=row
    d,e,f=other
    return a*d+b*f+c*e, a*e+b*d+c*f, a*f+b*e+c*d

def cyclic_sum(rows):
    out=(1,0,0)
    for r in rows:
        out=convolution(out,r)
    return out

def real(c):
    assert c[1]==c[2]
    return c[0]-c[1]

def invariants(w):
    """Hermitian matrix in the group ring, evaluate the real coefficients at a cube root."""
    rho = [[tuple(sum(w[(2*i+2*j)%3][y] for y in R if (i-j)*y%3==k)
                  for k in R) for j in R] for i in R]
    d=total(w)
    assert sum(real(rho[i][i]) for i in R)==d
    purity=sum(real(convolution(rho[i][j],rho[j][i])) for i,j in Z)
    det=[0,0,0]
    for p in permutations(R):
        sign=(-1)**sum(p[i]>p[j] for i,j in combinations(R,2))
        term=cyclic_sum([rho[i][p[i]] for i in R])
        for slot in R:
            det[slot]+=sign*term[slot]
    return d*d-purity,real(det)

def branch(w,g,h,keep,readx,ready):
    """Enumerate the original variables subject only to readings on permitted wires."""
    assert not (readx.keys() & ready.keys())
    assert keep not in readx and keep not in ready
    n=len(g)
    assert all(dot(g[i],h[j])==int(i==j) for i,j in product(range(n),repeat=2))
    out=[[0]*3 for _ in R]
    for x,y in product(coords(n),repeat=2):
        if any(dot(g[i],x)!=v for i,v in readx.items()):
            continue
        if any(dot(h[i],y)!=v for i,v in ready.items()):
            continue
        out[dot(g[keep],x)][dot(h[keep],y)]+=prod(w[a][b] for a,b in zip(x,y))
    assert all(out[i][j]==out[-i][-j] for i,j in Z)
    return tuple(map(tuple,out))

def seeds(w):
    D=branch(w,((1,-1),(-1,-1)),((-1,1),(1,1)),0,{},{})
    T=branch(w,((1,1,1),(0,0,1),(1,-1,0)),((-1,-1,0),(1,1,1),(-1,1,0)),2,{0:0},{1:0})
    for i,j in Z:
        u=(i,-j)
        assert D[i][j]==sum(at(w,z)*at(w,add(z,u)) for z in Z)
        assert T[i][j]==sum(at(w,z)*at(w,add(z,u))*at(w,add(z,add(u,u))) for z in Z)
    lines=[t for t in combinations(Z,3) if add(add(*t[:2]),t[2])==(0,0)]
    assert len(lines)==12
    cubics=sum(prod(at(w,z) for z in line) for line in lines)
    assert total(T)==T[0][0]+6*cubics
    assert total(D)==total(w)**2
    gaps=(total(D)-3*D[0][0], (total(T)-3*T[0][0])//2)
    assert gaps==invariants(w)
    return D,T,gaps

def xstep(u,v):
    return tuple(map(convolution,u,v))

def xpower(w,n):
    state=w
    for _ in range(1,n):
        state=xstep(state,w)
    return state

def y2(w):
    return tuple(zip(*(convolution(t,t) for t in zip(*w))))

def compare(w,v,offset=(0,0)):
    r,s=offset
    return sum(w[i][j]*v[(i+r)%3][(s-j)%3] for i,j in Z)

def balanced(w):
    return sum(cyclic_sum((w[i],w[(i+1)%3],w[(i+2)%3]))[1] for i in R)

def size(q,d):
    k=len(str(abs(q)))-len(str(d))
    if abs(q)*10**max(0,-k)<d*10**max(0,k):
        k-=1
    return 'decimal exponent %d, numerator bits %d'%(k,abs(q).bit_length())

def t_trials(w,label,stop,compare_stop):
    _,t,_=seeds(w)
    u=t
    report={}
    negative_offsets={}
    for n in range(1,stop+1):
        y=sum(row[1] for row in u)
        if y<0 and 'y' not in report:
            report['y']=n
            print(label,'first T/X/y=1 at',3*n,'copies',size(y,total(w)**(3*n)), y if abs(y)<10**8 else '')
        if n<=compare_stop:
            for z in Z:
                q=compare(u,w,z)
                if q<0 and z not in negative_offsets:
                    negative_offsets[z]=n
                    print(label,'first T/X/comparison',z,'at',3*n+1,'copies',size(q,total(w)**(3*n+1)))
        u=xstep(u,t)
    assert report['y']==stop
    if label=='W50':
        assert negative_offsets=={(1,0):630,(2,0):630}
    if label=='edge3':
        assert negative_offsets=={(0,0):4}

def edge_check():
    for N in range(1,21):
        d=2*N*9**N
        # Clear 9d in the three rows before computing the branch.
        w=((-d-6,2*d+3,2*d+3),(d,)*3,(d,)*3)
        if N==3:
            assert w==tuple(tuple(3*x for x in row) for row in tables['edge3'])
        lam=Fraction(d+3,d)
        H=1-Fraction(2,3)*lam**3
        assert abs(H)<Fraction(1,3)
        _,t,_=seeds(w)
        for n in ([2*N-1,2*N-2] if N>=3 else [2*N-1]):
            q=Fraction(compare(xpower(t,n),w),total(w)**(3*n+1))
            assert q==(H**n+2-2*lam**(2*n+1))/3**(3*n+2)<0
            assert abs(H)**n<Fraction(1,3**n)<=Fraction(3*(2*n+1),N*9**N)<=2*(lam**(2*n+1)-1)
        if N<=3:
            print('edge',N,'H sign',1 if H>0 else -1,'T/X/compare negative at',3*n+1,'copies')
    print('edge comparison formula and bounds exact through N=20')
    v=tables['edge3']
    step=v
    for m in range(1,594):
        q=sum(row[0] for row in step)
        if m%2:
            assert q*3**(m+1)==3*total(v)**m-2*(total(v)+9)**m
        if q<0:
            break
        step=xstep(step,v)
    assert m==593 and q<0
    print('edge3 first X/y=0 at',m,'copies',size(q,total(v)**m))

def large_runs():
    edge_check()
    t_trials(tables['W50'],'W50',4284,630)
    t_trials(tables['W12'],'W12',4,0)
    t_trials(tables['edge3'],'edge3',506,4)

if __name__=='__main__':
    large_runs()

def small_runs():
    kernel_sets=[list(split(n)) for n in (1,2,3)]
    print('split maximal counts',[(len(g),sum(map(len,g))) for g in kernel_sets])
    expected={
        'point':[0,0,0], 'line':[0,0,0], 'Vs':[0,0,0],
        'W50':[10,68,276], 'W12':[0,0,-9],
        'edge3':[1456,2119936,3086626816], 'axes':[6,36,216],
        'boundary':[1,1,0], 'complex':[0,-1,-15],
        'two-negative':[246,-268569,-1338547896]
    }
    for k,w in tables.items():
        ms=[minima(spec,[w]*n) for n,spec in enumerate(kernel_sets,1)]
        d,t,gaps=seeds(w)
        ordinary=all(min(row)>=0 for row in w)
        quantum=min(gaps)>=0
        print(k,'denominator',total(w),'O',ordinary,'Q',quantum,'gaps',gaps,'minima',ms)
        assert ms==expected[k]
        assert ordinary==(k in ['point','line']) and quantum==(k in ['line','Vs'])
    for names in (('line','point'),('line','Vs')):
        for seq in product(names,repeat=3):
            assert minima(kernel_sets[-1],[tables[s] for s in seq])>=0
    assert compare(tables['point'],tables['Vs'])==-2
    assert minima(kernel_sets[1],[tables['point'],tables['Vs']])==-2
    print('mixed products through the chosen triples within O and Q pass, mixed point and Vs min -2/6')

def six_wires(w):
    # Each y pair is common. Require the representatives to sum to 1.
    fixed_y=[q for q in coords(6) if q[::2]==q[1::2] and sum(q[::2])%3==1]
    # The pair sums on x have successive differences one.
    fixed_x=[q for q in coords(6) if
             (sum(q[2:4])-sum(q[:2]))%3==(sum(q[4:])-sum(q[2:4]))%3==1]
    assert len(fixed_y)==9 and len(fixed_x)==81
    return sum(prod(w[i][j] for i,j in zip(x,y)) for x,y in product(fixed_x,fixed_y))

def positive_filter(w):
    trials=((1,0,4),(2,1,2),(2,-1,2),(3,0,1))
    vals=[]
    aggregate=[[0]*3 for _ in R]
    for n,offset,coefficient in trials:
        # Specify just the allowed facts on n+1 wires, x differences and a y sum.
        q=sum(prod(w[x[i]][y[i]] for i in range(n+1))
              for x in coords(n+1) if len(set(x[:n]))==1 and (x[-1]-x[0])%3==1
              for y in coords(n+1) if (sum(y)+offset)%3==2)
        vals.append(q)
        u=xpower(w,n)
        assert q==compare(u,w,(1,2-offset))
        for i,j in Z:
            aggregate[i][j]+=coefficient*u[i][(j-offset)%3]
    assert len(set(aggregate[1]))==len(set(aggregate[2]))==1
    assert vals==[-1,23,23,-115]
    assert compare(aggregate,w,(1,2))==sum(a*b for a,(_,_,b) in zip(vals,trials))==-27
    print('complex filter',vals,'aggregate',aggregate,'comparison -27/7^4 after normalised coefficients')

def exceptional():
    v=tables['boundary']
    assert balanced(v)==0
    num=six_wires(v)
    assert num==balanced(y2(v))==-362120544
    print('boundary direct six-wire numerator',num,'over 345^6')
    v=tables['axes']
    u=xpower(v,6)
    for i in range(7):
        q=balanced(u)
        if i<6:
            assert q>=0
            u=y2(u)
        else:
            assert q<0
    print('axes with X6 then six Y2, 1152 copies',size(q,45**1152))
    positive_filter(tables['complex'])

if __name__=='__main__':
    small_runs()
    exceptional()

def details():
    w=tables['W12']
    q=sum(prod(w[x[i]][(y+i)%3] for i in R)
          for x in coords(3) if sum(x)%3==1 for y in R)
    assert q==-9
    print('W12 x sum 1 and successive y differences 1 gives',Fraction(q,12**3))
    u=xpower(tables['axes'],6)
    for n in range(1,65):
        v=tuple(zip(*(cyclic_sum([c]*n) for c in zip(*u))))
        q=balanced(v)
        if q<0:
            print('axes X6, first Y width giving negative balanced',n,'copies',18*n,size(q,45**(18*n)))
            break
    assert n==47 and q<0
    v=tables['edge3']
    _,t,_=seeds(v)
    z=Fraction(compare(xpower(t,4),v),total(v)**13)
    print('edge3 reduced comparison',z)
    assert z==Fraction(-55131085208270141146181111658827629,1117179336715227190514098877373021099525305472)

if __name__=='__main__':
    details()
