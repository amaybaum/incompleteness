import sys,os; sys.path.insert(0,os.path.dirname(__file__)); from tfollow import *
T=Tube(json.load(open(sys.argv[1]))); mid={tuple(p) for p in T.d['store']}; col=tuple(T.d['col']); zs=sorted(p[2] for p in mid); H=T.H; lo,hi=3,T.h-1
def tr(q,D,t0,N):
    r=[]
    for t in range(t0,N): D=T.step(D,t); r+=[(t+1,p[2],p[:2]==col) for p in D^H[q][(t+1)%4]]
    return r
z0=zs[len(zs)//2]; a=tr(0,H[0][0]^{(col+(z0,))},0,34); b=tr(0,frozenset(p for p in H[1][0] if p in mid)|frozenset(p for p in H[0][0] if p not in mid),0,34); s=[p for p in H[0][0]^H[1][0] if p not in mid and p[2]<10]
c=tr(0,H[0][0]^{(0,1,4)},0,34)
W,Hh,k=300,300,7.4; o=['<svg xmlns="http://www.w3.org/2000/svg" width="1000" height="350" font-family="DejaVu Sans">','<rect width="1000" height="350" fill="white"/>']
Y=lambda z:300-(z+13)*k
for i,(r,ti) in enumerate(((a,'One value cell flipped'),(b,'All five middle cells exchanged'),(c,'One cell of an end flipped'))):
    x0=45+i*325
    for u,v,cl in ((zs[0]-1.5,zs[-1]+1.5,'#dfeaf7'),(lo-.5,zs[0]-1.5,'#f6dfc8'),(zs[-1]+1.5,hi+.5,'#f6dfc8')): o.append('<rect x="%g" y="%g" width="290" height="%g" fill="%s"/>'%(x0,Y(v),(v-u)*k,cl))
    for t,z,inn in r:
        if -13<=z<=T.h+4: o.append('<rect x="%g" y="%g" width="6" height="5.6" fill="#1f3b63"/>'%(x0+t*8.2-3,Y(z)-2.8))
    o.append('<text x="%g" y="24" font-size="15" fill="#222">%s</text>'%(x0,ti)); o.append('<line x1="%g" y1="306" x2="%g" y2="306" stroke="#888"/>'%(x0,x0+290))
    for t in (0,10,20,30): o.append('<text x="%g" y="322" font-size="12" text-anchor="middle" fill="#444">%d</text>'%(x0+t*8.2,t))
    o.append('<text x="%g" y="340" font-size="12" text-anchor="middle" fill="#444">tick</text>'%(x0+145))
    for z,l,cl in ((hi-1,'end','#a0561a'),((zs[0]+zs[-1])/2,'middle','#2a5a94'),(lo+1,'end','#a0561a')): o.append('<text x="%g" y="%g" font-size="13" font-weight="bold" text-anchor="end" stroke="white" stroke-width="3" paint-order="stroke" fill="%s">%s</text>'%(x0+286,Y(z)+4,cl,l))
o.append('<text x="20" y="170" font-size="12" fill="#444" transform="rotate(-90 20 170)" text-anchor="middle">height along the column</text></svg>'); open('out/fig.svg','w').write(chr(10).join(o))
