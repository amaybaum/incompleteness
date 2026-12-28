"""Independent countermodels for microscopic selection. Python 3.10+, no packages."""
from itertools import product
from collections import Counter
from fractions import Fraction as Q

def digits(q,n):
    return product(range(q), repeat=n)

def rank(a,p):
    a = [list(r) for r in a]
    k = 0
    for j in range(len(a[0])):
        h = next((i for i in range(k,len(a)) if a[i][j]%p),None)
        if h is None: continue
        a[h],a[k] = a[k],a[h]
        inv = pow(a[k][j],-1,p)
        a[k] = [x*inv%p for x in a[k]]
        for i in range(len(a)):
            if i!=k:
                a[i] = [(x-a[i][j]*y)%p for x,y in zip(a[i],a[k])]
        k += 1
    return k

def cube():
    sites=list(digits(3,3))
    A=[[int(sum(a!=b for a,b in zip(i,j))==1) for j in sites] for i in sites]
    assert all(sum(row)==6 for row in A)
    star=[0]+[i for i in range(27) if A[0][i]]
    armRows=[[A[i][j] for j in range(27) if j not in star] for i in star[1:]]
    assert rank(armRows,5)==6
    dims=[]
    for c in range(1,5):
        B=[[c*A[i][j]-2*(i==j) for j in range(27)] for i in range(27)]
        dims.append(27-rank(B,5))
    assert dims==[8,1,0,6]
    sums=Counter(sum(x)%5 for x in digits(5,6))
    assert len(set(sums.values()))==1
    # Number of correct decisions with a uniform prior on c. When S=0,
    # a tie is resolved in favour of one specified value of c.
    score=Q(sum(count*len({c*t%5 for c in range(1,5)}) for t,count in sums.items()),4*5**6)
    assert score==Q(17,20)
    print("Cube: fixed dimensions",dims,"fixed counts",[5**d for d in dims],
          "arm rank 6, three-frame success",score)

def scatter(x,k):
    v,h,a,b=x
    y,c=(h,a) if b else (a,h)
    out=(b,c) if v^k else (c,b)
    return (y,v)+out

states=list(digits(2,4))
def tick(world,k):
    tmp=[scatter(x,k) for x in world]
    return tuple(x[:2]+tmp[i-1][2:] for i,x in enumerate(tmp))

def worldcheck(k):
    assert len({scatter(x,k) for x in states})==16
    assert all(sum(x)==sum(scatter(x,k)) for x in states)
    counts=[]
    for length in (1,2,3,4):
        images=set()
        fixed=0
        for w in product(states,repeat=length):
            z=tick(w,k)
            fixed+=int(z==w)
            images.add(z)
        assert len(images)==16**length
        counts.append(fixed)
    assert counts==[[4,8,13,24],[5,7,11,19]][k]
    print("Rule",k,"fixed counts (length 1-4)",counts)

def traces(k):
    # On a 4-ring, all local frames through t=3 precede the first return.
    # Two adjacent sites through t=2 use the full four-site backward cone.
    one=Counter(); two=Counter(); wrap2=Counter(); wrap1=Counter()
    for w in product(states,repeat=4):
        l=[]; rr=[]
        for j in range(4):
            l.append(w[0]); rr.append(w[1])
            if j<3: w=tick(w,k)
        wrap2[tuple(zip(l,rr))]+=1
        wrap1[tuple(l)+(tick(w,k)[0],)]+=1
        one[tuple(l)]+=1
        two[tuple(zip(l[:3],rr[:3]))]+=1
    return one,two,wrap1,wrap2

