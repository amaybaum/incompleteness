import numpy as np
from wire import wire
def s1(A,B): return (np.roll(A,1,-1)&np.roll(A,-1,-1))^B, A
Z=160;p0=np.zeros(Z,int);m=lambda t:wire(t,Z,p0)
if __name__=="__main__":
  for cells in([(40,1)],[(40,-1)],[(40,1),(80,-1)],[(40,1),(84,-1)]):
      A,B=m(0).copy(),m(-1).copy()
      for z0,d in cells:A[z0]^=1;B[z0-d]^=1
      out=[]
      for t in range(1,61):
          A,B=s1(A,B)
          if t in(10,19,20,21,22,23,24,30,60):out.append((t,list(np.nonzero(A!=m(t))[0])))
      print(cells,out)
