"""Deterministic checks for B. Run with python3 -IB impact.py."""
from itertools import product
from math import cos, sin, sqrt, pi, exp, cosh, fsum, prod

def dot(x, y):
    return fsum(a*b for a, b in zip(x, y))

def scale(t, x):
    return tuple(t*a for a in x)

def plus(*xs):
    return tuple(map(fsum, zip(*xs)))

def unit(x):
    return scale(1/sqrt(dot(x,x)), x)

def cross(x, y):
    return tuple(x[i-2]*y[i-1]-y[i-2]*x[i-1] for i in range(3))

def tv(p, q):
    return fsum(abs(x-y) for x,y in zip(p,q))/2

def avg(ps, weights):
    return scale(1/fsum(weights), plus(*(scale(w,p) for w,p in zip(weights,ps))))

signs = (1, -1)
x, y, z, origin = (1,0,0), (0,1,0), (0,0,1), (0,0,0)
mz = scale(-1,z)
abc = (1,2,3)

# A finite real field indexed by carrier slots. Zero denotes an absent index.
def fresh(*vectors):
    return {idx: prod(((1,)+v)[j] for v,j in zip(vectors,idx))
            for idx in product(range(4),repeat=len(vectors))}

def slices(m, *sites):
    n = len(next(iter(m)))
    for rest in product(*(range(1 if j in sites else 4) for j in range(n))):
        def pos(*jj):
            key = list(rest)
            for i,j in zip(sites,jj):
                key[i] = j
            return tuple(key)
        yield pos

def vector(m, i):
    return tuple(m[tuple(k if j==i else 0 for j in range(len(next(iter(m)))))] for k in abc)

def exchange(m, i, j, angle):
    n = m.copy()
    a, b = (cos(2*angle)-1)/2, sin(2*angle)/2
    for pos in slices(m,i,j):
        for l,r,t in ((1,2,3),(2,3,1),(3,1,2)):
            u,v,e,f = pos(l,0), pos(0,l), pos(r,t), pos(t,r)
            q, w = m[u]-m[v], m[e]-m[f]
            du, de = a*q-b*w, b*q+a*w
            n[u] += du
            n[v] -= du
            n[e] += de
            n[f] -= de
    return n

def rotate(m, i, axis, angle):
    n = m.copy()
    for pos in slices(m,i):
        p = tuple(m[pos(k)] for k in abc)
        r = plus(scale(cos(angle),p), scale(sin(angle),cross(axis,p)),
                 scale(dot(axis,p)*(1-cos(angle)),axis))
        for k in abc:
            n[pos(k)] = r[k-1]
    return n

def read(m, i, a, s):
    den = 1 + s*dot(vector(m,i), a)
    assert -1e-13 <= den <= 2+1e-13
    if den <= 1e-14:   # only an unpopulated branch in these tests
        return 0, None
    n = {}
    for pos in slices(m,i):
        v = (m[pos(0)] + s*dot(a, [m[pos(k)] for k in abc]))/den
        n[pos(0)] = v
        for k in abc:
            n[pos(k)] = s*a[k-1]*v
    return den/2, n

def joint(m, a, b, reverse=False):
    out = []
    for r,t in product(signs, repeat=2):
        i, j = ((1,b,t),(0,a,r)) if reverse else ((0,a,r),(1,b,t))
        p,n = read(m,*i)
        out.append(p*read(n,*j)[0] if p else 0)
    return tuple(out)

def north(d):
    return scale(1/(1+dot(d,d)), plus(scale(2,d),scale(1-dot(d,d),z)))

def axes(angle, a, b):
    c,s = cos(angle),sin(angle)
    return (plus(scale(c,a), scale(s,cross(z,a)), scale((1-c)*a[2],z)),
            plus(scale(s,b), scale(-c,cross(z,b)), scale((1-s)*b[2],z)))

def assert_small(label, errors):
    e = max(map(abs,errors))
    print(f'{label}   max abs error {e:.3g}')
    assert e < 1e-12

