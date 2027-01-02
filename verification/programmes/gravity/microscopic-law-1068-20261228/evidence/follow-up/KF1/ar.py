import math
lp=1.616e-35;L=450e6*9.4607e15;k=1000/1.9733e-16*lp;n1=1/(3**.5*L/lp*k*k/2);print("nu needed a=1: %.2e"%n1)
def it(f):
    a=1.
    for i in range(60): b=f(6*n1/a,a); a=(6*b*math.log(2))**.5
    return "bits %.1f sigma %.1f a %.1f LIV/1e-3 %.0f"%(b,b*math.log(2),a,133.3*b*math.log(2))
print("F1 recipe",it(lambda e,a:math.log2((.037/(e/6))**.5*6/e*(2*math.pi)**.5)))
print("letters=10/eta",it(lambda e,a:math.log2(10/e))," letters=40/eta",it(lambda e,a:math.log2(40/e)))
print("F1 Thm4",it(lambda e,a:math.log2((1/(1152*e))**.125)))
print("new thm R>=sqrt(.009/eta)",it(lambda e,a:math.log2((.009/e)**.5)))
f=lambda e:6*e*(1-e)**5-20*e**3
print("d=3 min on [.015,.2] %.4f; coset %.4f; small-e ratio %.3f"%(min(f(.015+i*.0001) for i in range(1851)),.985**5*.185-.09,min(f(i*.0002+1e-9)/(i*.0002+1e-9) for i in range(1001))))
