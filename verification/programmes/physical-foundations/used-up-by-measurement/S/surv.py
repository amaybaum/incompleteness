# the lossy survivors of case HK: what do they look like, and what happens to p when q is copied?
import collections
nm=['q1','p1','q2','p2']
def row(r): return '+'.join(nm[i] for i in range(4) if r>>i&1) or '0'
L=[tuple(map(int,l.split())) for l in open('surv_10.txt')]; M={tuple(map(int,l.split())) for l in open('surv_11.txt')}
print('same survivors with known and unknown blanks:',{l[0] for l in L}=={l[0] for l in M})
c=collections.Counter()
mono=[];other=[]
for k,inv,nt,A in L:
    R=[k>>4*b&15 for b in range(4)]
    (mono if all(bin(r).count('1')<=1 for r in R) else other).append((k,inv,nt,A,R))
print('survivors',len(L),'with every new bit = one old bit or 0:',len(mono),'; with sums:',len(other))
print('questions readable (bitmask 2=q,4=p,8=y):',collections.Counter(l[3] for l in L))
for name,S in (('plain',mono),('with sums',other)):
    print(name,'one-to-one',sum(s[1] for s in S),'notes',sum(s[2] for s in S))
    for s in [s for s in S if s[2]][:12]: print('   ',' , '.join(n+"'="+row(r) for n,r in zip(nm,s[4])))
print('one-to-one survivors:'); 
for s in mono+other:
    if s[1]: print('   ',' , '.join(n+"'="+row(r) for n,r in zip(nm,s[4])))