mix = pi/4
errs = []
for angle, alpha, beta in product((-.83,0,.32,mix,pi/2,2.13),
                                  ((.25,-.5,0),x), ((-.7,.21,0),y)):
    c,s = cos(angle),sin(angle)
    a,b = axes(angle,north(alpha),north(beta))
    d = plus(scale(c,alpha),scale(s,beta))
    for xi in (origin,x,(.3,-.8,0),scale(-1,d)):
        h = scale(-1,north(scale(-1,xi)))
        m = exchange(fresh(h,z),0,1,angle)
        p = joint(m,a,b)
        pred = dot(plus(xi,d),plus(xi,d))/((1+dot(xi,xi))*(1+dot(alpha,alpha))*(1+dot(beta,beta)))
        errs.extend((p[0]-pred, tv(p,joint(m,a,b,True)), fsum(p)-1))
        errs.extend(plus(vector(m,0),scale(-c*c,h),scale(-s*s,z),scale(-c*s,cross(z,h))))
assert_small('squares, margins, order', errs)

q = 1/sqrt(2)
t = q/(2+q)
errs, bells = [], []
# beta includes the orientation for the Bell sum. Undo it for the
# physical B meter and relabel the outcome afterwards.
pairs = ((x,unit((1,1,0)),1),(x,unit((1,-1,0)),1),
         (y,unit((1,1,0)),1),(y,unit((-1,1,0)),-1))

def bell_law(h,k,a,b,label):
    raw = joint(exchange(fresh(h,k),0,1,mix),a,scale(label,b))
    return raw if label==1 else tuple(raw[i] for i in (1,0,3,2))

for alpha,beta,label in pairs:
    a,b = axes(mix,alpha,beta)
    v = scale((1-t)/sqrt(2),plus(alpha,beta))
    hs = (plus(v,scale(t,z)),plus(scale(-1,v),scale(t,z)),mz,z)
    ps = [bell_law(h,z,a,b,label) for h in hs]
    es = [dot((1,-1,-1,1),p) for p in ps]
    errs.extend((dot(hs[0],hs[0])-1,es[0]-t,es[1]-t,es[3],
                 tv(avg(ps[:3],(1,1,2*t)),avg(ps[2:],(1,1)))))
    bells.append(es[2])
errs.append(fsum(bells)-4*q)
assert_small('triangle equalities', errs)
print(f'oriented Bell sum {fsum(bells):.9f}   locality TV floor {(4*q-2)/(16*(1+q)):.9f}')

a,b,d = [unit(j) for j in ((2,-1,1),(-2,1,4),(1,1,-1))]
def experiment(h):
    m0 = fresh(h,(.2,.3,.4),d)
    m = exchange(m0,0,1,.77)
    back = exchange(m,0,1,-.77)
    assert max(abs(back[k]-m0[k]) for k in back) < 1e-14
    m = exchange(rotate(m,0,b,.4),1,2,-.51)
    law = []
    for r,s,t,u in product(signs,repeat=4):
        pr,n = read(m,0,a,r)
        n = exchange(rotate(n,1,x,r*.9),2,0,.68*r)
        ps,n = read(n,2,b,s)
        n = exchange(n,1,0,-.77*s)
        pt,n = read(n,1,d,t)
        n = exchange(n,0,2,.37*t)
        pu,n = read(n,0,y,u)
        law.append(pr*ps*pt*pu)
    assert min(law)>0 and abs(fsum(law)-1)<1e-14
    return tuple(law)

segments = [(v,scale(-1,v)) for v in (x,z,d)]
polys = [avg([experiment(j) for j in vs],(1,1)) for vs in segments]
polys.append(avg([experiment(j) for j in (x,y,unit((-1,-1,0)))],(1,1,sqrt(2))))
polys.append(avg([experiment(unit(j)) for j in ((1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1))],(1,)*4))
assert_small('three carriers, 16 histories, all ten pair TVs',
             [tv(p,q) for i,p in enumerate(polys) for q in polys[:i]])

def attacks(h, missed):
    m = exchange(fresh(h,origin),0,1,mix)
    pa = (1+dot(vector(m,0),x))/2
    v = vector(m,1)
    rec, joints = 0, []
    for s in signs:
        p,n = read(m,0,x,s)
        dv = dot(x,plus(vector(n,1),scale(-1,v)))
        rec += p*(abs(dv)>1e-12)
        joints.extend(p*(1+r*(dot(x,v)+(1-missed)*dv))/2 for r in signs)
    return tuple(joints)+(max(0,pa-.5),exp(-2*pa),rec)

