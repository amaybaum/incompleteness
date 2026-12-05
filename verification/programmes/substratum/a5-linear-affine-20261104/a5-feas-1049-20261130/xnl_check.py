import itertools, functools
def rot(y,n): return (y>>1)|((y&1)<<(n-1))
def F(vals,n): return rot(functools.reduce(lambda a,b:a^b, vals, 0), n)
for n in (2,3,4,16):
    q=1<<n
    # additivity failure with one nonzero neighbour
    a=1; b=1
    add = (F([a+b,0,0,0,0,0],n) - F([a,0,0,0,0,0],n) - F([b,0,0,0,0,0],n)) % q
    # level transfer: neighbour 0 vs 2^m, others 0, prev 0
    lv=all((F([0]*6,n)%(1<<m)) != (F([1<<m]+[0]*5,n)%(1<<m)) for m in range(1,n))
    print(f"n={n} F(0)={F([0]*6,n)} additivity defect={add} downward transfer at every level m<n: {lv}")
# fixed points of the full two-slice map on a 1-D ring of L sites (2 neighbours each, as a small-instance sanity check)
def fixed_points(L,n):
    q=1<<n; c=0
    for x in itertools.product(range(q),repeat=L):
        # fixed point (u,v)=(x,x) with F(x)-x = x  i.e. F_i(x)=2x_i mod q
        if all(F([x[(i-1)%L],x[(i+1)%L]],n)==(2*x[i])%q for i in range(L)): c+=1
    return c
for L,n in ((3,2),(4,2),(5,2),(3,3)):
    print("ring",L,"n",n,"fixed points",fixed_points(L,n))
