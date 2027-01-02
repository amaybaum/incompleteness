# what does a clean reader of flags learn about A's questions? r=1-1/sqrt2; notes N1=u, N2=v+d1*d2 (total variation, worst pair of settings)
import itertools as I
r=1-2**-.5; H=[(0,0,0,1-r),(1,0,1,r/2),(0,1,1,r/2)]
def tv(f):
    L=[]
    for s in I.product((0,1),repeat=2):
        P={}
        for a in I.product((0,1),repeat=2):
            for h in I.product(H,H):
                x=[a[i]^h[i][0] for i in(0,1)]; p=[a[i]^s[i]^h[i][1] for i in(0,1)]; d=[h[i][2] for i in(0,1)]
                k=f(x,p,d,s); P[k]=P.get(k,0)+h[0][3]*h[1][3]/4
        L.append(P)
    return round(max(sum(abs(p.get(k,0)-q.get(k,0)) for k in set(p)|set(q))/2 for p in L for q in L),4)
u=lambda x:x[0]^x[1]; n=lambda x,p,d:(u(x),u(p)^(d[0]&d[1]))
for nm,f in(('one flag alone',lambda x,p,d,s:d[0]),('both flags alone',lambda x,p,d,s:tuple(d)),('one flag + x of that half',lambda x,p,d,s:(d[0],x[0])),('flags + XX note',lambda x,p,d,s:(*d,u(x))),
 ('both notes',lambda x,p,d,s:n(x,p,d)),('both TRUE notes',lambda x,p,d,s:(u(x),u(p))),('both notes + one flag',lambda x,p,d,s:(*n(x,p,d),d[0])),('both notes + parity of flags',lambda x,p,d,s:(*n(x,p,d),u(d))),
 ('both notes + product of flags',lambda x,p,d,s:(*n(x,p,d),d[0]&d[1])),('both notes + both flags',lambda x,p,d,s:(*n(x,p,d),*d)),('x and p of one half, both clean',lambda x,p,d,s:(x[0],p[0])),('x+p+s itself read as t',lambda x,p,d,s:s[0])): print(nm,tv(f))
# which r allow a silent and compatible change g(d1,d2)?  g00=1 forced; silence: (1-r)^2 - r(1-r)(g01+g10) + r^2 g11 = 0
for r_ in(0,.1,.25,.29,1-2**-.5,.3,.4,.5): lo=(1-r_)**2-2*r_*(1-r_)-r_*r_; print('r %.4f S %.4f'%(r_,4*(1-r_)),'smallest possible %.4f'%lo,'possible' if lo<1e-12 else 'impossible','chance of reversal at both flags 1: %.3f'%((1-2*r_)**2/2/r_**2) if r_ and lo<1e-12 else '')
