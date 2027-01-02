# the eight tests with symbolic signs; survivors; check of words of the reduction V_n -> V_(n-2)
import itertools
N='IXPY'
bits={'I':(0,0),'X':(1,0),'P':(0,1),'Y':(1,1)}; inv={v:k for k,v in bits.items()}
ex={'II':'II','XI':'XI','IX':'XX','XX':'IX','IP':'IP','PI':'PP','PP':'PI','XP':'XP','YI':'YP','YP':'YI','IY':'XY','XY':'IY','PX':'YY','YY':'PX','YX':'PY','PY':'YX'}
sg={'YI':'a','YP':'a','IY':'b','XY':'b','PX':'u','YY':'u','YX':'v','PY':'v'}
def act(w,q,s):
    q=list(q); s=set(s)
    if w[0]=='T':
        i=int(w[1])-1
        if q[i]=='Y': s^={'e'}
        q[i]={'X':'P','P':'X'}.get(q[i],q[i])
    else:
        i,j=int(w[1])-1,int(w[2])-1; k=q[i]+q[j]
        if k in sg: s^={sg[k]}
        q[i],q[j]=ex[k]
    return ''.join(q),frozenset(s)
def terms(words_heis,ask,start):
    out=[]
    for m in itertools.product((0,1),repeat=len(ask)):
        q=''.join(c if e else 'I' for c,e in zip(ask,m)); q0=q; s=frozenset()
        for w in words_heis: q,s=act(w,q,s)
        if all(c=='I' or c==t for c,t in zip(q,start)): out.append((q0,''.join(sorted(s))))
    return out
def chance(t,val,ans):
    z=0
    for q,s in t:
        x=1
        for c in s: x*=val[c]
        for c,g in zip(q,ans):
            if c!='I': x*=g
        z+=x
    return z
T=[(['C12','T1','C12'],'YXX','YYX'),(['C23','C13','C12'],'PPX','PXX'),(['C21','T1','C12'],'YYX','PYX'),(['C12','C13','C12'],'PXX','PXP')]
left=[]
kill={}
for v in itertools.product((1,-1),repeat=5):
    val=dict(zip('eabuv',v)); bad=[]
    for n,(w,l,k) in enumerate(T):
        t=terms(w,l,k)
        for ans in itertools.product((1,-1),repeat=3):
            c=chance(t,val,ans)
            if c<0: bad.append((n+1,ans,c))
    if bad: kill[v]=bad[0]
    else: left.append(val)
print('order of acts in time = reversed list')
for n,(w,l,k) in enumerate(T): print(n+1,'time order',' '.join(reversed(w)),'start',k,'ask',l,'nonzero products',terms(w,l,k))
print('left:',left)
for v,b in kill.items(): print(dict(zip('eabuv',v)),b)
# all words of length <=4 on two cells: which sign patterns survive (both directions)
def two():
    ok=[]
    for v in itertools.product((1,-1),repeat=5):
        val=dict(zip('eabuv',v)); good=True
        for n in range(1,5):
            for w in itertools.product(['C12','C21','T1','T2'],repeat=n):
                for l in itertools.product('XPY',repeat=2):
                    for k in itertools.product('XPY',repeat=2):
                        t=terms(w,''.join(l),''.join(k))
                        if len(t)>1 and min(chance(t,val,a) for a in itertools.product((1,-1),repeat=2))<0: good=False;break
                    if not good:break
                if not good:break
            if not good:break
        if good: ok.append(v)
    return ok
print('two alike cells, (e,a,b,u,v):',two())
# reduction: word in time order C12 C23 T1 C12 T1 C13 : questions after it -> questions before
W=['C12','C23','T1','C12','T1','C13']
def back(q):
    s=frozenset()
    for w in reversed(W): q,s=act(w,q,s)
    return q
for q in ('IXI','IIX','XII','YII','PII'): print('after',q,'= before',back(q))
