# continuous family without Z1: copy followed by a rotation of (p,y) around x, by a fixed angle; random words; smallest chance
import random,math
I='1xpy'
def law(sg):
    m={'11':('11',1),'x1':('x1',1),'1x':('xx',1),'xx':('1x',1),'1p':('1p',1),'p1':('pp',1),'pp':('p1',1),'xp':('xp',1),
       'y1':('yp',1),'yp':('y1',1),'1y':('xy',1),'xy':('1y',1),'yx':('py',1),'py':('yx',1),'yy':('px',sg),'px':('yy',sg)}
    return m
def app(m,s): return {k:g*s[c] for k,(c,g) in m.items()}
def loc(s,cell,F):  # F: row -> list of (col,coef)
    o={}
    for k in s:
        o[k]=sum(g*s[(c+k[1]) if cell==0 else (k[0]+c)] for c,g in F[k[cell]])
    return o
def rot(t): c,z=math.cos(t),math.sin(t); return {'1':[('1',1)],'x':[('x',1)],'p':[('p',c),('y',z)],'y':[('y',c),('p',-z)]}
def turn(sg): return {'1':[('1',1)],'x':[('p',1)],'p':[('x',1)],'y':[('y',sg)]}
def zz(s,t): # phase that depends on x1+x2: turns (p,y) of each cell around x with the sign given by the other cell's x
    c,z=math.cos(t),math.sin(t); o=dict(s); f={'1':'x','x':'1'}
    for a in '1x':
        o['p'+a]=c*s['p'+a]+z*s['y'+f[a]]; o['y'+a]=c*s['y'+a]-z*s['p'+f[a]]
        o[a+'p']=c*s[a+'p']+z*s[f[a]+'y']; o[a+'y']=c*s[a+'y']-z*s[f[a]+'p']
    return o
def low(s): return min(1+a*s[i+'1']+b*s['1'+j]+a*b*s[i+j] for i in 'xpy' for j in 'xpy' for a in(1,-1) for b in(1,-1))/4
random.seed(1)
for name,sg,ts in (('quantum',-1,-1),('ordinary',1,1)):
    for ang in ((0,0,0),(.3,0,0),(0,.3,0),(0,0,.3),(.3,.5,.7)):
        w=1
        for rep in range(600):
            i,j=random.choice('xpy'),random.choice('xpy'); a,b=random.choice((1,-1)),random.choice((1,-1))
            s={x+y:0 for x in I for y in I}; s['11']=1; s[i+'1']=a; s['1'+j]=b; s[i+j]=a*b
            for n in range(25):
                q=random.randrange(3)
                if q==0: s=zz(loc(loc(app(law(sg),s),0,rot(ang[0])),1,rot(ang[1])),ang[2])
                else: s=loc(s,q-1,turn(ts))
                w=min(w,low(s))
        print(name,'angles',ang,'smallest chance %.4f'%w)
