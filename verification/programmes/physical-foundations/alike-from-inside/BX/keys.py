"""Can keys work without names?  Keys that COUNT: every partner's count goes up by one; the device notes the body's count; undone only if both counts stand as the contact left them."""
from fractions import Fraction as F
from itertools import product
yes=lambda x,t:(x-t+1)%6<3
ev=lambda k:{(k+u+h)%6:F(1,8)*(2 if u==0 else 1) for u in(-1,0,1) for h in(0,3)}
cl=lambda k:{(k-1)%6:F(1,4),k%6:F(1,2),(k+1)%6:F(1,4)}
def con(s,i,j,t,M):        # ball = mark, count, pointer or None, noted count of the body, noted own count
    x,d=s[i],s[j]; l=list(s)
    if x[2] is not None: return s
    if d[2] is None: no=0 if yes(x[0],t) else 1; l[i]=((d[0]+3*no)%6,(x[1]+1)%M,None,0,0); l[j]=(x[0],(d[1]+1)%M,no,x[1],d[1])
    elif x[1]==(d[3]+1)%M and d[1]==(d[4]+1)%M and d[2]==(0 if yes(d[0],t) else 1): l[i]=(d[0],d[3],None,0,0); l[j]=((x[0]+3*d[2])%6,d[4],None,0,0)
    return tuple(l)
def differ(k,hs,plan,note,last,M):
    r=F(0)
    for x,p in ev(k).items():
        for ys in product(*[h.items() for h in hs]):
            w=p; s=[(x,0,None,0,0)]
            for y,q in ys: w*=q; s.append((y,0,None,0,0))
            s=tuple(s)
            for i,j,t in plan: s=con(s,i,j,t,M)
            n=sum(s[b][2] for b in note)%2; r+=w*(n!=s[last][2])
    return r
for M in(3,4,5):
    hs=[cl(1)]; out=[]
    for L in range(1,M+2):     # one body reads 60 with L like devices, then meets the FIRST again, then is read along 120
        h=[{1:F(1)}]*L+[cl(2)]; pl=[(0,b,1) for b in range(1,L+1)]+[(0,1,1),(0,L+1,2)]
        out.append((L,*(str(differ(k,h,pl,[L] if L>1 else [L+1],L+1,M)) for k in(0,1))))
    print(f"dial of {M}: (like devices met, note against last answer for even-0, even-60):",out)
# exchange of partners: ball 0 = tested body, 1 = second body, 2,3 = their devices, 4 reads the reset device, 5 = last reading
h=[{x:F(1,6) for x in range(6)},cl(1),cl(1),cl(1),cl(2)]; pl=[(0,2,1),(1,3,1),(1,2,1),(2,4,1),(1,5,2)]
print("two like pairs, exchange of partners, dial 50: even-0",differ(0,h,pl,[3,4],5,50),"even-60",differ(1,h,pl,[3,4],5,50))
