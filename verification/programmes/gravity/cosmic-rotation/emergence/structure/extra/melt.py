from fit import *
# melting: random +1 errors of density rho (eps with constant profile m=0), time when half the cells differ
for bg,f in(('code',None),('file','bg4_16m1.txt'),('flat',None)):
  for rho in(1e-2,1e-3,1e-4):
    L=48 if bg!='file' else 48
    d=run((L,)*3,32,bg,0,rho,(0,0,0),400 if bg=='flat' else 120,2,'d',5,2,f);i=np.argmax(d[:,5]>.5)
    print(bg,'error density %g: half the cells changed at tick'%rho,int(d[i,0]) if d[:,5].max()>.5 else '> %d'%d[-1,0],flush=True)
