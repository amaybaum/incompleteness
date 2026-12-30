from dev import *
import sys
def thru(rs,l):
    s=0;l=l%6;rs=list(rs);o=[]
    for r in rs:
        d=(r-l)%6
        if d==0: s+=26;l=(l+26)%6;o.append(r+26)
        elif d==2: o.append(r-4)
        else: s-=4;l=(l-4)%6;o.append(r)
    return s,o
if __name__=="__main__":
  pass
def main():
  global D1
D1=int(sys.argv[1]);seen={}
for D2 in range(int(sys.argv[2]),int(sys.argv[3]),12):
  R=[]
  for A,B in((310,310),(514,310),(310,514),(514,514)):
    ser,sn,z=simulate([A,D1,D2],[B],[],4200,Z0=1500,probes=(100,))
    R.append([x[1] for x in decode(ser[100],100) if x[0]=='R'])
  sig=tuple(tuple(x%6 for x in r) for r in R)
  g=[l for l in(0,2,4) if len({thru(r,l)[0] for r in R})==1]
  g2=[l for l in(0,2,4) if len({thru(r,l)[0]%12 for r in R})==1]
  if sig not in seen or g: print(D2,R if sig not in seen else '',sig,'equal shift for l=',g,g2,flush=True)
  seen[sig]=1
