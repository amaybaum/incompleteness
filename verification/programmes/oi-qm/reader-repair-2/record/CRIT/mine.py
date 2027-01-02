import json,itertools as I
# own check, written from the report's rule + data file; full second-order state on Z^3 (both parities kept as one staggered field)
d=json.load(open('MAIN/x_2x2x1_4_0_FF_L8-8-8_R3K1D2_one.json')); o=d['o']
ones={tuple(p) for p in d['CELL']}
def nb(p):
    x,y,z=p; return ((x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1))
w=lambda p:(p[0]%8,p[1]%8,p[2]%8)
rule=lambda n:n in(2,3,4)
G=[ones]
A=list(I.product(range(8),repeat=3))
for t in range(4):
    c=G[-1]; n=set(c)
    for p in A:
        if (sum(p)+t+o)%2 and rule(sum(w(q) in c for q in nb(p))): n^={p}
    G.append(n)
print('returns',G[4]==G[0],'ones per tick',[len(g) for g in G[:4]])
box=[(0,0,0),(1,0,0),(0,1,0),(1,1,0)]
print('store per tick',[[int(b in g) for b in box] for g in G[:4]])
def step(D,t):
    c=G[t%4]; n=set(D); cand=set()
    for p in D: cand.update(nb(p))
    for p in cand:
        if (sum(p)+t+o)%2:
            a=sum((w(q) in c)!=(q in D) for q in nb(p)); b=sum(w(q) in c for q in nb(p))
            if rule(a)!=rule(b): n^={p}
    return n
def run(flips,N):
    D=set(); H=[]
    for t in range(N+1):
        for (p,s) in flips:
            if s==t: D=D^{p}
        H.append(frozenset(D)); D=step(D,t)
    return H
cases=[(p,t) for t in range(4) for p in box if (sum(p)+t+o)%2==0]
print(len(cases),'cases'); S={}
R=80
for c in cases:
    H=run([c],R*1); S[c]=H
    bad=[t//4 for t in range(4,R+1,4) if any(b in H[t] for b in box)]
    near=min(max(abs(q[0]),abs(q[1]),abs(q[2])) for t in range(20,R+1) for q in H[t]); n5=min(min(abs(q[2]) for q in H[t]) for t in range(20,R+1))
    rep=[t for t in range(c[1],R-7) if H[t+8]=={(x,y,z+(8 if z>0 else -8)) for x,y,z in H[t]}]
    h=H[24]; up=[q for q in h if q[2]>0]; lo=[q for q in h if q[2]<=0]
    print(c,'wrong round ends',bad,'n@24',len(h),'near',near,n5,'max size',max(map(len,H)),'repeat from tick',min(rep),'contig',len(rep)==R-7-min(rep),'gap',min(q[2] for q in up)-max(q[2] for q in lo),sorted(h))
dist=lambda A,B:min((sum(abs(x-y) for x,y in zip(p,q)) for p in A for q in B),default=99)
# min over all pairs, separation in ticks
best={}
for a in cases:
  for b in cases:
    for k in range(0,13):
        s=b[1]+4*k-a[1]
        if s<=0: continue
        m=min(dist(S[a][t+4*k],S[b][t]) for t in range(b[1],R-4*k+1))
        best.setdefault(('k',k),[]).append(m); best.setdefault(('s',s),[]).append(m)
print({k[1]:min(v) for k,v in best.items() if k[0]=='k'}); print({k[1]:min(v) for k,v in sorted(best.items()) if k[0]=='s'})
# direct joint runs: pairs at every tick separation 1..11, and pairs in the same tick/round
fail={};tot={}
for a in cases:
  for b in cases:
    for k in range(0,3):
        s=b[1]+4*k-a[1]
        if s<0 or (s==0 and a>=b): continue
        H=run([a,(b[0],b[1]+4*k)],48); f=(b[1]+4*k)//4+2
        bad=[n for n in range(f,13) if any(q in H[4*n] for q in box)]
        tot[s,k]=tot.get((s,k),0)+1
        if bad: fail.setdefault((s,k),[]).append((a,b,bad[:3],len(H[48])))
print('pairs tested',tot); print('fail',{k:(len(v),v[:2]) for k,v in fail.items()})
