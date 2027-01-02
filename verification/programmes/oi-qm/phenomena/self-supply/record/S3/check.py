"""S3 check: raw rounded rule on a dense 3-D grid (raw3d.py), written separately from self.cpp and from the Lean file. Ends 'all as expected'."""
from raw3d import *
ok=True
def say(name,got,want):
    global ok; g=got==want; ok&=g; print(('ok   ' if g else 'FAIL ')+name+':',got)
S=(-1,0,0)
# device 1: 2x3 patch
k1=known(S,5,{(0,0,0):1,(0,1,0):1,(0,2,0):1,(1,0,0):0,(1,2,0):0},{(0,0,0):0,(0,2,0):0,(1,0,0):1,(1,1,0):1,(1,2,0):1})
cells,W0,h=run((2,3,1),S,k1,5,120); src=list(h)
def raw(h,T,r,sw): return all((h[s][T][0][at(r)]==s[sw]).all() and (h[s][T][1][at(r)]==s[1-sw]).all() for s in h)
say('device 1: preparations, known slots at tick -5',(len(W0[0]),len(k1)),(4,10))
say('device 1: every apparatus cell uniform at tick 0',marginals(cells,W0),True)
say('device 1: source and clone (-1,2,0) hold the state at tick 7',(raw(h,7,S,1),raw(h,7,(-1,2,0),1)),(True,True))
say('device 1: first common return of the whole grid',next(t for t in range(1,121) if all((h[s][t][j]==h[s][0][j]).all() for s in h for j in(0,1))),60)
say('device 1: raw double holders between ticks 1 and 60',[t for t in range(1,61) if sum(raw(h,t,r,t%2) for r in [S,(-1,1,0),(-1,2,0)]+cells)>1],[7,55])
# use of the clone: flip only the newer slot of the clone at tick 7, compare tick 8
use=[]
for r in [S,(-1,1,0),(-1,2,0)]+cells:
    c=0;n=0
    for s in h:
        P,C=h[s][7]; D=C.copy(); D[at((-1,2,0))]^=1; a=step(P,C)[1][at(r)];b=step(P,D)[1][at(r)]; c+=int((a!=b).sum());n+=len(a)
    use.append((r,c,n))
print('     flipping only the clone at tick 7 changes at tick 8 (cell, cases, of):',[u for u in use if u[1]])
# one wrong slot at tick 0 (apparatus only): raw clone still right?
def tol(T,test):
    good=0;tot=0
    for r in cells:
        for sl in(0,1):
            H={}
            for s in h:
                P,C=[x.copy() for x in h[s][0]]; (C if sl else P)[at(r)]^=1; w=(P,C)
                for t in range(T): w=step(*w)
                H[s]={T:w}
            tot+=1; good+=test(H)
    return good,tot
