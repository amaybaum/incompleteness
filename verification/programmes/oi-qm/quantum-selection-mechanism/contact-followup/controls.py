"""Controls for the Bell test and the corrected square semigroup."""
from math import sin,cos,pi,exp,sqrt

if not __debug__:
    raise RuntimeError("Checks require assertions")

for n in (2,3,4):
    def read(theta):
        v=1+0j
        flip=1
        if theta>pi/2:
            theta-=pi
            flip=-1
        # One passive equatorial probe after n fresh contacts.
        a=theta/n
        for _ in range(n):
            v*=cos(a)**2+1j*sin(a)*cos(a)
        return flip*v
    left,right=[read(t) for t in (0,pi/2)],[read(t) for t in (3*pi/4,pi/4)]
    score=sum((-1)**(i*j)*(x.conjugate()*y).imag
              for i,x in enumerate(left) for j,y in enumerate(right))
    assert abs(score-sqrt(2)*(1+cos(pi/(2*n))**n)*cos(pi/(4*n))**n)<1e-12
    assert (score>2)==(n>=3)
    print(n, round(score,8))

def jump(state):
    x,y,u,v=state
    return (u,0,x,0)

initial=(1,1,-1,-1)
assert jump(jump(initial))!=jump(initial)
for t in (0,0.01,0.5,1,3,5):
    state=initial
    weight=exp(-t)
    x=y=0
    for j in range(100):
        x+=weight*state[0]
        y+=weight*state[1]
        state=jump(state)
        weight*=t/(j+1)
    assert abs(x-exp(-2*t))<1e-12 and abs(y-exp(-t))<1e-12
print("Square transfer checks",6)
