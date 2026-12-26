"""Independent checks for T9 and R0, exact integers and rational arithmetic.
Run in review with python3 -B tcrit.py
"""
from pathlib import Path
from hashlib import sha256
from itertools import product
from math import prod
from fractions import Fraction as Q
import json
import re

assert __debug__
root = Path("..")
def read(path):
    return (root/path).read_text()

def digest(path):
    return sha256((root/path).read_bytes()).hexdigest()

# Preservation extract. The original also inspected historical type
# printouts and author timing logs. Use the independent clean Lean driver
# for fresh declarations. All mathematical tests below are unchanged.
# F3 split checks. Specify only G, deriving H by elimination on the entire
# matrix before evaluating a single signed weight.
def transpose(mat):
    return tuple(zip(*mat))

def eye(n):
    return tuple(tuple(int(i==j) for j in range(n)) for i in range(n))

def dot(r,x):
    return sum(a*b for a,b in zip(r,x))

def mv(mat,x):
    return tuple(dot(r,x) % 3 for r in mat)

def dual(g):
    n = len(g)
    az = [list(r)+list(s) for r,s in zip(g,eye(n))]
    for i in range(n):
        pivot = next((j for j in range(i,n) if az[j][i] % 3),None)
        if pivot is None:
            return None
        az[pivot], az[i] = az[i], az[pivot]
        az[i] = [(x*az[i][i])%3 for x in az[i]]
        for j in range(n):
            if i!=j:
                az[j] = [(x-y*az[j][i])%3 for x,y in zip(az[j],az[i])]
    h = transpose(row[n:] for row in az)
    assert tuple(mv(g,r) for r in h)==eye(n)
    assert tuple(mv(transpose(h),r) for r in transpose(g))==eye(n)
    return h

def matrix(n, transform):
    return transpose(tuple(k%3 for k in transform(x)) for x in eye(n))

z = range(3)
pairs = list(product(z,repeat=2))
def ix(i,j):
    return 3*(i%3)+(j%3)

