"""CX: sorting by a like partner (exact), and flips of C2's table (entries copied as data)."""
from fractions import Fraction as F
from itertools import combinations, product
def det(M):
    M=[list(r) for r in M]; n=len(M); d=F(1)
    for i in range(n):
        p=next((r for r in range(i,n) if M[r][i]),None)
        if p is None: return F(0)
        if p!=i: M[i],M[p]=M[p],M[i]; d=-d
        d*=M[i][i]
        for r in range(i+1,n):
            f=M[r][i]/M[i][i]; M[r]=[x-f*y for x,y in zip(M[r],M[i])]
    return d
def corners(faces,w):
    "corner points of {u : f.u >= 0 and f.(w-u) >= 0 for all faces f}"
    n=len(w); H=[(f,F(0)) for f in faces]+[([-x for x in f],-sum(a*b for a,b in zip(f,w))) for f in faces]; out=set()
    for s in combinations(H,n):
        M=[h[0] for h in s]; D=det(M)
        if not D: continue
        u=tuple(det([[h[0][k] if k!=i else h[1] for k in range(n)] for h in s])/D for i in range(n))
        if all(sum(a*b for a,b in zip(f,u))>=c for f,c in H): out.add(u)
    return out
V=lambda *l:[[F(x) for x in v] for v in l]
sq_s=V((1,1,1),(1,1,-1),(1,-1,1),(1,-1,-1))           # corners of the square
sq_f=V((1,1,0),(1,-1,0),(1,0,1),(1,0,-1))             # its sides = the sharp questions
print("A. CAN A LIKE PARTNER SORT A BODY INTO EVERY PART OF ITS SPREAD? (number of corners of the set of parts of w, against that of all yes/no questions)")
print("   square: all questions have",len(corners(sq_s,[F(1),F(0),F(0)])),"corners; parts of w, by averages (x,z):",{f"({a},{b})":len(corners(sq_f,[F(1),a,b])) for a,b in ((F(0),F(0)),(F(1,2),F(0)),(F(1,2),F(1,2)),(F(1,2),F(1,3)),(F(1,100),F(0)))})
oc_s=[[F(1)]+[F(s) if i==k else F(0) for i in range(3)] for k in range(3) for s in (1,-1)]; cu=[[F(1),F(a),F(b),F(c)] for a,b,c in product((1,-1),repeat=3)]
print("   octahedron (reciprocal matter with half-known start; ledger): all questions",len(corners(oc_s,[F(1),F(0),F(0),F(0)])),"corners; parts of w:",{str(w):len(corners(cu,[F(1)]+[F(x) for x in v])) for w,v in (('fair',(0,0,0)),('(1/2,0,0)',(F(1,2),0,0)),('(1/2,1/4,1/8)',(F(1,2),F(1,4),F(1,8))))})
bit=V((1,0),(0,1)); print("   bit: questions",len(corners(bit,[F(1),F(1)])),"; parts of (1/3,2/3):",len(corners(bit,[F(1,3),F(2,3)])))
print("B. THE TABLE")
order='LKBFCGOSN'
W={'ordinary bits':'nynnyynyy','reciprocal matter':'yyynyynyy','world Z':'yyynnnnny','boxes, S = 4':'yynnnnnny','world O':'?y?nyyy??','ledger':'yyynyyyyy','Even world':'yyyyynnyy','fresh links':'yyyyynnyy','world T (and W_t)':'yyyyynyyy','all single-question links':'yyyynnnyy','balls of other dimension':'yyyynnnyy','shared coin':'?y?nyyny?','real quantum theory':'yyyn?yyyn','label couples (S = 4)':'yyyyyyynn','quantum label couples':'yyyyyyyyn','couples with hidden partner':'yyyyyyyyn'}
def small(W,order=order):
    f=[]; no=[{c for c,x in zip(order,r) if x=='n'} for r in W.values()]
    for k in range(1,len(order)+1):
        for s in combinations(order,k):
            if all(set(s)&n for n in no) and not any(set(g)<=set(s) for g in f): f.append(s)
    return [''.join(s) for s in f]
print("   as given:",small(W))
chg={}
for w,r in W.items():
    for i,c in enumerate(order):
        for v in 'yn?':
            if v==r[i] or (v=='?' and r[i]=='y') or (v=='y' and r[i]=='?'): continue
            q=dict(W); q[w]=r[:i]+v+r[i+1:]; s=small(q)
            if s!=['FGN']: chg.setdefault(w,[]).append((c,r[i]+'->'+v,s))
print("   single changes of an entry that spoil 'only FGN':")
for w,l in chg.items(): print("     ",w,":",l)
fix=dict(W); fix['world Z']='yynnnnnny'; fix['reciprocal matter']='nyynyynyy'; fix['real quantum theory']='yyyn??yyn'; fix['world T (and W_t)']='yyyyyny?y'; del fix['fresh links']
print("   corrected (world Z outside the ball; reciprocal matter without genuine likeness; real theory G unknown; world T: S partly proved; fresh links = Even world):",len(fix),"rivals, smallest sets",small(fix))
for s in ('L','LK','LKB','LKBS','LKBSO'):
    l=[w for w in fix if not any(fix[w][order.index(c)]=='n' for c in s)]; print("     left by",s,len(l),l)
P={'ordinary bits':'y','reciprocal matter':'n','world Z':'n','boxes, S = 4':'n','ledger':'n','world O':'?','shared coin':'?'}
Q='yyyn'
ext={w:r+P.get(w,'?') for w,r in fix.items()}; o2=order+'P'; print("   with the condition P of part A as a tenth column: smallest sets",small(ext,o2),"; left by G,N,O,P:",[w for w in ext if not any(ext[w][o2.index(c)]=='n' for c in 'GNOP')])
u=dict(fix); u['world O']='?y??yyy??'; print("   world O has no single questions, so F is undefined there (last round's matrix: '–'): smallest sets",small(u),"(none, since an undefined entry doesn't exclude)")
noO={w:r for w,r in ext.items() if w!='world O'}; print("   without world O, with P:",small(noO,o2),"; without P:",small({w:r[:-1] for w,r in noO.items()}))
