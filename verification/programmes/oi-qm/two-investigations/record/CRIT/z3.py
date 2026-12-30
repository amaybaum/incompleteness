"""own sparse program on the infinite cubic lattice (dict, default from a random oracle inside a ball). (A) half-known start: region {e1 + 5 outer neighbours} after 2 steps
holds x in one digit and p in other digits. (B) #2117 contact: noise on one side of the plane x1=0 vs the other transfer; (C) their pair under the premise, rounded, two readers."""
import random, itertools
random.seed(9)
E=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]
add=lambda s,e:(s[0]+e[0],s[1]+e[1],s[2]+e[2])
def value(now,old,rule,q,s,t,memo):
    if t==0: return now(s)
    if t==-1: return old(s)
    if (s,t) not in memo: memo[s,t]=(rule(sum(value(now,old,rule,q,add(s,e),t-1,memo) for e in E))-value(now,old,rule,q,s,t-2,memo))%q
    return memo[s,t]
class Rnd(dict):
    def __init__(s,q): s.q=q
    def __missing__(s,k): s[k]=random.randrange(s.q); return s[k]
o=(0,0,0); e1=E[0]; outer=[add(e1,e) for e in E if add(e1,e)!=o]
for q in (2,3,5,6):
    good=0
    for _ in range(40):
        N,B=Rnd(q),Rnd(q); m={}; v=lambda s,t:value(N.__getitem__,B.__getitem__,lambda S:S,q,s,t,m)
        a=(v(e1,1)-sum(N[n] for n in outer)+B[e1])%q                       # one digit of e1 ('before' at step 2); known: now(outer), before(e1)
        b=(sum(N[e] for e in E[1:])-(v(e1,2)-sum(v(n,1) for n in outer)))%q # other digits; known: now(-e1, +-e2, +-e3)
        good+=(a,b)==(N[o],B[o])
    print('A q',q,'x from one digit, p from other digits, same six cells, one known digit per cell:',good,'of 40')
r=lambda S:(S+1)//3
D=[(-2,0,0),(2,0,0),(-2,1,1),(2,1,1)]
fix=[(-2,2,0),(2,-1,1)]; con=[(-2,2,1),(-2,-1,0),(-2,0,-1),(2,-1,0),(2,2,1),(2,1,2)]
det=[(0,1,0),(-1,2,2),(-1,-1,-1),(-1,-1,1),(-1,2,0),(-1,0,2),(1,-2,0),(1,-1,1),(1,0,2),(1,1,-1)]
def out(b,noise=0):
    N={s:1 for s in fix}; N.update(zip(D,b)); B={s:1 for s in con+det}
    if noise:
        for s in itertools.product(range(-5,6),repeat=3):
            if s[0]*noise>0 and s not in D: N[s]=random.randrange(2); B[s]=random.randrange(2)
            elif s in D and s[0]*noise>0: B[s]=random.randrange(2)
    m={}; return tuple(value(lambda s:N.get(s,0),lambda s:B.get(s,0),r,2,s,2,m) for s in D)
A=list(itertools.product((0,1),repeat=4))
print('B contact right:',all(out(b)==(1-b[0],b[1]^b[3],b[2]^b[0],1-b[3]) for b in A),
 '| noise right, X transfer unchanged:',all((lambda z:(z[0],z[2]))(out(b,1))==(1-b[0],b[2]^b[0]) for b in A for _ in range(5)),'| noise left, P transfer unchanged:',all((lambda z:(z[1],z[3]))(out(b,-1))==(b[1]^b[3],1-b[3]) for b in A for _ in range(5)))
good=0
for _ in range(60):   # premise: only 'now' of the helpers' other neighbours and 'before' of the helpers known; data sites wholly free
    N,B=Rnd(2),Rnd(2); H=[(-3,0,0),(3,0,0)]; S=D[:2]
    for h,s in zip(H,S):
        for i,n in enumerate([add(h,e) for e in E if add(h,e)!=s]): N[n]=int(i==0)
        B[h]=0
    m={}; f=lambda s,t:value(N.__getitem__,B.__getitem__,r,2,s,t,m)
    good+=tuple(f(h,1) for h in H)==tuple(N[s] for s in S)   # reader 2; reader 1 = data sites, whose 'before' at step 1 is N[s]
print('C rounded law, premise: helpers give (x,p) of #2117 pair:',good,'of 60')