def raw_grid(g, marks, tables):
    """Exhaust all nonzero raw words. First output is a free pair."""
    h = dual(g)
    out = [0]*9
    choices = [[q for q,c in enumerate(t) if c] for t in tables]
    assert len(g) == len(tables) == 1+len(marks)
    for word in product(*choices):
        x = mv(g, [q//3 for q in word])
        y = mv(h, [q%3 for q in word])
        if all(m is None or (x,y)[m[0]][j]==m[1] for j,m in enumerate(marks,1)):
            out[ix(x[0],y[0])] += prod(t[q] for t,q in zip(tables,word))
    return out

def seed(t, triple):
    return [sum(t[ix(a,b)]*t[ix(a+i,b-j)]*(t[ix(a-i,b+j)] if triple else 1)
                for a,b in pairs) for i,j in pairs]

def contact(left,right,axis,k):
    if axis==0:
        return [sum(left[ix(i,t)]*right[ix(i+k,j-t)] for t in z) for i,j in pairs]
    return [sum(left[ix(t,j)]*right[ix(i-t,j+k)] for t in z) for i,j in pairs]

def g5(x,axis):
    a,b,c,d,e=x
    u,v=a-b,c-d
    retained, measured = (u,v-u) if axis==0 else (u+v,v)
    return retained,measured,-a-b,c+d+e,e

sample = [5,1,0,0,2,0,0,0,1]
point = [1]+[0]*8
signed = [1]*9
signed[7] = -2
assert (sum(sample),sum(point),sum(signed)) == (9,1,6)
g3 = matrix(3,lambda x:(x[0]-x[1],sum(x),x[2]))
seed_marks = [(0,0),(1,0)]
assert raw_grid(eye(1),[],[sample])==sample
for spot in range(9):
    w = [1]*9
    w[spot] = -2
    assert raw_grid(g3,seed_marks,[w]*3) == [0]*9
for axis in (0,1):
    g = matrix(5,lambda x:g5(x,axis))
    for offset in z:
        marks = [(axis,offset),None]+seed_marks
        grid = raw_grid(g,marks,[signed]*2+[sample]*3)
        expected = contact(seed(signed,False),seed(sample,True),axis,offset)
        assert grid == expected
        print("DT",axis,offset,grid)

# A zero-mass prefix with nonzero retained cells. Ordinary terminal Y
# tests see cancellation that would be lost by replacing the row by zero.
v = [2,0,0,0,2,0,0,-1,0]
g4 = matrix(4,lambda x:(x[0]-x[1],x[2]-x[3]-x[0]+x[1],-x[0]-x[1],-x[2]-x[3]))
zero = raw_grid(g4,[(0,1),None,None],[v]*4)
assert zero == contact(seed(v,False),seed(v,False),0,1)
columns = [sum(zero[j::3]) for j in z]
assert sum(zero)==0 and min(columns)<0<max(columns)
print("signed zero prefix",zero,"Y totals",columns,"denominator",sum(v)**4)

# 13-input global fibre. Prune only zero terms and independent linear
# constraints from the full G,H arrays. Do not replace any retained pair
# by its marginal when evaluating the sparse challenge.
def g13(x):
    a,b,c,d = [x[j]-x[j+1] for j in range(0,12,3)]
    return (x[12]-a-c,a+c,c,b-a,sum(x[0:3]),x[2],sum(x[3:6]),x[5],
            d-c,sum(x[6:9]),x[8],sum(x[9:12]),x[11])

g = matrix(13,g13)
h = dual(g)
def equation(rows,index,coeffs):
    return rows[index] == tuple(coeffs.get(k,0)%3 for k in range(13))
for start,k in zip((0,3,6,9),(4,6,9,11)):
    summands = {i:1 for i in range(start,start+3)}
    assert equation(g,k,summands) and equation(h,k+1,summands)
assert equation(h,1,{12:1,1:1,0:-1,4:1,3:-1})
assert equation(h,2,{1:-1,0:1,4:-1,3:1,7:1,6:-1,10:1,9:-1})

def nest(w,probe):
    blocks = [word for word in product([q for q,c in enumerate(w) if c],repeat=3)
              if sum(q//3 for q in word)%3==sum(q%3 for q in word)%3==0]
    result = [0]*9
    count = 0
    for groups in product(blocks,repeat=4):
        word = sum(groups,())
        x = [q//3 for q in word]+[0]
        y = [q%3 for q in word]+[0]
        if dot(g[3],x)%3 or dot(g[8],x)%3 or dot(h[2],y)%3:
            continue
        count += 1
        val = prod(w[q] for q in word)
        for q,cost in enumerate(probe):
            x[12],y[12]=divmod(q,3)
            result[ix(dot(g[0],x),dot(h[1],y))] += val*cost
    print("13",len(blocks)**4,"raw 12-input survivors before joins",count,
          "after joins",result,"denominator",sum(w)**12*sum(probe))
    return result

full = nest(sample,signed)
assert full==[333770625,333770625,331340625,331340625,333770625,333770625,333770625,-662681250,333770625]
assert sum(sample)**12*sum(signed)==1694577218886
assert nest(point,signed)==signed
triple = raw_grid(g3,seed_marks,[sample]*3)
xx = contact(triple,triple,0,0)
yy = contact(xx,xx,1,0)
assert triple == [135,0,0,0,0,30,0,30,0]
assert xx == [18225,0,0,0,900,0,0,0,900]
assert yy == [332150625,0,0,0,0,810000,0,810000,0]
print("13 prefix controls",triple,xx,yy)

# Illegal conjunction x2=x1 and y2=0. Represent each event by its 81-bit
# indicator and exhaust all G, all offsets, and skips.
words = list(product(pairs,repeat=2))
def mask(bits):
    return sum(1<<i for i,b in enumerate(bits) if b)
illegal = mask(x[0]==x[1] and y[1]==0 for x,y in words)
num = 0
for G in product(pairs,repeat=2):
    H = dual(G)
    if H is None:
        continue
    def tests(j):
        return [(1<<81)-1]+[mask(dot((G,H)[a][j],word[a])%3==t for word in words)
                            for a in (0,1) for t in z]
    for m,n in product(tests(0),tests(1)):
        num+=1
        assert m & n != illegal
assert num == 48*49
print("illegal conjunction excluded in",num,"matrix/mask pairs")

# R0. Solve the full linear equations on arbitrary 4x4 matrices with the
# unnormalised complements ||w||² I - w w^t. Rational row elimination is
# valid for this complex kernel as all equation coefficients are rational.
def rank(a):
    rows = [list(map(Q,r)) for r in a]
    k = 0
    for j in range(len(rows[0])):
        pivot = next((i for i in range(k,len(rows)) if rows[i][j]),None)
        if pivot is None:
            continue
        rows[pivot],rows[k]=rows[k],rows[pivot]
        for i in range(k+1,len(rows)):
            if rows[i][j]:
                t = rows[i][j]/rows[k][j]
                rows[i] = [x-t*y for x,y in zip(rows[i],rows[k])]
        k+=1
    return k

e = eye(4)
sup = (1,1,1,1)
p = (1,1,1,0)
q = (0,0,0,1)
def kron(x,y):
    return tuple(i*j for i in x for j in y)

for target in (p,q):
    rows = []
    for x,w in list(zip(e,e))+[(sup,target)]:
        for i in range(4):
            r = [dot(w,w)*j-w[i]*k for j,k in zip(e[i],w)]
            rows.append(kron(r,x))
    solution = [target[i]*e[i][j] for i,j in product(range(4),repeat=2)]
    assert all(dot(r,solution)==0 for r in rows)
    assert rank(rows)==15 and rank(rows[:16])==12
    print("R0",target,"constraint ranks without and with s",rank(rows[:16]),rank(rows))

# Work with the actual basis and ray forbidden probabilities, all answers.
def mul(x,y):
    return tuple(a*b for a,b in zip(x,y))

def runs(kraus):
    records = []
    for j,x in enumerate((*e,sup)):
        masses,loss = [],[]
        for ops,target in zip(kraus,(p,q)):
            w = x if j<4 else target
            out = [mul(k,x) for k in ops]
            mass = sum(Q(dot(v,v),dot(x,x)) for v in out)
            ok = sum(Q(dot(v,w)**2,dot(w,w)*dot(x,x)) for v in out)
            masses.append(mass)
            loss.append(mass-ok)
        assert sum(masses)==1 and min(loss)>=0
        records.append((masses,loss))
    return records,sum(sum(ls) for _,ls in records)/5

ideal,base = runs(([p],[q]))
dephased,bad = runs((e[:3],[q]))
assert [m for m,_ in ideal]==[m for m,_ in dephased]
assert ideal[-1][0]==[Q(3,4),Q(1,4)] and base==0
assert bad==Q(1,10) and dephased[-1][1]==[Q(1,2),0]
leak=Q(9,25)
approx,failure = runs(([(Q(4,5),)*3+(Q(3,5),)],[(Q(3,5),)*3+(Q(4,5),)]))
assert approx[-1][1]==[leak/4,3*leak/4] and failure==leak/5
print("R0 probabilities",ideal[-1],dephased[-1],approx[-1],"mean losses",base,bad,failure)
loan = [kron(k,b) for k in (p,q) for b in eye(2)]
assert [sum(t!=0 for t in op) for op in loan]==[3,3,1,1]
assert all(sum(t*t for t in col)==1 for col in transpose(loan))
for x,b in product((*e,sup),eye(2)):
    for y,k in enumerate((p,q)):
        v = kron(x,b)
        out = [mul(v,op) for op in loan[2*y:2*y+2]]
        assert tuple(sum(c) for c in transpose(out)) == kron(mul(x,k),b)
        assert sum(any(v) for v in out)<=1
plus = kron(sup,(1,1))
wrong = sum(Q((v[i]-v[i+1])**2,2*dot(plus,plus)) for op in loan
            for v in (mul(plus,op),) for i in range(0,8,2))
assert wrong==Q(1,2)
print("loan ranks and coherent loss",[sum(t!=0 for t in op) for op in loan],wrong)

def probability_row(table,power):
    scores = [sum(abs(x)**power for x in row) for row in table]
    return Q(scores[0],sum(scores))

source = [(1,0),(1,1)]
for power in (2,4):
    mixed = [(x+y,x-y) for x,y in source]
    tagged = [(x,x,y,-y) for x,y in source]
    rates = [probability_row(t,power) for t in (source,mixed,tagged)]
    assert rates == [Q(1,3), Q(1,3) if power==2 else Q(1,9), Q(1,3)]
    print("row fractions",power,rates)
assert Q((1-1)**2,6)==0 and Q(1**2+(-1)**2,6)==Q(1,3)
assert Q(sum(x!=0 for x in (0,1)),2)==Q(1,2)
assert Q(sum(x==y for x,y in product(range(2),repeat=2)),4)==Q(1,2)
for a,b,c,d,b1,c1 in product(range(2),repeat=6):
    initial = a*(1-d)
    assert initial<=a*(1-b)+b*(1-c)+c*(1-d)
    assert initial<=a*(1-b)+b1*(1-c)+c1*(1-d)+(b!=b1)+(c!=c1)
print("certainty-chain checks passed on all 64 truth rows including two substitutions")
