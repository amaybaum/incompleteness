"""Scalar interval certificates for the supporting annuli, independent of supplied code.
All decisive inequalities are rational. Decimal exp merely proposes root centers.
"""
from fractions import Fraction as Q
from decimal import Decimal, getcontext
from math import comb, isqrt
from functools import lru_cache
from time import monotonic, process_time

start, cpu = monotonic(), process_time()
getcontext().prec = 54
GRID = 10**32
ROUND = 10**72
DX = 10**4    # crossing radii = 10^-28
R = Q(DX, GRID)


def total(*values):
    return (sum(v[0] for v in values),sum(v[1] for v in values))


def scale(v,a):
    lo, hi = v[0]*a,v[1]*a
    return (lo,hi) if a>=0 else (hi,lo)


def multiply(v,w):
    candidates = [x*y for x in v for y in w]
    return min(candidates),max(candidates)


def widen(v,radius):
    return v[0]-radius,v[1]+radius


def display(v,digits=23):
    def out(x,sgn):
        scaled = sgn*((sgn*x.numerator*10**digits)//x.denominator)
        a,b=divmod(abs(scaled),10**digits)
        return ('-' if scaled<0 else '')+str(a)+'.'+str(b).zfill(digits)
    return '[' + out(v[0],1)+', '+out(v[1],-1)+']'


def check_round(v,quoted):
    x = Q(quoted)
    step = Q(1,2*10**len(quoted.split('.')[1]))
    assert x-step<v[0]<=v[1]<x+step, (display(v),quoted)


# pi = 6 asin(1/2), with C(2i,i) <= 4^i controlling the positive remainder.
pi0 = sum(Q(3*comb(2*i,i),16**i*(2*i+1)) for i in range(160))
pi1 = pi0 + Q(4,4**160)
# ln 2 = -ln(1-1/2).
ln0 = sum(Q(1,(1<<i)*i) for i in range(1,261))
ln1 = ln0 + Q(1,261*(1<<260))
root0 = isqrt(ROUND**2*pi1.denominator//(2*pi1.numerator))
root1 = isqrt(ROUND**2*pi0.denominator//(2*pi0.numerator))+1
normalization = (Q(root0,ROUND),Q(root1,ROUND))


@lru_cache(None)
def gaussian(x):
    # Positive series for E=exp(x^2/2) and
    # G=exp(x^2/2)*integral_0^x exp(-t^2/2) dt, which satisfies G'=1+xG.
    if x < 0:
        density,prim = gaussian(-x)
        return density,scale(prim,-1)
    assert x < 10*GRID
    numerator=x*x
    den=GRID**2
    def series(odd):
        # Sum E or G/x at a dimensionless x. Bound all terms by integer floors/ceilings.
        tl=tu=sl=su=ROUND
        for k in range(1,301):
            divider=(2*k+odd)*den
            tl=tl*numerator//divider
            tu=(tu*numerator+divider-1)//divider
            sl+=tl
            su+=tu
        assert 2*numerator<den*(602+odd)
        # Each ratio after k=300 is at most 1/2 so tail <= t_300.
        return (sl,su+tu)
    el,eu=series(0)
    gl,gu=series(1)
    density=(Q(ROUND,eu),Q(ROUND,el))
    prim=(Q(x*gl,GRID*eu),Q(x*gu,GRID*el))
    assert density[1]-density[0] < Q(1,10**55)
    assert prim[1]-prim[0] < Q(1,10**55)
    return density,prim


def crossings(a):
    # Cheap estimates by bisection. Independent sign checks below certify both roots.
    b=Decimal(a)/GRID
    term=(b*b/2).exp()*2
    def guess(lo,hi,positive_after):
        while hi-lo>1:
            mid=(lo+hi)//2
            x=Decimal(mid)/GRID
            e=(x*b).exp()
            above=bool(x*x*term>e+1/e)
            if above==positive_after:
                hi=mid
            else:
                lo=mid
        return lo
    l,u = guess(0,GRID,True),guess(GRID,8*GRID,False)
    def difference(x):
        return total(scale(gaussian(x)[0],Q(x*x,GRID**2)),
                     scale(total(gaussian(x+a)[0],gaussian(x-a)[0]),Q(-1,2)))
    assert 0 < l-DX < l+DX < GRID < u-DX < u+DX < 8*GRID
    assert difference(l-DX)[1]<0<difference(l+DX)[0]
    assert difference(u+DX)[1]<0<difference(u-DX)[0]
    return l,u


def values(a):
    l,u=crossings(a)
    def integral(v):
        # Primitive of 2*x^2*exp(-x^2/2) minus the two unnormalized translates.
        return total(scale(gaussian(v)[1],2),
                     scale(gaussian(v)[0],Q(-2*v,GRID)),
                     scale(gaussian(v-a)[1],-1),scale(gaussian(v+a)[1],-1))
    def boundary(v):
        return total(gaussian(v-a)[0],scale(gaussian(v+a)[0],-1))
    # Displacing two roots by R changes TV by <= 8R and its shift derivative by <= 4R.
    tv=widen(multiply(normalization,total(integral(u),scale(integral(l),-1))),8*R)
    deriv=widen(multiply(normalization,total(boundary(u),scale(boundary(l),-1))),4*R)
    return tv,deriv,l,u


def bracket(optimum):
    # The roots in shift are sought on separated branches with certified endpoint signs.
    low,high=(140,155) if optimum else (80,90)
    low*=GRID//100
    high*=GRID//100
    def side(a):
        tv,deriv,l,u=values(a)
        if optimum:
            test=deriv
        else:
            assert deriv[1]<0
            test=(Q(1,3)-tv[1],Q(1,3)-tv[0])
        assert test[1]<0 or test[0]>0
        return test[1]<0
    assert side(low) and not side(high)
    while high-low>10**11:
        mid=(low+high)//2
        if side(mid):
            low=mid
        else:
            high=mid
    a0,a1=Q(low,GRID),Q(high,GRID)
    print('minimum' if optimum else 'one third')
    print('shift',display((a0,a1)))
    for a in (low,high):
        tv,deriv,l,u=values(a)
        print('TV / slope', display(tv,26),display(deriv,26))
        print('crossings', display(widen((Q(l,GRID),)*2,R)),display(widen((Q(u,GRID),)*2,R)))
    cost=(a0*a0/(4*ln1),a1*a1/(4*ln0))
    per_n=(cost[0]/ln1,cost[1]/ln0)
    print('bits per d/ln d',display(cost))
    print('bits per d/n',display(per_n))
    check_round((a0,a1),'1.487055787261542' if optimum else '0.836217759739892')
    check_round(cost,'0.797570478697490' if optimum else '0.252204784682064')
    if optimum:
        # TV of translations is <= absolute shift change, bounding displacement to minimizer.
        at_low=values(low)[0]
        minimum=(at_low[0]-(a1-a0),at_low[1])
        print('minimum TV',display(minimum))
        check_round(minimum,'0.179747107501197')
    else:
        check_round(per_n,'0.363854592149283')
    return a0,a1


uniform = multiply(normalization,scale(gaussian(GRID)[0],2))
print('zero shift TV',display(uniform))
check_round(uniform,'0.483941449038287')
a_star=bracket(True)
a_third=bracket(False)
assert 0<a_third[0]<a_third[1]<a_star[0]
print('elapsed and CPU seconds',monotonic()-start,process_time()-cpu)