print('     one wrong apparatus slot at tick 0: raw source and clone still right for (good, of)',tol(7,lambda H:raw(H,7,S,1) and raw(H,7,(-1,2,0),1)))
# control: same single-cell statistics (all uniform) but no correlations: all 2^12 apparatus states possible
cu,Wu,hu=run((2,3,1),S,{},0,60)
two=[[S]+cells[:3],[(-1,1,0),(-1,2,0)]+cells[3:]]
box=[S,(-1,1,0),(-1,2,0)]+cells
say('control without correlations: some raw double holder up to tick 60',any(sum(raw(hu,t,r,t%2) for r in box)>1 for t in range(1,61)),False)
masks=[[box[i] for i in range(9) if m>>i&1] for m in range(1,256)]
def anysplit(hh,Ts,f): return any(determines(hh,T,A,f) and determines(hh,T,[r for r in box if r not in A],f) for T in Ts for A in masks)
say('control without correlations: any split, any decoder, one bit c, ticks 1,2,7',anysplit(hu,(1,2,7),lambda s:s[1]),False)
say('positive control, ordinary bit c with device 1 at tick 7 by the split {source} | rest',determines(h,7,[S],lambda s:s[1]) and determines(h,7,box[1:],lambda s:s[1]),True)
# device 2: 2x2x2 cube, four known slots of 16
k2=known(S,10,{(0,1,1):1,(1,1,0):1},{(0,0,1):1,(0,1,0):1}); c2,V0,g=run((2,2,2),S,k2,10,3)
P1=[(-1,1,0),(-1,1,1)]; P2=[S,(-1,0,1)]+c2
say('device 2: preparations, known slots at tick -10',(len(V0[0]),len(k2)),(4096,4))
say('device 2: every apparatus cell uniform at tick 0',marginals(c2,V0),True)
say('device 2: two disjoint parts determine the state at tick 3',(determines(g,3,P1),determines(g,3,P2)),(True,True))
c3,V3,g3=run((2,2,2),S,k2,0,12); b2=[S,(-1,0,1),(-1,1,0),(-1,1,1)]
say('device 2 used at once instead of after 10 ticks: ticks 1..12 at which these two parts work',[t for t in range(1,13) if determines(g3,t,P1) and determines(g3,t,P2)],[])
# device 3: one known cell, five completely unknown cells
S3=(-1,1,0); k3={((0,0,0),0):1,((0,0,0),1):1}; layer=[(-1,y,z) for y in range(3) for z in(0,1)]; Q1=[(-1,0,0),(-1,1,1)]
c4,X0,f=run((1,3,2),S3,k3,11,2); Q2=[r for r in layer+c4 if r not in Q1]
OR=lambda j,s:f[s][2][j][at(Q1[0])]|f[s][2][j][at(Q1[1])]
say('device 3: preparations',len(X0[0]),1024)
say('device 3: every apparatus cell shows all four states at tick 0',all(np.bincount(2*X0[0][at(r)]+X0[1][at(r)],minlength=4).min()>0 for r in c4),True)
say('device 3: the self-made relation, newer slots of (0,0,0) and (0,1,1) are never both 0, same for the next slice',(bool((X0[1][at((0,0,0))]|X0[1][at((0,1,1))]).all()),bool((step(*X0)[1][at((0,0,0))]|step(*X0)[1][at((0,1,1))]).all())),(True,True))
say('device 3: OR of older slots = c, OR of newer slots = p, tick 2',all((OR(0,s)==s[1]).all() and (OR(1,s)==s[0]).all() for s in f),True)
say('device 3: the rest determines the state too',determines(f,2,Q2),True)
def works(kn,wait): h=run((1,3,2),S3,kn,wait,2)[2]; return determines(h,2,Q1) and determines(h,2,Q2)
say('device 3: these two parts work for waiting times 0..24',[t for t in range(25) if works(k3,t)],[11,17])
say('control: known cell holds another value',[works({((0,0,0),0):a,((0,0,0),1):b},11) for a,b in((0,0),(0,1),(1,0))],[False]*3)
say('control: nothing known',works({},11),False)
# additive rule, tick 2: four known relations of any weight. h random, far blocks supply the four offsets
rng=np.random.default_rng(1);N=9;o=4;good=0
def add(P,C): return C,(sum(np.roll(C,d,a) for a in range(3) for d in(1,-1))+P)%2
base=None
for trial in range(200):
    P=rng.integers(0,2,(N,)*3);C=rng.integers(0,2,(N,)*3); R={}
    for p in(0,1):
        for c in(0,1):
            A,B=P.copy(),C.copy();A[o,o,o]=p;B[o,o,o]=c
            for t in(0,1):A,B=add(A,B)
            R[p,c]=(A[o,o,o]^p,B[o,o,o]^c,A[o+1,o,o]^c,B[o+1,o,o]^p)
    good+=len(set(R.values()))==1
say('additive rule: source cell and neighbour show (p,c) up to four offsets that depend on the apparatus only, random apparatus',good,200)
print('all as expected' if ok else 'UNEXPECTED')
