import sys,glob;sys.path.insert(0,'SEC');import tubelib as L,json,itertools
from tubelib import *
f3=json.load(open(glob.glob('SEC/long*_m3.json')[0]));f6=json.load(open(glob.glob('SEC/long*_m6.json')[0]))
assert all(f3[k]==f6[k] for k in('wx','wy','o','pz','phase','medium'))
def piece(c3,m): # cut the m=3 content at z=10, insert m-3 slabs z in [8,12)... (remove if negative)
    c3=set(map(tuple,c3));k=4*(m-3);cut=10
    if k<0: return {c for c in c3 if c[2]<12+k} | {(x,y,z+k) for x,y,z in c3 if z>=12}
    slab={(x,y,z) for x,y,z in c3 if 8<=z<12}
    out={c for c in c3 if c[2]<12}
    for j in range(1,m-3+1): out|={(x,y,z+4*j) for x,y,z in slab}
    return out|{(x,y,z+k) for x,y,z in c3 if z>=12}
for i in (0,1): print('content',i,'m=6 file = m=3 file with 3 slabs of 4 layers inserted:',piece(f3['contents'][i],6)==set(map(tuple,f6['contents'][i])),'; m=3 self:',piece(f3['contents'][i],3)==set(map(tuple,f3['contents'][i])))
good=[]
for q in itertools.product((0,1),repeat=4):
    L.Q=dict(zip([(False,False),(False,True),(True,False),(True,True)],q));M=M2();R=4
    if not sum(F[M.cnt((x,y,z),t)]==0 for x in range(-R,wx+R) for y in range(-R,wy+R) for z in range(4) for t in range(4) if not ins((x,y)) and (x+y+z+t+o)%2): good.append(q)
print('corner phases (--,-+,+-,++) for which every outer cell always flips:',good)
def returns(m,q):
    L.Q=dict(zip([(False,False),(False,True),(True,False),(True,True)],q));M=M2();r=[]
    for i in (0,1):
        c=piece(f3['contents'][i],m);X={(x,y,z) for x in range(wx) for y in range(wy) for z in range(6+4*m) if ((x,y,z) in c)!=M.val((x,y,z),0)};Y=X;o=0
        for t in range(4): Y=M.step(Y,t);o+=sum(not ins(p) for p in Y)
        r.append(Y==X and o==0)
    return all(r)
