from cross import *
from itertools import permutations
B=list(product((0,1),repeat=3)); q=sites(D)
names=[n for n,*_ in schedule(1,1,1)]
P=15
print("A. three runs, all 512 data, P=15:",sum(good(list(x),P) for x in product(B,repeat=3)))
box=lambda H,t:(frozenset(m for m in H[t][0] if -1<=m[0]<=D+1 and -3<=m[1]<=1),frozenset(H[t][1]))
# induction step: contents of the box at a fixed phase of run 2 depend on run 2's data alone
for th in range(0,15):
    g={}
    for x in product(B,repeat=2):
        g.setdefault(x[1],set()).add(box(play(list(x),P,P+20),P+th))
    if all(len(v)==1 for v in g.values()): print("B. box state at phase",th,"of the next run does not depend on the previous data"); break
print("C. pulses left out (runs with 2 cycles, of 64 correct):")
for n in names[1:]:
    if n in('h','r'): continue
    c=0
    for x in product(B,repeat=2): c+=good(list(x),P,drop=(n,))
    s=[]
    for k in(-1,1):
        e=0
        for x in product(B,repeat=2):
            try:e+=good(list(x),P,shift={n:k})
            except AssertionError: pass
        s.append(e)
    print("  ",n,"left out:",c," one tick early/late:",s)
def bad1(c): # no nonlinear flip: s never changes
    E,W,N,S,s=c; return (W,E,S,N,s) if s else c
def bad2(c): # flip but no bounce
    E,W,N,S,s=c; return (E,W,N,S,s^((E^W)&(N^S)))
def bad3(c): # linear flip s^=E^W, no bounce
    E,W,N,S,s=c; return (E,W,N,S,s^E^W)
print("D. altered laws, single run of 8:",[sum(good([x],P,col=b) for x in B) for b in(bad1,bad2,bad3)])
print("E. influence of one bit, D=6")
D6=6
O=lambda p:-1<=p[0]<=1 and -2<=p[1]<=0
for n,i in(('j',0),('h',1),('r',2)):
  for ctx in B:
    if ctx[i]: continue
    y=list(ctx); y[i]=1; H0=play([ctx],P,45,D6); H1=play([tuple(y)],P,45,D6)
    ts=[t for t in range(-2,40) if any(O(p) for p in (H0[t][0]^H1[t][0])|{(*a,'s') for a in H0[t][1]^H1[t][1]})]
    dm=[t for t in range(0,40) if ((0,0) in H0[t][1])!=((0,0) in H1[t][1])]
    print("  flip",n,"at (j,h,r)=",ctx,": O differs at ticks",ts,"; register m differs",(dm[0],dm[-1]) if dm else None)
print("F. route of h (world line of the difference, D=3)")
for ctx in((0,0,0),(1,0,0)):
    H0=play([ctx],P,24);H1=play([(ctx[0],1,ctx[2])],P,24)
    print("  j=",ctx[0],[(t,sorted((H0[t][0]^H1[t][0])),sorted(H0[t][1]^H1[t][1])) for t in range(4,17)])
print("G. exact reversal:",end=' ')
ok=True
for x in B:
    H=play([x,B[5]],P,60); mv,st=H[60]
    for _ in range(90): mv,st=back(mv,st)
    ok&=(mv,st)==(H[-30][0],H[-30][1])
print(ok)
print("H. final movers, one run, tick 40: per data the exits")
F={x:play([x],P,40)[40][0] for x in B}; com=set.intersection(*F.values())
print("  distinct",len({frozenset(f) for f in F.values()}),"common",len(com))
for x in B: print("  ",x,sorted(F[x]-com))
# conditional records: decision read from memory, not from the travelling copy
print("I. outside changes at tick 1 (test of route)")
for x in((0,1,0),(1,1,0)):
    H=play([x],P,1); mv,st=H[1]
    for lab,(mm,ss) in dict(nothing=(mv,st),flip_memory_a=(mv,st^{q['a']}),flip_copy=(mv^{(1,-2,'E')},st)).items():
        t=1;m2,s2=set(mm),set(ss)
        while t<2*D+7: m2,s2=step(m2,s2);t+=1
        print("  ",x,lab,"-> m =",int(q['m'] in s2))
aff=0
for p in permutations(range(4)): aff+= (p[0]^p[1]^p[2]^p[3])==0
print("J. two-bit one-to-one maps that are affine:",aff,"of 24")