errs = []
for missed in (0,.17,1-exp(-1),1):
    p,r = [avg([attacks(h,missed) for h in pair],(1,1)) for pair in segments[:2]]
    err = tv(p[:4],r[:4])
    errs.append(err-missed/8)
    print(f'missed recoil {missed:.9f}   product TV {err:.9f}')
gaps = plus(p[4:],scale(-1,r[4:]))
print('threshold, port, recoil event gaps', *(f'{g:.9f}' for g in gaps))
errs.extend(plus(gaps,(-.125,-exp(-1)*(cosh(.5)-1),-1)))
assert_small('attack predictions', errs)

# Recover the tangential derivatives and score from direct field data.
errs, ratios = [], []
for angle in (-.83,0,.32,mix,pi/2,2.13):
    c,s = cos(angle),sin(angle)
    for aa,bb in ((a,b),(b,d),(x,y)):
        pk, fk, px, nx, py, ny = [joint(exchange(fresh(h,z),0,1,angle),aa,bb)
                                  for h in (z,mz,x,scale(-1,x),y,scale(-1,y))]
        normscore = 0
        for j,(r,tau) in enumerate(product(signs,repeat=2)):
            g = ((px[j]-nx[j])/(2*pk[j]),(py[j]-ny[j])/(2*pk[j]),0)
            ar = scale(r/(1+r*aa[2]),aa[:2]+(0,))
            br = scale(tau/(1+tau*bb[2]),bb[:2]+(0,))
            w = plus(scale(c*c,ar),scale(-s*c,cross(z,ar)),
                     scale(s*s,br),scale(c*s,cross(z,br)))
            errs.extend(plus(g,scale(-1,w)))
            normscore += dot(g,g)*pk[j]
            errs.append(fk[j]-pk[j]*dot(g,g))
        errs.append(normscore-1)
    if abs(s*c)>1e-10:
        m = exchange(fresh(z,origin),0,1,angle)
        cap = sqrt((1-m[3,0]**2)*(1-m[0,3]**2))
        ratios.append(abs(m[1,2]-m[2,1])/cap)
assert_small('score and opposite poles',errs)
print(f'smallest sampled mixed-partner ratio {min(ratios):.9f}')
assert min(ratios)>=4/3-1e-12

# Two possible source slots, no calibration of the matched product moment.
p,r = 1023/1025,64/1025
errs, both = [], []
for alpha,beta,label in pairs:
    aa,bb = axes(mix,alpha,beta)
    n = plus(scale(p,aa),scale(r,z))
    def law(h,k):
        return bell_law(h,k,aa,bb,label)
    for v in (aa,z,n,scale(-1,aa),mz,scale(-1,n)):
        match = law(v,v)
        errs.extend((dot((1,1,-1,-1),match)-dot(aa,v),dot((1,-1,1,-1),match)-dot(bb,v)))
        for f in (lambda w:law(v,w),lambda w:law(w,v)):
            def seg(w):
                return avg([f(w),f(scale(-1,w))],(1,1))
            ref = seg(aa)
            errs.extend((tv(ref,seg(z)),tv(ref,seg(n))))
            for sign in signs:
                hs = (scale(sign,n),scale(-sign,aa),scale(-sign,z))
                errs.append(tv(ref,avg([f(w) for w in hs],(1,p,r))))
    ar,br = axes(mix,aa,scale(-1,bb))
    errs.append(dot(ar,br)-q)
    v = scale((1-t)/sqrt(2),plus(ar,br))
    hs = (plus(v,scale(t,mz)),plus(scale(-1,v),scale(t,mz)),z)
    errs.append(tv(avg([law(w,mz) for w in hs],(1,1,2*t)),avg([law(z,mz),law(mz,mz)],(1,1))))
    both.append(dot((1,-1,-1,1),plus(law(mz,z),scale(-1,law(z,mz)))))
eta = delta = .0002
bound = (4*(1-p)+4*(1+p)*eta+8*delta*(2+p+2*r))/r
floor = 8*q-4*(1+q)*bound-32*eta/(1-t)-32*(1+q)*delta
errs.append(fsum(both)-8*q)
assert_small('two-slot finite tests',errs)
print(f'combined sum {fsum(both):.9f}   robust lower bound {floor:.9f}   local cap 4')
assert floor>4
