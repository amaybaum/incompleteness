import sys,json;sys.path.insert(0,'SEC');from leave import *
d=json.load(open(sys.argv[1]));wx,wy,o,pz,h=(d[k] for k in('wx','wy','o','pz','h'))
ph={tuple(c):v for c,v in d['phase']}
def phase(x,y): # endless extension: each side line continued outwards, corner quadrants chosen
    if (x,y) in ph: return ph[x,y]
    ix=0<=x<wx;iy=0<=y<wy
    if ix: return ph[x,-1 if y<0 else wy]
    if iy: return ph[-1 if x<0 else wx,y]
    return Q[x>=wx,y>=wy]
def ins(c): return 0<=c[0]<wx and 0<=c[1]<wy
med=set(map(tuple,d['medium']))
class M2(Med):
    def __init__(s):
        s.T=s.P=4;s.o=o;s.CR=(10**9,10**9,pz);s.c={};s.nc={}
        s.I=[{(x,y,z):int((x,y,z) in med) for x in range(wx) for y in range(wy) for z in range(pz)}]
        for t in range(4):
            I=s.I[-1];s.I.append({c:I[c]^(F[sum(s.val(add(c,e),t) for e in N6)] if (sum(c)+t+o)%2 else 0) for c in I})
    def val(s,c,t):
        if ins(c): return s.I[t][c[0],c[1],c[2]%pz]
        u=t if (sum(c)+t+o)%2==0 else t-1  # written at tick u; every wall/outer cell flips each time
        v=phase(c[0],c[1])^(c[2]&1)          # value at tick 0
        k=(u+ (1 if (sum(c)+o)%2 else 0))//2 # number of writes since tick 0
        return v^(k&1)
    def step(s,X,t):
        t%=4;dn={}
        for c in X:
            if (sum(c)+t+o)%2==0:
                g=1-2*s.v(c,t)
                for e in N6: q=add(c,e);dn[q]=dn.get(q,0)+g
        Y=set(X)
        for q,k in dn.items():
            if k:
                n=s.cnt(q,t)
                if F[n]!=F[n+k]: Y.symmetric_difference_update((q,))
        return Y
    def key(s,c,t): return (max(-3,min(wx+3,c[0])),max(-3,min(wy+3,c[1])),c[2]%4,t,(c[0]+c[1])%2)
    def v(s,c,t):
        k=(c[0],c[1],c[2]%4,t)
        if k not in s.c: s.c[k]=s.val(c,t)
        return s.c[k]
    def cnt(s,c,t):
        k=(c[0],c[1],c[2]%4,t)
        if k not in s.nc: s.nc[k]=sum(s.v(add(c,e),t) for e in N6)
        return s.nc[k]
def add(a,b): return tuple(x+y for x,y in zip(a,b))
import itertools
ok=[]
for q in itertools.product((0,1),repeat=4):
    Q=dict(zip([(False,False),(False,True),(True,False),(True,True)],q));m=M2()
    R=4;bad=sum(F[m.cnt((x,y,z),t)]==0 for x in range(-R,wx+R) for y in range(-R,wy+R) for z in range(4) for t in range(4) if not ins((x,y)) and (x+y+z+t+o)%2)
    print('corner quadrants',q,'wall/outer cells that fail to flip',bad)
    if not bad: ok.append(dict(Q))
if not ok: sys.exit('no full extension of this kind')
Q=ok[0];print('using',Q)
m=M2();print('medium returns after 4:',m.I[4]==m.I[0])
cont=[]
for c in d['contents']:
    c=set(map(tuple,c));cont.append({(x,y,z) for x in range(wx) for y in range(wy) for z in range(-2,h+2) if ((x,y,z) in c)!=m.val((x,y,z),0)})
E=[]
for i,D in enumerate(cont):
    L=[D]
    for t in range(8): L.append(m.step(L[-1],t))
    E.append(L);print('content',i,'returns after 4:',L[4]==L[0],'| cells unlike the medium at ticks 0-3:',[len(x) for x in L[:4]])
    # wall check with the content in place: outer cells never in the difference
    print('   differences outside the tube:',{c for x in L for c in x if not ins(c)})
Dt=[E[0][t]^E[1][t] for t in range(4)];U=sorted(set().union(*Dt));print('A/B differ at ticks 0-3:',[sorted(x) for x in Dt])
rest=box(set(U).union(*E[0][:4],*E[1][:4]));TM=int(sys.argv[2]) if len(sys.argv)>2 else 96
tot={}
for i in range(2):
    for q in U:
        for tf in range(4):
            X=E[i][tf]^{q};t=tf;res=None;wr=[];first=None;near=None
            while t<TM:
                X=m.step(X,t);t+=1;dam=X^E[i][t%4]
                w=dam&set(U)
                if w: wr.append(t)
                if len(dam)>800: break
                if t%4==0 and t>=8 and len(dam)<=80:
                    for k in (1,2,3,4,6):
                        r=escape(m,dam,t,rest,4*k)
                        if r: res=(t,4*k,r);break
                    if res: break
            # stays: periodic?
            verdict='LEAVES' if res else None
            if not res:
                if len(dam)>120: verdict=f'spreads ({len(dam)} cells at tick {t})'
                else:
                    Y=dam;X1=X;per=None
                    for k in range(1,60):
                        X1=m.step(X1,t+k-1)
                        if k%4==0 and X1^E[i][(t+k)%4]==Y: per=k;break
                    verdict=f'stays, period {per}, {len(dam)} cells' if per else f'open ({len(dam)} cells at tick {t})'
            tail='U right from tick %s'%( (wr[-1]+1) if wr else tf+1) if res else f'U wrong at {len([w for w in wr if w%4==0])} round ends, last {max([w for w in wr if w%4==0],default=None)}'
            k=(i,verdict if not verdict.startswith('spr') else 'spreads');tot[k]=tot.get(k,0)+1
            print('content',i,'cell',q,'tick',tf,'differs now' if q in Dt[tf] else 'equal now',':',verdict,res or '','|',tail,'|',[w for w in wr if w%4==0][:8])
print(tot)
# which part stays: near part (|z|<=12) after 200 ticks periodic?
print('--- flips that do not leave: changed cells near the store over ticks 200-296')
for i in range(2):
    for q in U:
        X=E[i][0]^{q};t=0;S=[]
        while t<296:
            X=m.step(X,t);t+=1
            if t>=200: S.append(frozenset(c for c in X^E[i][t%4] if -12<=c[2]<=12))
            X={c for c in X if -170<=c[2]<=170}
        per=next((p for p in range(4,49,4) if all(S[j]==S[j+p] for j in range(len(S)-p))),None)
        print((i,q),'nothing near' if not any(S) else f'stays near: {min(map(len,S))}-{max(map(len,S))} cells, repeats every {per}','| all changed at 296:',len(X^E[i][0]),end=' ; ')
    print()

