# (1) four rows + dephasing: which row breaks; (2) ordinary rule: ONE cell (r,r,0), r=1, beside two definite cells, all reachable tables
import itertools
exec(open('eight.py').read().split("def terms")[0])
rows={'XI':'XI','IX':'XX','PI':'PP','IP':'IP'}
for cell,keep in ((0,'P'),(0,'X'),(1,'P'),(1,'X')):
    print('CNOT, then cell',cell+1,'keeps only',keep,'-> broken rows',[r for r in rows if r[cell] not in ('I',keep)])
L='IXPY'; K=[''.join(t) for t in itertools.product(L,repeat=3)]; pos={k:i for i,k in enumerate(K)}
acts=[]
for w in ['T1','T2','T3']+['C%d%d'%(i,j) for i in(1,2,3) for j in (1,2,3) if i!=j]: acts.append([pos[act(w,k,())[0]] for k in K])   # ordinary: all signs +
Q=[[(pos[''.join(q[i] if m>>i&1 else 'I' for i in range(3))],m) for m in range(8)] for q in itertools.product('XPY',repeat=3)]
sg=[[(-1)**bin(m&f).count('1') for m in range(8)] for f in range(8)]
def least(s): return min(sum(s[c]*sg[f][m] for c,m in q) for q in Q for f in range(8))
def cell(x,p,y): return dict(zip(L,(1,x,p,y)))
def tab(a,b,c): return tuple(a[k[0]]*b[k[1]]*c[k[2]] for k in K)
D=[cell(*(s if i==j else 0 for i in range(3))) for j in range(3) for s in (1,-1)]
def run(st):
    seen=set(st); st=list(st); lo=9
    for s in st:
        lo=min(lo,least(s))
        for A in acts:
            t=tuple(s[c] for c in A)
            if t not in seen: seen.add(t); st.append(t)
    return len(seen),lo
print('one cell (1,1,0) + two definite cells: tables, 8 x least chance:',run([tab(cell(1,1,0),a,b) for a in D for b in D]))
print('control, two cells (1,1,0) + one definite cell:',run([tab(cell(1,1,0),cell(1,1,0),a) for a in D]))
