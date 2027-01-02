from dev import *
zr=np.arange(-300,301); m=abs(zr)<=100
ra,rb=[(clock(t)*(abs(zr)==72)+pulse(zr,t,0)).astype(np.int16) for t in(-1,0)]; ref={}
for t in range(1,T+1):
    ra,rb=step(ra,rb); ref[(ra[m].tobytes(),rb[m].tobytes())]=t
if __name__=="__main__":
  H=6800
  z=np.arange(-1700,1701); mm=abs(z)<=100
  for Cc in(418,1266):
    Ds=np.arange(2600,3800,2); st4=[]
    ph={}
    for A,B in((310,310),(514,310),(310,514),(514,514)):
      def st(t): return (clock(t)*(abs(z)==72)+pulse(z,t,0)+pulse(z,t,A)+pulse(z,t,Ds[:,None])+pulse(-z,t,B)+pulse(-z,t,T+Cc)).astype(np.int8)
      a,b=st(-1),st(0)
      for t in range(1,H+1):
        a,b=step(a,b); a[:,[0,-1]]=0;b[:,[0,-1]]=0
        if t>5000 and t%300==0: f=abs(z)>1400; a[:,f]=0;b[:,f]=0
      ph[A,B]=[ref.get((a[i,mm].astype(np.int16).tobytes(),b[i,mm].astype(np.int16).tobytes())) for i in range(len(Ds))]
    good=[(int(D),(H-ph[310,310][i])%T) for i,D in enumerate(Ds) if ph[310,310][i] and len({ph[k][i] for k in ph})==1]
    print(Cc,len(good),good[:40],'offsets',sorted({g[1] for g in good}))
