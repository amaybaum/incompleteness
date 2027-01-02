"""SX recheck: world W's own program. Can XX, YY, ZZ be got from three different commands?"""
import sys; sys.path.insert(0,sys.argv[1]); import world as w
from collections import Counter
where={k:[b for b,B in enumerate(w.BASES) if all(t[k][k] for t in B)] for k in range(3)}
print('commands that show XX, YY, ZZ:',where)
only={k:next(b for b in where[k] if not all(b in where[j] for j in range(3))) for k in range(3)}
full=next(b for b in range(6) if all(b in where[k] for k in range(3)))
def ask(C0,b,digit):
    C=dict(C0); u=[digit]
    def pick(x,k):
        r=u[0]; v=0
        while r>=k[v]: r-=k[v]; v+=1
        return v
    w.comparison(C,0,b,pick); return C[0][1]                # relation left behind
cnt=Counter(); one=Counter(); alone=Counter()
for a in w.L[:6]:
    for c in w.L[:6]:
        C={0:('d',a),1:('d',c)}
        for d in range(100):
            r=[ask(C,only[k],d)[k][k] for k in range(3)]; cnt[r[0]*r[1]*r[2]]+=1
            R=ask(C,full,d); one[R[0][0]*R[1][1]*R[2][2]]+=1
            for k in range(3): alone[k]+=r[k]-a[k]*c[k]/25
print('three separate commands, same digit: product',dict(cnt),'; one command:',dict(one),'; averages agree with the product of singles:',all(abs(x)<1e-9 for x in alone.values()))
