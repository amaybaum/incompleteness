import numpy as np, math
z=np.array([1,0.]);o=np.array([0,1.]);p=(z+o)/2**.5;m=(z-o)/2**.5;k=np.kron
B=[k(z,o)+k(o,z),k(z,m)+k(o,p),k(p,o)+k(m,z),k(p,m)+k(m,p)]; B=[b/2**.5 for b in B]
print('basis:',np.allclose([[a @ b for a in B] for b in B],np.eye(4)))
print('excluded chances:',[round((b @ s)**2,12) for b,s in zip(B,[k(z,z),k(z,p),k(p,z),k(p,p)])],' control (wrong order):',round((B[0]@k(p,p))**2,3))
for al in (90,60,30,10):
    c=math.cos(math.radians(al)/2); n=math.ceil(round(math.log(2)/(-2*math.log(c)),9)); print(al,'deg: k',n,'cells',2*n,' bound at eps=1e-3',round((4e-3)**(1/(2*n)),3))
w=1-math.sin(math.pi/4); print('hemisphere model overlap',round(w,3),' needs test error >=',round(w*w/4,4))
