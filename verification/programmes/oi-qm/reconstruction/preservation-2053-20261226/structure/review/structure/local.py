"""Direct computation on primitive variables of the 2-layer N1 map.
Finite-support runs supply full-lattice completions. Cylinder arguments are separate.
"""
from itertools import product
from collections import Counter, defaultdict
from fractions import Fraction as F

B=(0,1)
def dice(k): return product(B, repeat=k)
def pulse(n): return int(1 < n < 5)
O=(0,0,0)
I=(1,0,0)
J=(0,1,0)
K=(0,0,1)
R=(1,1,0)
P=(2,0,0)
S=(2,1,0)
def near(p):
    x,y,z=p
    for s in (-1,1):
        yield (x+s,y,z)
        yield (x,y+s,z)
        yield (x,y,z+s)
def nxt(lag,now):
    n=Counter(q for p in now for q in near(p))
    return lag.symmetric_difference({p for p in n if pulse(n[p])})

def trial(a,b,c,d):
    # First record, first payload, second record, second payload.
    h={6:{p for p,t in [(R,a),(P,b)] if t},7:{p for p,t in [(R,c),(P,d)] if t}}
    for i in range(8,13):
        h[i]=nxt(h[i-2],h[i-1])
    for i in range(5,-2,-1):
        h[i]=nxt(h[i+2],h[i+1])
    # Confirm each full unforced evolution directly from its -1,0 start.
    for i in range(1,13):
        assert h[i]==nxt(h[i-2],h[i-1])
    assert all(h[i].issubset({I,R,P,S}) for i in h)
    assert (I in h[9],I in h[10])==(a*b,c*d)
    assert (R in h[11],P in h[11],R in h[12],P in h[12])==(c,d,a,b)
    assert (I in h[8],S in h[8])==(c*d,c*d)
    assert (R in h[9],P in h[9])==(c*(1-d),d*(1-c))
    assert O not in h[3]
    return h
print("Unforced finite-support trials. Each group in order O I R P S")
print("a b c d |", *[str(i).center(5) for i in range(-1,13)])
for w in dice(4):
    h=trial(*w)
    print(*w,'|',*[''.join(str(int(p in h[i])) for p in (O,I,R,P,S)) for i in range(-1,13)])

# Explicit support at one staggered cut. The 5 non-R entries at t+2 are
# independently fair given t+1 and R[t], using the 5 independent lag bits.
# The opposite lane occupies the complementary colour, even on overlapping layers.
tally=defaultdict(Counter)
for bits in dice(12):
    r=bits[0]
    v=bits[1:7]  # six R neighbours, beginning with I
    q=v[0]
    u=bits[7:11] # non R, non P I neighbours
    m=bits[11]   # P
    incoming=r ^ pulse(sum(v))
    z=[q ^ pulse(incoming + sum(u) + j) for j in B]
    flags=dict(all=True,blank=(q==0),quiet=(not any(u+v)))
    for label,cond in flags.items():
        if not cond: continue
        n=tally[label,r]
        n["n"]+=1
        n["id"]+=z==[0,1]
        n["live"]+=z==[0,1] and m==1 and not q
        n["negative"]+=z==[1,0]
        n["high"]+=z[m]
        n["incoming"]+=incoming
        n["sensitive"]+=z[0]!=z[1]
        n["input_R_sensitive"]+=z[m]!=(q ^ pulse((1-incoming) + sum(u) + m))
print("Lane raw counts amongst 2048 cut words per record")
for key,n in tally.items():
    print(*key,dict(n))
print("Joint conditional probabilities for U,V of the two R bits (NOT origin labels)")
for label in ("all","blank","quiet"):
    print(label,'rate', F(tally[label,0]["n"],2048)**2)
    for event in ("id","live","negative","sensitive","high","input_R_sensitive"):
        p=[F(tally[label,i][event],tally[label,i]["n"]) for i in B]
        q=[x*y for x in p for y in p]
        U=(q[0]+q[3])/2
        V=(q[1]+q[2])/2
        print(event,'single',*p,'pair 00 01 10 11',*q,'U',U,'V',V,'gap',U-V)
        if event in ('live','id'):
            print('joint per unfiltered R pair',*(v * F(tally[label,0]["n"],2048)**2 for v in q))
assert all(tally["all",r]["id"]==320 and tally["all",r]["input_R_sensitive"]==640 for r in B)
assert [tally["blank",r]["id"] for r in B]==[106,214]
assert [tally["quiet",r]["live"] for r in B]==[0,1]
assert [tally["all",r]["live"] for r in B]==[53,107]

# Archived patterns. Independent fair 0 and 1 layers, inverse map fixes I[-1].
I2=(2,0,0)
J2=(0,2,0)
K2=(0,0,2)
def opp(p): return tuple(-x for x in p)
def add(p,q): return tuple(x+y for x,y in zip(p,q))
units=(I,J,K)
diag={add(p,q) for p in near(O) for q in near(O) if p!=q and p!=opp(q)}
assert len(diag)==12
def partial_law(earlier,later,p):
    return earlier[p] ^ pulse(sum(later[q] for q in near(p)))
print("Archive in [0],[1] coordinates")
for u,v in dice(2):
    d0={opp(e):1 for e in units}
    d0.update({I:u,J:1,K:0,P:1})
    d0.update({p:0 for p in near(I) if p not in [O,P]})
    d1={p:0 for p in near(O)}
    d1.update({I2:1,J2:0,K2:0})
    d1.update({p:int(sum(p)==-2) for p in diag})
    assert len(d0)==11 and len(d1)==21
    keep=[o for o in B if partial_law(d1,d0|{O:o},I)==v]
    assert keep==[v]
    d0[O]=keep[0]
    cert=Counter((sum(p)+k)%2 for k,l in enumerate((d0,d1)) for p in l)
    assert cert=={0:12,1:21}
    out=Counter()
    for f,g,h,j in dice(4):
        middle=d1|{O:f,opp(I2):g,opp(J2):h,opp(K2):j}
        l2={p:partial_law(d0,middle,p) for p in near(O)}
        x=partial_law(d0,middle,O)
        y=partial_law(middle,l2,O)
        out[x,y]+=1
        assert (x,y)==(v,u)
    print("uv",u,v,"O[0]",keep,"I[1]",d1[I],"exponents",dict(cert),"out",dict(out))
print("Total archive", F(4,2**33), "outside",1-F(4,2**33))
