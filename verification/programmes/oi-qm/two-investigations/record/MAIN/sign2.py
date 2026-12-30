"""Coordinator's check of the critic's second report (two-valued digits)."""
import itertools
B=(0,1)
def rows(c1,c2):
    ok=set()
    for x,p,u,v in itertools.product(B,repeat=4):
        y=lambda a,b,c:(a+b+c)%2
        X,P,U,V=x,(p+v)%2,(u+x)%2,v
        ok.add(((y(X,P,c1)-y(x,p,c1)-v)%2,(y(U,V,c2)-y(u,v,c2)-x)%2,(y(X,P,c1)+y(U,V,c2)-p-u)%2))
    return ok
for c in itertools.product(B,repeat=2): print('offset of y in the two cells',c,'-> (y1 row, y2 row, joint row) offsets, 1 = minus',rows(*c))
print('three cells meeting in pairs, all minus:',[c for c in itertools.product(B,repeat=3) if all((c[i]+c[j])%2==1 for i,j in((0,1),(0,2),(1,2)))])
# bias: chance e that an outside digit is 1; 6 further digits for x, 12 odd ones for p (from star.py)
for e in(.495,.49,.1,.05,.02,.01):
    a,b=(1-2*e)**6,(1-2*e)**12; print(f'digit certain to {1-e:.3f}: scores {a:.3g} + {b:.3g} = {a+b:.3g}')
lo,hi=0,.5
for _ in range(60):
    m=(lo+hi)/2; lo,hi=(m,hi) if (1-2*m)**6+(1-2*m)**12>1 else (lo,m)
print('sum passes 1 from certainty',round(1-lo,4))
