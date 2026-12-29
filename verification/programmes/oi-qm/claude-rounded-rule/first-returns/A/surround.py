from count import *
k,b=1,2
def run(S):
    nf=bad=p0=0; ex=None; tot=0
    for x in S:
        n=bonds(x)
        F={(c[0]+i,c[1]+j) for c in x for i in range(-2,3) for j in range(-2,3) if 0<abs(i)+abs(j)<=2}-set(x)
        eb=lambda y,f:sum(d1(a,f)==1 for a in y)
        MI=list(moves(x,-1));MO=list(moves(x,1))
        for f in F:
            n0=n+eb(x,f); C=defaultdict(Counter)
            for s,M in((1,MI),(-1,MO)):
                for P,K,m,v,y in M:
                    if f in y: continue
                    C[P][K*k-b*min(n0,m+eb(y,f))]+=s
            w=[]
            for P in C:
                a=0
                for e in sorted(C[P]):
                    a+=C[P][e]
                    if a: w.append((P,e,a))
            nf+=1; bad+=bool(w); p0+=sum(q[0]==(0,0) for q in w); tot+=len(w)
            if w and ex is None: ex=(x,f,w[:3])
    print(len(S[0]),"particles: (block,frozen cell) cases",nf,"violated",bad,"violated counts",tot,"of them P=0:",p0,"first",ex)
run([((0,0),)]);run(PAIRS);run(TR)
g0=g1=0
for x in TR:
    n=bonds(x)
    for P,K,m,v,y in moves(x,-1):
        for E in range(-4,4): g0+=E>=K*k-b*n; g1+=E>=K*k-b*min(n,m)
fin=0;c=Counter();opp="02143"
for l in open("table.txt"):
    r=l.split()
    if r[0]!="3": continue
    fin+=1; x=[(int(r[1]),int(r[2])),(int(r[3]),int(r[4])),(int(r[5]),int(r[6]))]
    i,o=r[-2:]
    t="bonded" if bonds(x) else "unbonded"
    c[t,"rest stays rest" if i==o=="000" else "v'=v" if i==o else "straight back" if o=="".join(opp[int(q)] for q in i) else "other"]+=1
print("linked-triple states E=-4..3: G0",g0,"G1",g1,"final",fin); print(sorted(c.items()))