def controls():
    for k in (0,1): worldcheck(k)
    x,y=traces(0),traces(1)
    assert x[0]==y[0]
    overlap=sum((x[1]&y[1]).values())
    assert Q(overlap,16**4)==Q(1,4)
    print("Uniform ring: 65536 starts per rule, identical one-site histories (3 updates), two-site TV (2 updates)",1-Q(overlap,16**4))
    for j in (2,3):
        tv=1-Q(sum((x[j]&y[j]).values()),16**4)
        print("4-ring with wraparound, observed sites",j-1,"updates",6-j,"TV",tv)
        if j==3: assert tv==Q(113,128)
    # Event at t-1,t,t+1,t+2 in the note. Also test the biased product law.
    # Count by Hamming weight of the entire initial row.
    for p in (Q(1,2),Q(1,3),Q(4,5)):
        for k in (0,1):
            # Take t=0 and read h_0 instead of v_{-1}. The required event only
            # uses the two input sites and two ticks. Right rail inputs at tick
            # 1 come from the left site at tick 0.
            good=Q(0); cond=[Q(0),Q(0)]
            for x0,x1 in product(states,repeat=2):
                m=sum(x0)+sum(x1)
                prob=p**m*(1-p)**(8-m)
                z0,z1=scatter(x0,k),scatter(x1,k)
                u=scatter(z1[:2]+z0[2:],k)
                cond[x0[1]]+=prob*z0[0]
                if x0[1]==1 and z0[0]==0 and x1[0]==0:
                    assert (1^x0[0]^u[0])==k
                    good+=prob
            assert good==p*(1-p)**3
            assert cond[1]/p-cond[0]/(1-p)==p
        print("p =",p,"visible witness probability",good,"memory contrast",p)

def sections(q):
    # Every permutation preserving cyclic adjacency is a rotation or reflection.
    # For each pair of possible first two rows, the columns are determined.
    rows={tuple((b+k*j)%q for j in range(q)) for k in (1,-1) for b in range(q)}
    count=nonaffine=0
    for r,s in product(rows,repeat=2):
        if any((b-a)%q not in {1,q-1} for a,b in zip(r,s)): continue
        t=tuple(tuple((a+i*(b-a))%q for a,b in zip(r,s)) for i in range(q))
        if not all(line in rows for line in t): continue
        count+=1
        nonaffine+=any((t[i][j]-t[i][0]-t[0][j]+t[0][0])%q
                       for i,j in digits(q,2))
    assert bool(nonaffine)==(q==4)
    if q!=4: assert count==(2 if q==2 else 4*q)
    return count,nonaffine

def selectors():
    print("q: (all two-input sections, nonaffine sections)")
    print({q:sections(q) for q in range(2,13)})
    def f(x):
        return (sum(x)+2*sum(a*b for i,a in enumerate(x) for b in x[:i]))%4
    assert f((0,)*6)==0 and f((1,0,0,0,0,0))==1 and f((1,1,0,0,0,0))==0
    checks=0
    for x in digits(4,5):
        for i in range(6):
            y=[f(x[:i]+(a,)+x[i:]) for a in range(4)]
            assert len(set(y))==4 and all((y[j]-y[j-1])%4 in (1,3) for j in range(4))
            checks+=1
    print("Four-symbol nonlinear control:",checks,"six-input contexts")
if __name__=="__main__":
    assert __debug__, "run without -O"
    cube()
    controls()
    selectors()

# Independently enumerate complete observation words up to the first return.
# This uses the inverse spatial convention (left-moving) with the pair
# ordered downstream first. TV distances are unchanged by that fixed relabeling.
def verify_return(L):
    records=[]
    for k in (0,1):
        single,pair=Counter(),Counter()
        for world in product(states,repeat=L):
            xs=list(world)
            a=b=0
            for t in range(L+1):
                code=lambda j: sum(e<<s for s,e in enumerate(xs[j]))
                a=16*a+code(0)
                if t<L: b=256*b+16*code(0)+code(1)
                if t==L: break
                ys=[]
                for v,h,u,w in xs:
                    keep,send=(h,u) if w else (u,h)
                    if k!=v: send,w=w,send
                    ys.append((keep,v,send,w))
                xs=[z[:2]+ys[(i+1)%L][2:] for i,z in enumerate(ys)]
            single[a]+=1
            pair[b]+=1
        records.append((single,pair))
    tvs=[1-Q(sum((x&y).values()),16**L) for x,y in zip(*records)]
    outgoing=Q(1,2) if L==2 else Q(1,4**(L-2))
    assert tvs==[Q(1,4**(L-1)),1-Q(1,2**(L-1))*(1-outgoing)]
    print("Return test",L,"one/two-site TV",*tvs)
if __name__=="__main__":
    for L in (2,3,4): verify_return(L)
    print("All checks passed")
