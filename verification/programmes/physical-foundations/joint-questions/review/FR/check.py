# FR: small exact rebuilds
from itertools import product
from fractions import Fraction as F
# 1. '3 against 5' and what follows. Word rule (derived after-state): words that fit ZZ survive, others 0; odd sign.
def mul(a,b):           # product of letters, phase i counted mod 4
    if a=='I':return 0,b
    if b=='I':return 0,a
    if a==b:return 0,'I'
    c=({'X','Y','Z'}-{a,b}).pop(); return (1 if a+b in('XY','YZ','ZX') else 3),c
def mw(u,v):
    k=0;w=''
    for a,b in zip(u,v):
        p,c=mul(a,b);k+=p;w+=c
    return k%4,w
W=[''.join(t) for t in product('IXYZ',repeat=3)]
def gentle(s,P,t):      # read parity word P, answer t; returns chance, sorted table
    o={}
    for w in W:
        k,v=mw(w,P)
        o[w]=(s[w]+t*(1 if k==0 else -1)*s[v])/2 if k%2==0 else F(0)
    p=o['III']; return p,{w:x/p for w,x in o.items()}
s={w:F(1) if set(w)<={'I','X'} else F(0) for w in W}
p,s1=gentle(s,'ZZI',1); q,s2=gentle(s1,'IZZ',1)
print('chance',p*q,'count',2*s2['XXX']+s2['ZZI']+s2['IZZ']+s2['ZIZ'],'limit 3')
print({w:str(s2[w]) for w in('XXX','XYY','YXY','YYX')})
S3=[(x,y) for x in product((1,-1),repeat=3) for y in product((1,-1),repeat=3)]
v=lambda x,y:x[0]*x[1]*x[2]-x[0]*y[1]*y[2]-y[0]*x[1]*y[2]-y[0]*y[1]*x[2]
print('settled local answers that fit:',sum(v(x,y)==4 for x,y in S3),'of',len(S3),'; best local sum',max(v(x,y) for x,y in S3),'against 4')
# 2. reciprocal bodies with d values: two readings fit iff bracket = 0 mod d
def br(u,v,d): return (u[0]*v[1]-u[1]*v[0]+u[2]*v[3]-u[3]*v[2])%d   # (q1,p1,q2,p2)
for d in(2,3,4,5,0):
    D=d or 10**9
    same=((1,0,-1,0),(0,1,0,-1)); opp=((1,0,-1,0),(0,1,0,1))
    turn=lambda u:(-u[1],u[0],u[2],u[3])   # quarter turn of body 1
    print('values',d or 'endless','| q1-q2 with p1-p2 fit',br(*same,D)==0,'| q1-q2 with p1+p2 fit',br(*opp,D)==0,
     '| after turning body 1',br(turn(opp[0]),turn(opp[1]),D)==0,'| q,p of one body fit',br((1,0,0,0),(0,1,0,0),D)==0)
