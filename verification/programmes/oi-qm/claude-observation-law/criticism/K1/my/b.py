import random, itertools, math, cmath
random.seed(2)
# N3 random G, d=2,q=3
def ext(s): 
    if not s: return None
    return (min(x for x,y in s),max(x for x,y in s),min(y for x,y in s),max(y for x,y in s))
nb=[(1,0),(-1,0),(0,1),(0,-1)]; minw=99
for tr in range(60):
    q=random.choice((2,3)); G={k:random.randrange(q) for k in itertools.product(range(q),repeat=4)}
    G[(0,)*4]=0
    for i in range(4):
        for v in range(1,q): k=[0]*4;k[i]=v;G[tuple(k)]=random.randrange(1,q)
    mk=lambda:{(x,y):v for x in range(4) for y in range(4) for v in [random.randrange(q)] if v}
    p,c=mk(),mk()
    if not p and not c: continue
    for t in range(16):
        S={(x+a,y+b) for x,y in c for a,b in nb}|set(p); n={}
        for (x,y) in S:
            v=(G[tuple(c.get((x+a,y+b),0) for a,b in nb)]-p.get((x,y),0))%q
            if v:n[(x,y)]=v
        p,c=c,n
    e=ext(set(p)|set(c)); minw=min(minw,max(e[1]-e[0],e[3]-e[2]))
print('N3 min over trials of max extent after 16 steps',minw,'(start 3)')
# d=1 released: local permanent trace
for q in (2,3,5):
    v=q-1;p,c={},{0:v};tr=[]
    for t in range(40):
        n={x:(c.get(x-1,0)+c.get(x+1,0)-p.get(x,0))%q for x in range(-t-2,t+3)};p,c=c,n;tr.append(c.get(0,0) or p.get(0,0))
    print('d=1 released q',q,'centre pair always shows stored v:',set(tr)=={v})
# N4 enumeration 1d range2, 2d nn  coefficients -3..3
def ok1(f): return all(abs(f(2*math.pi*j/60))<=2+1e-9 for j in range(60))
g=[s for s in itertools.product(range(-3,4),repeat=3) if ok1(lambda k:s[0]+2*s[1]*math.cos(k)+2*s[2]*math.cos(2*k))]
print('N4 1d',g)
g=[s for s in itertools.product(range(-2,3),repeat=5) if all(abs(s[0]+2*s[1]*math.cos(a)+2*s[2]*math.cos(b)+2*s[3]*math.cos(a+b)+2*s[4]*math.cos(a-b))<=2+1e-9 for a in [math.pi*j/12 for j in range(24)] for b in [math.pi*j/12 for j in range(24)])]
print('N4 2d',g)
print('S=2: x=0,1 ->',[0,1]+[t for t in range(2,8)],'linear growth')
# N5
def go(bits,L,T=2000):
    x,d=1,1;b=dict(bits);t=0
    while t<T:
        if x==L: return t+1,b      # arrives at cell L, start at 0, one step per cell
        o=b.get(x,0);b[x]=1-o
        if o:d=-d
        x+=d;t+=1
    return None,b
L=9;good=bad=0;f=[];ex=None
for w in itertools.product((0,1),repeat=L):   # cells 0..L-1; cell 0 is the launch cell
    bits=dict(enumerate(w)); t,b=go(bits,L); ones=sum(w[1:])
    if t==L+2*ones: good+=1
    else:
        bad+=1; ex=ex or (w,t)
        assert w[0]==0 and w[1]==1
print('N5 good',good,'fail',bad,'example',ex)
def h(p):return -p*math.log2(p)-(1-p)*math.log2(1-p)
for p in(.1,.3,.5):
    # information about "signal passed?" (prior 1/2) in n cells: iid p vs iid 1-p
    r=[]
    for n in(1,2,5,20):
        I=0
        for k in range(n+1):
            a=math.comb(n,k)*p**k*(1-p)**(n-k);b=math.comb(n,k)*(1-p)**k*p**(n-k);m=(a+b)/2
            I+=.5*a*math.log2(a/m)+.5*b*math.log2(b/m)
        r.append(round(I,4))
    print('N5 p',p,'1-h',round(1-h(p),4),'info n=1,2,5,20',r)
