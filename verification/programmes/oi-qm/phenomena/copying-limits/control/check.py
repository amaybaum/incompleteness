"""Positive control: ordinary classical copying with later use, q=2 rounded rule, quiet surroundings.
Written separately from search.py (dense array, raw rule). Prints the pointer table and ends 'all as expected'."""
import numpy as np, subprocess, sys, os
from itertools import product
R=16; N=2*R+1
def step(P,C):
    s=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1)); return ((s+1)//3-P)%2
at=lambda c:tuple(np.add(c,R))
def world(old,new):
    P,C=(np.zeros((N,)*3,int) for _ in range(2))
    for c in old:P[at(c)]=1
    for c in new:C[at(c)]=1
    return P,C
# first device of the search whose targets start empty and are used by nothing else
out=subprocess.run([sys.executable,'-I','-B',os.path.join(os.path.dirname(os.path.abspath(__file__)),'search.py')],capture_output=True,text=True,check=True).stdout.splitlines()
print('devices found by the search:',out[0])
OLD,NEW,p1,p2,T1,T2,per=eval(out[1]); t1,t2=T1[0],T2[0]
print('fixed excitations: older slice',OLD,'newer slice',NEW,'| input (0,0,0) newer slice | pointers',p1,p2,'| targets',t1,t2)
ok=len(OLD)+len(NEW)==4
for b in (0,1):
    P0,C0=world(OLD,NEW+([(0,0,0)] if b else [])); P,C=P0,C0
    P,C=C,step(P,C); a=(C[at(p1)],C[at(p2)])
    if b==0: ref=a
    else: ok&=(a[0]!=ref[0] and a[1]!=ref[1])
    tab={}
    for v in product((0,1),repeat=2):
        X=C.copy(); X[at(p1)],X[at(p2)]=v; Y=step(P,X); tab[v]=(int(Y[at(t1)]),int(Y[at(t2)]))
    ok&=all((tab[0,j][0]!=tab[1,j][0]) for j in(0,1)) and all(tab[i,0][1]!=tab[i,1][1] for i in(0,1))
    ok&=all(tab[i,0][0]==tab[i,1][0] for i in(0,1)) and all(tab[0,j][1]==tab[1,j][1] for j in(0,1))
    print('input',b,'pointers at tick 1:',tuple(map(int,a)),'targets at tick 2 for pointer values 00,01,10,11:',[tab[v] for v in product((0,1),repeat=2)])
    for t in range(2,13): P,C=C,step(P,C)
    r=(P==P0).all() and (C==C0).all(); ok&=bool(r); print('   whole world restored at tick 12:',bool(r))
print('all as expected' if ok else 'UNEXPECTED')
