"""Independent exact review controls. Run via ../meter.py from review/."""
from fractions import Fraction as Q
from itertools import product
from collections import Counter

bits = (0, 1)
sgn = (-1, 1)
pairs = tuple(product(sgn, repeat=2))

def policies(n):
    if n == 0:
        return [None]
    sub = policies(n-1)
    return [None] + list(product(bits, sub, sub))

def play(policy, b, invert, mode):
    rec = []
    while policy is not None:
        a = policy[0]
        if not rec:
            o = b ^ (a and invert)
        elif mode == "sticky":
            o = rec[0][1]
        else:  # consumed, or clock strictly positive
            o = 0
        rec.append((a, o))
        policy = policy[1+o]
    return tuple(rec)

def window(policy, tape, k):
    rec = []
    for _ in range(k):
        if policy is None:
            tape = tape[:-1]
        else:
            a = policy[0]
            o = tape[0]^a
            rec.append((a,o))
            tape = tape[1:]
            policy = policy[1+o]
    return rec, tape

def tape_run(policy, tape, j):
    rec = []
    while policy is not None:
        a = policy[0]
        o = tape[len(rec)]^a
        rec.append((a,o))
        policy = policy[1+o]
    return rec, tape[len(rec):len(rec)+j]

ps = policies(3)
for p in ps:
    for mode in ["consume", "sticky"]:
        assert Counter(play(p,b,False,mode) for b in bits) == Counter(play(p,b,True,mode) for b in bits)
    for tape in product(bits,repeat=5):
        assert window(p,tape,3) == tape_run(p,tape,2)
assert not {(b,b) for b in bits} & {(b,1-b) for b in bits}
assert not any(a != b and b != c and c != a for a,b,c in product(bits,repeat=3))
ret = [sum(x and (y if d else True) for x,y in product(bits,repeat=2)) for d in bits]
flip = [sum(x and (x^d) for x in bits) for d in bits]
assert ret == [2,1] and flip == [1,0]
print("Adaptive policies",len(ps),"tape/stop checks",len(ps)*32,"return counts /4",ret,"flip counts /2",flip)

def stats(rows):
    # Rows use unconditional weights, including every failed trial.
    z = [0]*7
    for s,t,a,b,w in rows:
        assert w >= 0
        for i,u in enumerate([1,s*a,t*b,int(a!=s and b!=t),s*t*a,s*t*b,s*t*a*b]):
            z[i] += u*w
    n,x,y,e,l,r,j = z
    assert n==1 and x+y+4*e == 1+j
    return tuple(z[1:])

def equally(rows):
    return stats([(*r,Q(1,len(rows))) for r in rows])

blocked = equally([(s,t,s,-1) for s,t in pairs])
copied = equally([(s,t,s,t) for s,t in pairs])
half = equally([(s,t,z,z) for s,t in pairs for z in (s,t)])
assert blocked==(1,0,0,0,0,0) and copied==(1,1,0,0,0,1) and half==(Q(1,2),Q(1,2),0,0,0,0)
raw, joint = [], []
for (s,t), i,j in product(pairs,range(5),range(5)):
    x = t if i==4 else s
    y = s if i>=3 else t
    z = x if j<3 else y
    raw.append((s,t,x,y))
    joint.append((s,t,z,z))
H = (Q(4,5),Q(3,5))
J = H[::-1]
assert equally(raw)==H+(Q(1,10),0,0,Q(4,5))
assert equally(joint)==(Q(16,25),Q(9,25),0,0,0,0)
print("100 rows, reference and common counts [S,T,double error,STX,STY,STXY]")
for rows in (raw,joint):
    print([int(100*v) for v in equally(rows)])

def signlaw(m,z):
    return Q(1+z*m,2)

def caps(P):
    def rx(P):
        return min([Q(1)] + [Q(1-a,b) for a,b in P if b])
    return rx(P),rx([(b,a) for a,b in P])

def check(P,t,u,v):
    # Conditional-independent encodings. Sum over both row signs, selector and reports.
    rx,ry = caps(P)
    h,g = t+(1-t)*ry, 1-t+t*rx
    assert 0<=u<=h and 0<=v<=g
    c,d = Q(u,h) if h else 0, Q(v,g) if g else 0
    for a,b in P:
        mids, final = [], []
        for (s,w),(x,y) in product(pairs,repeat=2):
            z = Q(1,4)*signlaw(a*s+rx*b*w,x)*signlaw(ry*a*s+b*w,y)
            mids.append((s,w,x,y,z))
            for l,p in ((x,t),(y,1-t)):
                for A,B in pairs:
                    final.append((s,w,A,B,z*p*signlaw(c*l,A)*signlaw(d*l,B)))
        score = stats(mids)
        assert score[:2]==(a,b) and score[3:5]==(0,0)
        assert stats(final)==(a*u,b*v,Q(1-a*u-b*v,4),0,0,0)
        # Best arbitrary sign prediction on both reference bits by the conditional sign of the target.
        for i,bound in enumerate((a,b)):
            assert sum(abs(sum(m[i]*m[4] for m in mids if m[2:4]==p)) for p in pairs)==bound

assert caps([H])==(Q(1,3),Q(1,2)) and caps([J])==(Q(1,2),Q(1,3))
assert caps([H,J])==(Q(1,3),)*2
check([H],Q(3,5),*H)
check([J],Q(3,4),*H)
for t in (0,Q(1,2),Q(7,10),1):
    check([H,J],t,t+(1-t)*Q(1,3),1-t+t*Q(1,3))
    check([(0,0),(1,0),(0,1),(Q(1,2),Q(1,2))],t,1,1)
    check([(1,1),(0,0),(0,1),(1,0)],t,t,1-t)
    check([(1,Q(1,2))],t,t+(1-t)*Q(1,2),1-t)
check([],1,1,1)
a,b=H
assert b*(a+b)-(1+b-a)==Q(1,25)
print("Single, swapped, empty, line, square and one-sided menus verified. Swapped gap",b*(a+b)-(1+b-a))
for p,m in product((H,J),repeat=2):
    a,b=p
    u,v=m
    rows=[]
    for (s,t),(r,q),z in product(pairs,pairs,sgn):
        rows.append((s,t,r*z,q*z,Q(1,16)*signlaw(a*u*r*s+b*v*q*t,z)))
    predicted=[(s,t,A,B,Q(1+A*a*u*s+B*b*v*t,16)) for (s,t),(A,B) in product(pairs,repeat=2)]
    for s,t,A,B,w in predicted:
        assert sum(j[4] for j in rows if j[:4]==(s,t,A,B))==w
    assert stats(rows)==(a*u,b*v,Q(1-a*u-b*v,4),0,0,0)
    assert (a-u)**2+(b-v)**2==8*stats(rows)[2]
print("Richer one-address law agrees rowwise with the positive trial. Swapped contact e",Q(1-2*H[0]*H[1],4))
adverse=[(s,t,s,-1 if s==t==1 else t) for s,t in pairs]
assert not any(A==B==1 for s,t,A,B in adverse)
assert equally(adverse)==(1,Q(1,2),0,0,-Q(1,2),Q(1,2))
print("Mismatched singles despite zero coincidence contrast",*[str(z) for z in equally(adverse)])
a,b=H
costs=[(1-((a+b)**n+abs(a-b)**n)/2)/2**n for n in (1,2,3)]
assert costs==[Q(1,10),0,-Q(47,1000)]
print("Registered signed deficits in units of 2^-n",*[str(z) for z in costs])
