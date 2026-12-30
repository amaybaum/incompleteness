"""Exact one-round question. Inner set = cube a*b*c (one half of space-time, both slices). Unknown: two code words, one common incoming pattern outside.
After T ticks (even) the inner set plus a shell of width s must be the same for the intact word and for every single flip of it, and inner = the word again."""
import sys,itertools as I,subprocess,time,json
a=tuple(int(x) for x in sys.argv[1].split('x')); T=int(sys.argv[2]); sh=int(sys.argv[3]); lim=int(sys.argv[4]); law=sys.argv[5] if len(sys.argv)>5 else 'round'
dist=lambda p:sum(max(0,-x,x-n+1) for x,n in zip(p,a))
rng=lambda r:[p for p in I.product(*[range(-r,n+r) for n in a]) if dist(p)<=r]
nv=0; cl=[]
def new():
    global nv; nv+=1; return nv
D=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
nb=lambda p:[tuple(x+y for x,y in zip(p,d)) for d in D]
memo={}
def F(xs):
    k=tuple(sorted(xs))
    if k in memo: return memo[k]
    f=new(); memo[k]=f
    if law=='round':
        for S in I.combinations(k,5): cl.append(list(S)+[-f]); cl.append([-x for x in S]+[-f])
        for S in I.combinations(k,2):
            r=list(k)
            for x in S: r.remove(x)
            for U in I.combinations(r,2): cl.append([-S[0],-S[1],U[0],U[1],f])
    else:
        for z in I.product((0,1),repeat=6): cl.append([(-x if v else x) for x,v in zip(k,z)]+[f if sum(z)%2 else -f])
    return f
mx={}
def xor(p,f):
    k=(p,f)
    if k in mx: return mx[k]
    o=new(); mx[k]=o; cl.extend([[-o,p,f],[-o,-p,-f],[o,-p,f],[o,p,-f]]); return o
# slices at time 0 (cells with even sum) and -1 (odd sum) => one value per cell
R=T+sh; common={p:new() for p in rng(R) if dist(p)>0}; inner=rng(0)
W=[{p:new() for p in inner} for _ in range(2)]
cl.append([new_ for new_ in []] or [W[0][inner[0]],-W[0][inner[0]]])
def run(st0):
    st=dict(st0)
    for t in range(T):   # update cells whose parity is odd relative to t
        r=R-1-t; up={}
        for p in rng(r):
            if (sum(p)+t)%2: up[p]=xor(st[p],F([st[q] for q in nb(p)]))
        st.update(up)
    return st
def eq(x,y): 
    if x!=y: cl.extend([[-x,y],[x,-y]])
cases=0
for w in W:
    ref=run({**common,**w})
    for p in inner: eq(ref[p],w[p])
    cases+=1
    for q in inner:
        z=run({**common,**{p:(-v if p==q else v) for p,v in w.items()}}); cases+=1
        for p in rng(sh): eq(z[p],ref[p])
df=[xor(W[0][p],W[1][p]) for p in inner]; cl.append(df)
f=f'MAIN/{sys.argv[1]}_{T}_{sh}_{law}.cnf'
open(f,'w').write(f'p cnf {nv} {len(cl)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in cl))
t0=time.time(); o=subprocess.run(['cadical','-q','-t',str(lim),f],capture_output=True,text=True).stdout
res='SAT' if 's SATISFIABLE' in o else 'UNSAT' if 's UNSAT' in o else 'no answer'
print(sys.argv[1],'T',T,'shell',sh,law,'cases',cases,'variables',nv,'clauses',len(cl),'->',res,'%.1fs'%(time.time()-t0),flush=True)
if res=='SAT':
    m={abs(int(x)):int(x)>0 for l in o.splitlines() if l.startswith('v') for x in l[1:].split()}
    json.dump(dict(a=a,T=T,sh=sh,common=[p for p,v in common.items() if m.get(v)],words=[[p for p in inner if m.get(w[p])] for w in W]),open(f[:-4]+'.json','w')); print('words',[[p for p in inner if m.get(w[p])] for w in W],'incoming ones',sum(bool(m.get(v)) for v in common.values()))
import os; os.remove(f)