good=[q for q in good if returns(3,q)];print('... and both contents return with no difference outside the tube:',good)
if not good: sys.exit()
def run(m,q,ends=True,verbose=True):
    L.Q=dict(zip([(False,False),(False,True),(True,False),(True,True)],q));M=M2();h=6+4*m
    E=[]
    for i in (0,1):
        c=piece(f3['contents'][i],m) if m not in(6,) else set(map(tuple,f6['contents'][i]))
        X={(x,y,z) for x in range(wx) for y in range(wy) for z in range(h) if ((x,y,z) in c)!=M.val((x,y,z),0)};l=[X]
        for t in range(4): l.append(M.step(l[-1],t))
        E.append(l)
    ret=[l[4]==l[0] for l in E];out=[c for l in E for x in l for c in x if not ins(c)];Dt=[E[0][t]^E[1][t] for t in range(4)];U=set().union(*Dt)
    st={(1,0,z) for z in range(6,4*m+3,2)};en=U-st
    print(f'm={m} corners {q}: medium returns {M.I[4]==M.I[0]}, contents {ret}, differences outside tube {len(out)}, zone {box(E[0][0]|E[1][0])}, |A^B| per tick {[len(x) for x in Dt]}, middle {len(U&st)}, others {len(en)}, same set each tick {all(x==U for x in Dt)}')
    rest=box(U.union(*E[0],*E[1]));res={};slow=0;groupsets=set()
    for i in (0,1):
        for c in sorted(U if ends else st):
            for tf in range(4):
                X=E[i][tf]^{c};t=tf;H={t:{c}};r=None;lw=0
                TM=4*m+70
                while t<TM:
                    X=M.step(X,t);t+=1;d=X^E[i][t%4];H[t]=d
                    if d&U: lw=t
                    if len(d)>400: break
                    if t%4==0 and t>=8 and len(d)<=60:
                        r=escape(M,d,t,rest,4)
                        if r: break
                cuts=None
                if r and c in st:
                    slow=max(slow,lw);T1=t;top=4*m+2
                    # layers: up-cut z,z+1 with dam(z,t)=dam(z-4,t-4); all later damage leaves beyond both ends
                    lay={}
                    for u,dd_ in H.items():
                        for p in dd_: lay.setdefault((p[2],u),set()).add(p[:2])
                    g=lambda z,u:lay.get((z,u),set())
                    okz=lambda z,s:all(g(z,u)==g(z-4*s,u-4) for u in range(0,T1+9) if u<=T1) 
                    per=lambda z:all({p[:2] for p in E[j][v] if p[2]==z}=={p[:2] for p in E[j][v] if p[2]==z-4} for j in (0,1) for v in range(4))
                    up=[z for z in range(c[2]+5,top) if per(z) and per(z+1) and okz(z,1) and okz(z+1,1)]
                    dn=[z for z in range(9,c[2]-4) if per(z+4) and per(z+3) and okz(z,-1) and okz(z-1,-1)]
                    groupsets.add((i,tuple(sorted((n,v) for n,v in r))));cuts=(up,dn)
                    # every final group above goes up, below goes down
                    gs=groups(H[T1]);lib=all((box(Y)[2][0]>rest[2][1]) or (box(Y)[2][1]<rest[2][0]) for Y in gs)
                    if not lib: print('  group beside the piece',i,c,tf,r)
                res[i,c,tf]=(r,lw,t,cuts)
    sg=[k for k in res if k[1] in st]
    if not any(res[k][0] for k in sg): print('  no middle flip leaves');return
    print('  middle flips that leave:',sum(bool(res[k][0]) for k in sg),'of',len(sg),'; last tick with a wrong differing cell:',slow,'; escape shown by tick',max(res[k][2] for k in sg if res[k][0]))
    if verbose: print('  final groups (cells, shift per 4 ticks):',sorted(groupsets))
    if ends:
        pr={c:[sum(bool(res[i,c,t][0]) for t in range(4)) for i in (0,1)] for c in sorted(en)};print('  other cells, flips that leave (of 4) in contents 0,1:',{c:v for c,v in pr.items() if any(v)},'; protected in both:',[c for c,v in pr.items() if v==[4,4]],'; the remaining',sum(not any(v) for v in pr.values()),'never leave within',4*m+70,'ticks')
    a=[z for (x,y,z) in st if all(res[i,(x,y,z),t][3] and res[i,(x,y,z),t][3][0] for i in (0,1) for t in range(4))];b=[z for (x,y,z) in st if all(res[i,(x,y,z),t][3] and res[i,(x,y,z),t][3][1] for i in (0,1) for t in range(4))]
    print('  flips with an up-cut: z =',sorted(a),' with a down-cut: z =',sorted(b),flush=True)
q=good[0]
def ex(m):
    L.Q=dict(zip([(False,False),(False,True),(True,False),(True,True)],q));M=M2();E=[]
    for i in (0,1):
        c=piece(f3['contents'][i],m);l=[{(x,y,z) for x in range(wx) for y in range(wy) for z in range(6+4*m) if ((x,y,z) in c)!=M.val((x,y,z),0)}]
        for t in range(4): l.append(M.step(l[-1],t))
        E.append(l)
    U=set().union(*[E[0][t]^E[1][t] for t in range(4)]);st={(1,0,z) for z in range(6,4*m+3,2)}
    o=[]
    for i in (0,1):
        for t0 in range(4):
            X=(E[i][t0]&st)|(E[1-i][t0]-st);r=[]
            for t in range(t0,64+4*m):
                X=M.step(X,t)
                if t+1 in (8,40+4*m,64+4*m): r.append((t+1,'wrong against own',len((X^E[i][0])&st),'against other',len((X^E[1-i][0])&st),'changed cells against other',len(X^E[1-i][0])))
            o.append((i,t0,r))
    return sorted(U-st),o
a,_=ex(3);b,o6=ex(6);print('the 18 end cells the same for m=3 and 6 (upper ones 12 higher):',{(x,y,z+(12 if z>10 else 0)) for x,y,z in a}==set(b),a)
for r in ex(3)[1]: print('  exchange m=3',r)
for m in (2,5,6,7,8): run(m,q,False,False)
