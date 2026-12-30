from dev import *
def thru(rs,l):  # mover of lag class l crosses opposite list rs in order; symmetric law
    s=0
    for r in rs:
        d=(r-l)%6
        if d==0: s+=26;l+=26
        elif d==4: s-=4;l-=4
    return s
if __name__=="__main__":
 for D in ([3280,2340],[3124,2508],[3496-324,2496],[3232,2568]):
  R=[];Lx=[]
  for A,B in((310,310),(514,310),(310,514),(514,514)):
    ser,sn,z=simulate([A]+D,[B],[],7000,Z0=2400,probes=(700,-701))
    R.append([x[1] for x in decode(ser[700],700) if x[0]=='R']); Lx.append([x[1] for x in decode(ser[-701],-701) if x[0]=='L'])
  print(D,R,Lx,[[thru(r,l) for r in Lx] for l in(0,2,4)])
