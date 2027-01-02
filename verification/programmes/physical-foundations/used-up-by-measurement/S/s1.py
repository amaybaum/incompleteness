# S1. Words of H and C: (a) which single functionals can be read, (b) recount of the critic's gates, (c) the word for y1+y2.
import itertools, collections
# a point of n carriers = integer, bits (q1,p1,q2,p2,...) ; functionals likewise, f(x)=parity(f&x)
par=lambda a: bin(a).count('1')&1
Qf=lambda f,n: sum(((f>>2*i)&1)&((f>>(2*i+1))&1) for i in range(n))&1
def H(i,x):  a=x>>2*i&3; return x&~(3<<2*i) | ((a>>1)|((a&1)<<1))<<2*i
def C(i,j,x):  # q_i added to q_j, p_j added to p_i
    return x ^ ((x>>2*i&1)<<2*j) ^ ((x>>(2*j+1)&1)<<(2*i+1))
def pull(f,act,n): # functional f after act, written in the contents before it
    r=0
    for b in range(2*n):
        if par(f&act(1<<b)): r|=1<<b
    return r
for n in (1,2,3):
    acts=[('H%d'%(i+1),lambda x,i=i:H(i,x)) for i in range(n)]+[('C%d>%d'%(i+1,j+1),lambda x,i=i,j=j:C(i,j,x)) for i in range(n) for j in range(n) if i!=j]
    seen={1<<2*i:('read q%d'%(i+1),) for i in range(n)}; todo=collections.deque(seen)
    while todo:
        f=todo.popleft()
        for name,a in acts:
            g=pull(f,a,n)
            if g not in seen: seen[g]=(name,)+seen[f]; todo.append(g)
    sing={f for f in range(1,4**n) if Qf(f,n)==0}
    print(n,'carriers: readable single functionals',len(seen),'= those with Q=0:',set(seen)==sing)
    if n==2: print('  y1 alone readable:',3 in seen,'; y1+y2 readable:',15 in seen,' word (left to right):',' '.join(seen[15]))
    if n==3: print('  y1+y2+y3 readable:',63 in seen)
# direct check of the word on all contents
w=seen2=None
def run(word,x):
    for a in word:
        if a[0]=='H': x=H(int(a[1])-1,x)
        elif a[0]=='C': x=C(int(a[1])-1,int(a[3])-1,x)
    return x
n=2; acts=[('H1',lambda x:H(0,x)),('H2',lambda x:H(1,x)),('C1>2',lambda x:C(0,1,x)),('C2>1',lambda x:C(1,0,x))]
best=None
for L in range(1,6):
    for wd in itertools.product(['H1','H2','C1>2','C2>1'],repeat=L):
        for t in (0,1):
            if all((run(wd,x)>>2*t&1)==par(x) for x in range(16)): best=(wd,t+1); break
        if best: break
    if best: break
print('shortest word found by direct trial:',' '.join(best[0]),', then read q of carrier',best[1])
# (b) independent recount: matrices as images of the 4 basis vectors, preserving the pairing
B=lambda u,v: (par((u&1)*(v>>1&1)) ^ ((u>>1&1)*(v&1)) ^ ((u>>2&1)*(v>>3&1)) ^ ((u>>3&1)*(v>>2&1)))
tot=mix=hid=two=orth=orthmix=silent=0
basisB=[[B(1<<i,1<<j) for j in range(4)] for i in range(4)]
spread={f for f in range(1,16)}
for cols in itertools.permutations(range(1,16),4):
    if any(B(cols[i],cols[j])!=basisB[i][j] for i in range(4) for j in range(i)): continue
    tot+=1
    app=lambda x: (cols[0] if x&1 else 0)^(cols[1] if x&2 else 0)^(cols[2] if x&4 else 0)^(cols[3] if x&8 else 0)
    pb=lambda f: sum(1<<b for b in range(4) if par(f&cols[b]))
    rq,rp=pb(4),pb(8)                    # q and p of carrier b after the gate
    mixing=bool((rq|rp)&3); mix+=mixing
    if mixing:
        vis=[r for r in (rq,rp) if r&3 and (r>>2)!=3]
        hid+= not vis
        # compare with "gate not done" for B knowing q_b, p_b beforehand (values 0), a fair or known
        chg=[f for f,r in ((4,rq),(8,rp)) if r!=f]   # a formerly known reading has become something else
        two+= (not vis) and bool(chg)
    silent+= (not mixing) 
    o=all(Qf(app(x),2)==Qf(x,2) for x in range(16)); orth+=o; orthmix+=o and mixing
print('pairing-preserving gates',tot,', mixing a into b',mix,', not seen by one direct reading',hid,', of these seen when compared with "gate not done"',two)
print('gates that also keep Q',orth,', of these mixing',orthmix)
