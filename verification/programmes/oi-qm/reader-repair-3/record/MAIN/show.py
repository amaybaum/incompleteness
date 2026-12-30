import sys,os; sys.path.insert(0,os.path.dirname(__file__)); from tfollow import *
d=json.load(open(sys.argv[1])); T=Tube(d); q,x,y,z,t0=map(int,sys.argv[2:7]); D=T.H[q][t0]^{(x,y,z)}
for t in range(t0,t0+int(sys.argv[7])): D=T.step(D,t); print(t+1,sorted(D^T.H[q][(t+1)%4],key=lambda p:(p[2],p))[:14])
