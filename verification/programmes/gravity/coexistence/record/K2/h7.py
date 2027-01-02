# as h6 with: ND other active cells have inert inputs (depth 1); NA no other active cells next to each other; stronger wall choice
from h4 import *
from h6 import short
rho=int(sys.argv[1]);TL=int(sys.argv[2]);seed=int(sys.argv[3]);random.seed(seed);st={}
mode=sys.argv[4];Vmax=int(sys.argv[5]);fo=open('cand_%s%d.txt'%(mode,rho),'a')
base=rule(rho,0)
def R2(c,n,V,cl):
    base(c,n,V,cl);A=V('a',c)
    for bits in itertools.product((0,1),repeat=6):
        S=sum(bits)
        if not 2<=S<=4: continue
        an=[-V('s',u) if b else V('s',u) for u,b in zip(n,bits)]
        cl.append(an+[A if S!=3 else -A])
        if S!=3:
            m=1 if S==2 else 0
            for i in range(6):
                if bits[i]==m: cl.append(an+[V('l',c),-V('a',n[i])])
    if mode=='N':
        for i in range(6): cl.append([-A,V('l',c),-V('a',n[i])])
t0=time.time()
while time.time()-t0<TL:
    a=random.choice([8,10,12,14,16,20]);c=random.choice([4,6,8,10,12,3,5]);f=4;b=random.randrange(a);d,e=random.choice([(0,0),(random.randrange(a),random.randrange(c))])
    lat=(a,b,c,d,e,f)
    if (b+c)%2 or (d+e+f)%2 or a*c*f>Vmax or short(lat)<4: continue
    r=solve(lat,R2,10,random.randrange(9999));k=r if isinstance(r,str) else 'SAT';st[k]=st.get(k,0)+1
    if k=='SAT': fo.write(' '.join(map(str,lat))+' '+''.join(str(r[k]) for k in r if k[0]=='s')+'\n');fo.flush(); print(lat,a*c*f,'active nonline %.3f'%((sum(r[k] for k in r if k[0]=='a')-sum(r[k] for k in r if k[0]=='l'))/(a*c*f)),flush=True)
print(mode,st)
