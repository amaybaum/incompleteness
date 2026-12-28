from math import *
import numpy as np
s=1/sqrt(2); z,o=np.array([1,0.]),np.array([0,1.]); p,m=s*(z+o),s*(z-o); k=np.kron
T=[s*(k(z,o)+k(o,z)),s*(k(z,m)+k(o,p)),s*(k(p,o)+k(m,z)),s*(k(p,m)+k(m,p))]; P=[k(z,z),k(z,p),k(p,z),k(p,p)]
print(np.round(np.array(T)@np.array(T).T,12)); print(np.round((np.array(T)@np.array(P).T)**2,4))
for a in(90,60,30,10):
    c=cos(radians(a)/2); n=1
    while c**n>s+1e-12: n+=1
    print(a,2*n,c**n)
w=1-s; print("overlap",w,"error",w*w/4)
# hemisphere model at 90 deg: density cos/pi around each axis, overlap by integration
N=1500; t=(np.arange(N)+.5)/N*pi; f=(np.arange(2*N)+.5)/(2*N)*2*pi; A,B=np.meshgrid(t,f,indexing='ij')
u=np.maximum(np.cos(A),0)/pi; v=np.maximum(np.sin(A)*np.cos(B),0)/pi; print("integral",(np.minimum(u,v)*np.sin(A)).sum()*(pi/N)**2)
